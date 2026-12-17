# Roadmap: oriented gl(N) webs, the integral presentation theorem and link invariants

**Summary.** Construct the oriented gl(N) web category OWeb_N of Cautis–Kamnitzer–Morrison and
Tubbenhauer–Vaz–Wedrich over ℤ[q,q⁻¹], directly on the labelled web syntax of Foams. Its objects are
words of upward and downward labels, and the N-labelled strand is the determinant. SpidersAndWebs
§6.1 already has the upward webs, with the upward determinant strand. This roadmap adds the downward
strands, including the inverse determinant N↓, and proves the integral comparison for the resulting
pivotal category. Construct its representation functor Γ_N into representations of quantum GL_N,
build Brundan's q-Schur category with its realization by polynomial representations of quantum
GL_n, and prove the following.

- **Brundan's q-Schur category.** Over ℤ[q,q⁻¹], Brundan's standard q-Schur category is
  presented by merges and splits, has a codeterminant basis, and realizes the Hom modules
  between tensor products of quantum exterior powers of quantum GL_N once the shapes with first
  row longer than N are truncated.
- **sl(N) comparison.** For N ≥ 2, a pivotal functor τ_N from OWeb_N to the SL_N spider of
  [SpidersAndWebs](../SpidersAndWebs/README.md), which deletes N-labelled edges, is bijective on
  Hom modules between words of equal weight.
- **Integral presentation theorem.** Over every commutative ℤ[q,q⁻¹]-algebra 𝕜 and for every
  N ≥ 1, Γ_N is an equivalence of 𝕜-linear pivotal categories onto the full subcategory of modules for Lusztig's
  integral form on tensor products of the quantum exterior powers Λ_q^k V and their duals. Over
  a field, the Karoubi envelope of the additive closure Mat_(OWeb_N) is the category of tilting
  modules for quantum GL_N.
- **Skew Howe duality and the q-Schur category.** For N ≥ 2, ladders give a fully faithful functor,
  constructed through τ_N⁻¹, from the quotient of Lusztig's idempotented U̇(gl_m) by the
  idempotents of the weights outside [0, N]^m, restricted to the N-bounded weights, to OWeb_N
  over ℚ(q), and a functor over ℤ[q,q⁻¹]. On upward words, OWeb_N is the
  upward gl_N web category of SpidersAndWebs, which is the full subcategory of Brundan's truncated
  q-Schur category on words with labels at most N, over every ℤ[q,q⁻¹]-algebra.
- **Crossings.** OWeb_N(ℤ[q,q⁻¹]) is a ribbon category with integral crossings and no root of q.
  On 1-labelled strands its braiding is the Jimbo R-matrix, and closures of braids give Tau Ceti's
  sl(N) specializations of HOMFLYPT.

**Place in Tau Ceti.** This roadmap builds mainly on four others, and on Tau Ceti's comodule,
convolution-dual and Hecke algebra libraries. *Supplier contracts* lists every input.

- [Foams](../Foams/README.md) supplies the raw web syntax that OWeb_N is presented on.
- [SpidersAndWebs](../SpidersAndWebs/README.md) supplies the linear presentations, the integral
  quantum exterior algebra and its intertwiners, the fundamental representation categories over
  a ring, the SL_N spider with its integral presentation theorem, quantum skew Howe duality over
  ℚ(q), and the upward gl_N web category. This roadmap adds the downward strands and the
  determinant, and proves the gl_N theorems integrally.
- [QuantumEnvelopingAlgebras](../QuantumEnvelopingAlgebras/README.md) supplies U_q(gl_N) and
  U_q(sl_N), their integral and idempotented forms, the Weyl lattices and the Gaussian binomials.
- [QuantumGroupsAtRootsOfUnity](../QuantumGroupsAtRootsOfUnity/README.md) supplies the type-1
  category Rep_q(GL_N) over a field, its highest-weight structure, its tilting modules, and its
  braiding and twist.

## How to read the build

- **Layer 0** restricts the Foams web syntax to rank N.
- **Layer 1** defines OWeb_N and its ladders. It needs only Layer 0, Foams, SpidersAndWebs
  Layer 0 and TemperleyLieb's envelopes.
- **Layer 2** interprets webs as intertwiners.
- **Layer 3** builds Brundan's q-Schur category over ℤ[q,q⁻¹]: the quantized coordinate algebra,
  the q-Schur algebras and the standard category, the Hecke algebra on tensor space, the
  presentation by merges and splits, Jimbo's theorem and the comparison with U_q(gl_n)-modules
  on exterior words, the realization functor, the codeterminant basis and the integral
  realization of the truncation. It needs Layer 1's relations, SpidersAndWebs,
  QuantumEnvelopingAlgebras, QuantumGroupsAtRootsOfUnity and RepresentationTheory/SchurWeyl
  §7.2, and is independent of Layer 2.
- **Layer 4** compares OWeb_N with the SL_N spider and proves the integral presentation theorem.
  Over ℤ[q,q⁻¹], the localization theorem of §4.3 identifies OWeb_N with Layer 3's truncated
  q-Schur category with the determinant inverted, which is the central step of Layer 4. It
  gives the integral theorem over ℤ[q,q⁻¹] and a generator bound. Over every coefficient ring,
  the fullness half comes from SpidersAndWebs §3.3 through τ_N, and the faithfulness half from
  the generator bound.
- **Layer 5** relates OWeb_N to U̇(gl_m), and deduces the presentation of upward webs by
  Layer 3's q-Schur category over every coefficient ring by base change.
- **Layer 6** adds crossings and link invariants of braid closures.

**Suggested homes.**

| Material | Directory |
| --- | --- |
| Layers 0–2 and 4–6 | `TauCeti/QuantumGroups/Webs/Oriented/` |
| Layer 3 | `TauCeti/QuantumGroups/QSchur/` |
| §4.1 | `TauCeti/QuantumGroups/Webs/Restriction.lean` |

**Ordering.** Each section's *Needs* line lists all its inputs, and *Supplier contracts*
collects those from other roadmaps and from Tau Ceti.

- Layers 0 and 1, and the checks of §1.3, come first. They need Foams §§0.7 and 0.9,
  SpidersAndWebs §§0.1–0.3 and TemperleyLieb §§7.2 and 8.1.
- Layer 2 needs §1.1, SpidersAndWebs §§0.4, 1.2 and 1.3, and PivotalSpherical §2.1.
- In Layer 3, §§3.1–3.4, 3.6 and 3.7 need nothing from Layers 0–2, and §§3.5, 3.8 and 3.9 need
  only the relations of §1.1. So Layer 3 can be built in parallel with Layers 0–2.
- Layer 4 needs Layers 1–3 and SpidersAndWebs Layers 1–3. Layer 5 needs Layer 4 and §§3.8–3.9.
  Layer 6 needs Layers 1, 2 and 4, and Tau Ceti's braid, Hecke, Jimbo and HOMFLYPT libraries.

## Conventions

These agree with the Conventions of SpidersAndWebs: the same coproduct, the same quantum exterior
algebra and the same pivotal element. Statements imported from SpidersAndWebs need no
transport.

- **Rank and labels.** N ≥ 1 throughout.
  - Labels are integers 0 ≤ k ≤ N. A *signed label* is a pair (k, ε) with ε ∈ {↑, ↓}, written
    k↑ and k↓. The objects of OWeb_N are finite words of signed labels with 1 ≤ k ≤ N.
  - In relations and pictures, an edge labelled 0 is deleted, and a diagram containing an edge
    labelled < 0 or > N is zero (CKM §2.1, p. 6).
  - The N-labelled strand is retained. It is the determinant, not the unit object.
  - The *weight* of a word is the sum of its up-labels minus the sum of its down-labels.
- **Words.** Boundary words, their concatenation (the tensor product) and their duals
  (reverse order, flip orientation) are those of Foams §0.9, with ↑ = + and ↓ = −.
- **Coefficients.**
  - A = ℤ[q,q⁻¹] is Mathlib's `LaurentPolynomial ℤ` with q = `T 1`. It is SpidersAndWebs'
    ℤ[v, v⁻¹] with v = q.
  - ℚ(q) is the fraction field of A.
  - A coefficient ring is a commutative A-algebra 𝕜. The letter k is reserved for labels. An
    A-algebra is a ℤ[δ]-algebra by δ ↦ q + q⁻¹, so the SL_N spider of SpidersAndWebs is defined
    over it.
  - Quantum integers are Tau Ceti's `TauCeti.laurentQuantumInteger`,
    [n] = q^(n−1) + q^(n−3) + ⋯ + q^(1−n), with [−n] = −[n].
  - For m ∈ ℤ and r ≥ 0, [m choose r] is `TauCeti.signedLaurentQuantumBinomial m r`, the
    `signedGaussian m r` of QuantumEnvelopingAlgebras §0.3, and [m choose r] = 0 for r < 0. It
    is the image of SpidersAndWebs §1.1's binomial in δ. Its Pascal rule, product formula and
    signed Vandermonde identity hold for arbitrary integer upper arguments m
    (`TauCeti.signedLaurentQuantumBinomial_add_left_eq`; QuantumEnvelopingAlgebras §0.3). The
    symmetry [n choose r] = [n choose n−r] holds for 0 ≤ r ≤ n
    (`TauCeti.laurentQuantumBinomial_symm`, with `TauCeti.signedLaurentQuantumBinomial_natCast`).
    These are consumed from Tau Ceti, not restated.
- **Quantum group.**
  - U_q(gl_N) is QuantumEnvelopingAlgebras' algebra for the GL_N datum: I = {1, …, N−1},
    X = Y = ℤ^N, αᵢ = eᵢ − eᵢ₊₁, hᵢ = eᵢ* − eᵢ₊₁*, dᵢ = 1. Its integral form is U_A and its
    idempotented form is U̇_A. For an A-algebra 𝕜, U_𝕜 = 𝕜 ⊗_A U_A.
  - The Hopf structure is QuantumEnvelopingAlgebras':
    `Δ(Eᵢ) = Eᵢ ⊗ 1 + Kᵢ ⊗ Eᵢ`, `Δ(Fᵢ) = Fᵢ ⊗ Kᵢ⁻¹ + 1 ⊗ Fᵢ`, `S(Eᵢ) = −Kᵢ⁻¹Eᵢ`,
    `S(Fᵢ) = −FᵢKᵢ`.
  - ⚠ Cautis–Kamnitzer–Morrison use the opposite coproduct `Δ(Eᵢ) = Eᵢ ⊗ Kᵢ + 1 ⊗ Eᵢ`
    (CKM (3.1)). Their explicit formulas hold here only after the tensor flip, as in
    SpidersAndWebs' Conventions.
  - Λ_𝕜 = Λ_𝕜(𝕜^N) is SpidersAndWebs §1.2's quantum exterior algebra, with
    x_j x_i = −q x_i x_j for i < j. V = Λ^1_𝕜. The merge, split and pairing maps M_(k,l),
    M′_(k,l) and p_k are those of SpidersAndWebs §1.2.
- **Pivot.** Let 2ρ̌ = (N−1, N−3, …, 1−N) ∈ Y. The pivot is the group-like element K_(−2ρ̌),
  SpidersAndWebs' and QuantumGroupsAtRootsOfUnity's g = K_(−2ρ). It satisfies
  S²(u) = K_(−2ρ̌) u K_(2ρ̌). The quantum dimension of V is [N].
- **Composition and pictures.** f ≫ g means first f, then g. Webs are read from bottom (source)
  to top (target) and from left to right. ↑ means oriented upwards.
- **Generators of OWeb_N.**
  - **Merge** m_(k,l) : k↑ l↑ → (k+l)↑ and **split** s_(k,l) : (k+l)↑ → k↑ l↑, for
    k, l ≥ 1 and k + l ≤ N.
  - **Cups** ∅ → k↑ k↓ and ∅ → k↓ k↑, and **caps** k↓ k↑ → ∅ and k↑ k↓ → ∅.
  - Every other trivalent vertex is a rotation of a merge or split by cups and caps.
- **Notation in proofs.** CKM write ⋀^k_q C^n_q, Sp(SL_n) and Rep(SL_n). TVW write N-Web_g and
  gl_N-Mod_es. SpidersAndWebs writes Sp_𝕜(SL_n), FundRep_𝕜(G) and Web_𝕜(GL_N). These are
  translated at each citation.

## Layer 0: raw webs at rank N

### 0.1 Signed words and raw webs at rank N

Consume Foams §0.9's signed boundary words, raw expressions WebExpr s t and structural quotient
WebDiagram s t in the natural-label instance. In Tau Ceti these are `TauCeti.WebBoundary`,
`TauCeti.WebExpr` and `TauCeti.WebDiagram` (the Hom types of `TauCeti.WebDiagramCat`), with
`TauCeti.WebBoundary.IsUpward` for upward words. Define the following at rank N:

- the full subtype of words whose labels lie in {1, …, N}
- the rank-N raw webs: expressions all of whose edges carry labels in {0, …, N}
- the erasure of 0-labelled edges on expressions: a 0-labelled cup or cap becomes the empty web,
  and a vertex with a 0-labelled leg becomes a straight strand

Prove the following.

- Erasure is compatible with composition, tensor product and reversal, and it is idempotent.
- **Positive labels.** A raw web with no 0-labelled edge is the image under
  `TauCeti.WebExpr.map` along `PNat.coeAddHom` of a unique expression in `TauCeti.WebExpr ℕ+`, and
  the same holds for words. In particular the erasure of a raw web of rank N between rank-N words
  is an expression in `TauCeti.WebExpr ℕ+`. OWeb_N is built on these (§1.1).
- A raw web of rank N between rank-N words has a well-defined weight, and its source and target
  have equal weight. This is `TauCeti.WebExpr.weight_eq`, applied through `TauCeti.WebExpr.map`
  to ℤ.
- Zero-label erasure of closed graph webs is Foams §0.7's, implemented in Tau Ceti as
  `TauCeti.LabeledClosedWeb.eraseZero`, which smooths the (a, 0, a) vertices. On closures
  Cl(S, T) of Foams §0.9 the erasure of this section agrees with it.

*Needs:* Foams §§0.7 and 0.9; Mathlib `PNat.coeAddHom`; Tau Ceti `TauCeti.WebExpr`,
`TauCeti.WebDiagramCat`, `TauCeti.LabeledClosedWeb.eraseZero`.

**Checks.**

- The merge 1↑ 2↑ → 3↑ is a rank-N web for N ≥ 3 and is excluded at N = 2.
- There is no raw web from 1↑ 1↑ to ∅, for any N: the weights are 2 and 0.
- A cup ∅ → 2↑ 2↓ is unchanged by erasure. A 0-labelled cup becomes the identity of the
  empty word.

### Dependencies

Foams §§0.7 and 0.9; Tau Ceti's web syntax.

## Layer 1: the oriented web category

### 1.1 Definition of OWeb_N

Let 𝕜 be a commutative A-algebra. Linearize Foams' `TauCeti.WebDiagramCat ℕ+`, the web syntax with
positive labels, by SpidersAndWebs §0.1, which makes `CategoryTheory.Free 𝕜 C` a 𝕜-linear
monoidal category. Its morphisms are 𝕜-linear combinations of web diagrams, and its cups and caps
already satisfy the snake identities, which `TauCeti.WebDiagramCat` imposes. There are no
0-labelled edges: a relation instance with a 0-label below means its erasure (§0.1), which is a
diagram with positive labels. Define OWeb_N(𝕜) as the full subcategory on rank-N words of the
quotient `TauCeti.MonoidalQuotient (tensorIdealSpan ρ_N)` (SpidersAndWebs §0.2), where ρ_N
consists of the identities of the strands c↑ and c↓ with c > N and the relations below.

- **Rungs.** For adjacent upward strands with labels (k, l) and r ≥ 0, define
  - E^(r)1_(k,l) = (id_k ⊗ s_(r,l−r)) ≫ (m_(k,r) ⊗ id_(l−r)) : k↑ l↑ → (k+r)↑ (l−r)↑
  - F^(r)1_(k,l) = (s_(k−r,r) ⊗ id_l) ≫ (id_(k−r) ⊗ m_(r,l)) : k↑ l↑ → (k−r)↑ (l+r)↑

  with 0-labelled edges erased (§0.1), and zero when a label leaves [0, N]. So E^(r) moves r from
  the right strand to the left one, and F^(r) moves r from the left strand to the right one.
  Products are written in algebra order: E^(r)F^(s)1_λ is F^(s)1_λ followed by E^(r).
- **Relations:** the following, each with its mirror image (left–right reflection). Labels
  follow the edge conventions of *Conventions*.

1. **Zigzag.** For every label and both orientations, cup and cap satisfy the two snake
   identities. These hold in `TauCeti.WebDiagramCat` already.
2. **Pivotal rotation.** Rotating a merge by a full turn, using cups on the left and caps on the
   right, returns the merge. The same holds for a split. (Queffelec–Sartori (6.4)–(6.5).)
   `TauCeti.WebDiagramCat` assumes no pivotal compatibility, so this relation is imposed.
3. **Associativity.** (m_(k,l) ⊗ id_m) ≫ m_(k+l,m) = (id_k ⊗ m_(l,m)) ≫ m_(k,l+m), and dually
   for splits. (CKM (2.6); TVW (2-6).)
4. **Digon.** s_(k,l) ≫ m_(k,l) = [k+l choose l] · id_(k+l). (CKM (2.4); TVW (2-7).)
5. **Oriented digon.** A k↑ strand with an l-labelled side loop of opposite orientation equals
   [N−k choose l] times the k↑ strand. (CKM (2.5); Elias (2.2d).)
6. **Rung squash.** On adjacent upward strands, E^(r)E^(s)1_λ = [r+s choose r] E^(r+s)1_λ and
   F^(r)F^(s)1_λ = [r+s choose r] F^(r+s)1_λ. (CKM (2.9); Elias (2.2g).)
7. **Square switch.** CKM (2.10); TVW (2-8); Elias (2.2h). For r, s ≥ 0, the composite
   E^(r)F^(s) on (k, l) equals Σ_t [k−l+r−s choose t] F^(s−t)E^(r−t), with signed upper
   argument.
8. **Mixed squares.** For N ≥ 2, on 1↑ 1↓:
   cap_(1↑ 1↓) ≫ cup_(1↑ 1↓) − R = [2−N]·id_(1↑ 1↓).
   Here R is the rectangle whose middle vertical edges are 2↑ on the left and 2↓ on the right,
   joined to the 1↑ and 1↓ strands by two 1-labelled horizontal edges. (Queffelec–Sartori (6.15c)
   and (6.15d) at β = N, with [2−β] = [2−N].)

   This is relation 7 at (k, l) = (1, N−1), r = s = 1, transported to 1↑ 1↓ by id_(1↑) ⊗ φ_1 and
   id_(1↑) ⊗ ψ_1 of relation 10, so it is a consequence of relations 5, 7, 9 and 10:
   - EF1_(1,N−1) passes through N↑. After transport it factors through N↑ N↓, which is ∅ by
     relation 9, and it becomes the turnback cap_(1↑ 1↓) ≫ cup_(1↑ 1↓). Each half carries the
     factor [N−1 choose N−1] = 1 of relation 5 with (k, l) = (1, N−1).
   - FE1_(1,N−1) passes through 2↑ (N−2)↑, and becomes R.
9. **Determinant invertibility.** The cap N↑ N↓ → ∅ followed by the cup ∅ → N↑ N↓ is
   id_(N↑ N↓).
10. **Dual exchange.** For 1 ≤ k ≤ N−1, define two webs:
    - φ_k : k↓ → (N−k)↑ N↓: apply the cup ∅ → N↑ N↓ on the right, split N↑ into k↑ (N−k)↑,
      then cap k↓ k↑.
    - ψ_k : (N−k)↑ N↓ → k↓: apply the cup ∅ → k↓ k↑ on the left, merge k↑ (N−k)↑ into N↑,
      then cap N↑ N↓.

    The relations are φ_k ≫ ψ_k = id_(k↓) and ψ_k ≫ φ_k = id_((N−k)↑ N↓).

**Remarks.**

- Relations 3–7 are CKM's overcomplete list. CKM retain it because it is the one needed over
  ℤ[q,q⁻¹] (CKM §2.2, Remark after (2.10)). SpidersAndWebs §2.1 keeps the same list for the SL_N
  spider.
- Relations 9–10 are the gl(N) forms of the tag relations of SpidersAndWebs §2.1 (CKM (2.7),
  (2.8) and (2.12)). A tag becomes an N-labelled edge here; §4.2 makes this precise.
- **Zero labels are part of the relations.** Impose relations 4–7 for all labels 0 ≤ k, l ≤ N
  (and all r, s ≥ 0), with 0-labelled edges then erased (§0.1). In particular relation 5 with
  k = 0 is the circle relation. ⚠ The closed instances are required: the functor sending every
  nonempty word to 0 and ∅ to 𝕜 satisfies every relation with nonempty boundary, but sends the
  N-labelled circle to 0. The other zero-label instances are consequences of relation 4; for
  example, relation 7 gives E^(r)F^(r)1_(k,0) = [k choose r]1_(k,0), which is relation 4 for
  s_(k−r,r) ≫ m_(k−r,r).
- Lacabanne–Tubbenhauer–Vaz Definition 3B.1 (pp. 290–291) is a published presentation of the
  planar oriented gl(N) web category without tags. Their §6G(i) (p. 315) asserts the integral
  planar theorem, citing Elias Theorem 2.58 and Andersen–Stroppel–Tubbenhauer Theorem 3.1,
  without a self-contained proof. Use it as a cross-check on the relations, not as a supplier of
  §4.4.

Prove the following as lemmas, in this order:

- **Presentation on rank-N words.** Let Σ_N have objects the labels 1, …, N and generators the
  merges and splits with labels k, l ≥ 1 and k + l ≤ N. Let ρ′_N consist of the instances of
  relations 2–10 whose terms all have labels in {1, …, N}, after erasure, with every term through
  a label > N deleted. The evident functor from the linear pivotal presentation
  Pres_𝕜(Σ_N, ρ′_N) of SpidersAndWebs §0.3 to OWeb_N(𝕜) is an isomorphism. Functors out of
  OWeb_N(𝕜) (§§2.1 and 4.2) are defined through this presentation.

  *Route.* A web between rank-N words with an edge labelled c > N factors through id_(c↑) or
  id_(c↓), so it is zero, and the functor is full. For the inverse, define a 𝕜-linear monoidal
  functor from the quotient to Mat_(Pres_𝕜(Σ_N, ρ′_N)) (TemperleyLieb §8.1). It sends c↑ and c↓
  with c > N to the zero object, generators with labels ≤ N to themselves, and the other
  generators to 0. It kills ρ_N, and on rank-N words it is inverse to the evident functor.
- The rigid structure of `TauCeti.WebDiagramCat` descends to OWeb_N(𝕜) (TemperleyLieb §7.2), with
  the dual of a word its Foams dual word. With relation 2, the identity pivot on generators
  makes OWeb_N(𝕜) a `TauCeti.PivotalCategory`.
- The orientation-reversed versions of relations 3–10 hold. They are the rotations by a half
  turn.
- Circles: a closed k-labelled circle of either orientation equals [N choose k] (CKM (2.11)).
  The N-labelled circle equals 1.
- **Serre relation for rungs** (CKM (2.13)). On three adjacent upward strands with labels λ,
  write E_1, F_1 for the rungs between the first and second strands and E_2, F_2 for those
  between the second and third. For {i, j} = {1, 2},
  E_i^(2)E_j1_λ − E_iE_jE_i1_λ + E_jE_i^(2)1_λ = 0, and the same with F in place of E.
- **Determinant movement.** For 1 ≤ j ≤ N−1, relation 10 and its mirror image give
  isomorphisms N↓ ⊗ j↑ ≅ (N−j)↓ ≅ j↑ ⊗ N↓. Relation 9, the N-labelled circle and their
  rotations give N↑ ⊗ N↓ ≅ ∅ ≅ N↓ ⊗ N↑.
- **Padding.** For all words s and t, − ⊗ id_(N↑) : Hom(s, t) → Hom(s ⊗ N↑, t ⊗ N↑) is a
  bijection. Its inverse tensors with N↓ and contracts with the isomorphisms
  N↑ ⊗ N↓ ≅ ∅ of determinant movement.
- **Reduction to upward words.** Every word s is isomorphic to u(s) ⊗ N↓^(⊗d(s)), by relation 10
  and determinant movement. Here u(s) is an upward word and d(s) ≥ 0. Composing with these
  isomorphisms gives Hom(s, t) ≅ Hom(u(s) ⊗ N↑^(⊗d(t)), u(t) ⊗ N↑^(⊗d(s))).
- Weight: Hom(s, t) = 0 unless s and t have equal weight.
- The linearization of Foams' WebDiagram s t maps onto Hom_(OWeb_N)(s, t) for rank-N words s, t.

*Source:* CKM §2, relations (2.3)–(2.13); TVW Definitions 2.1–2.7; Elias Definition 2.5;
Queffelec–Sartori Definitions 5.1 and 6.5.

*Needs:* §0.1; SpidersAndWebs §§0.1–0.3; TemperleyLieb §§7.2 and 8.1; Foams §0.9; Tau Ceti
`TauCeti.WebDiagramCat`, `TauCeti.MonoidalQuotient`, `TauCeti.PivotalCategory`.

**Checks.**

- N = 1: every object is a word in 1↑, 1↓. Hom(1↑, 1↑) is spanned by the identity, and the
  circle is 1.
- N = 2: the 1↑-labelled circle is [2] = q + q⁻¹. The relation s_(1,1) ≫ m_(1,1) = [2]·id₂
  holds, while m_(1,1) ≫ s_(1,1) is not a multiple of id_(1↑1↑): through Γ_2 of §2.1 it maps to
  M′_(1,1) ∘ M_(1,1), which has rank one on V ⊗ V.
- N = 2, relation 7 with (k, l) = (2, 1) and r = s = 1: FE1_(2,1) passes through the label
  3 > N, so it is zero, and the square EF1_(2,1) on 2↑ 1↑ equals [1]·id = id_(2↑ 1↑).
- N = 2, k = 1: φ_1 ≫ ψ_1 is a 1↓ strand with a 1-labelled side loop. By relation 5 it equals
  [1 choose 1]·id = id, consistent with relation 10.
- Relation 5 with k = 0 and l = N gives the N-labelled circle = [N choose N] = 1. Check that
  this instance is in the formal relation list.

### 1.2 Symmetries and base change

Construct the following functors and prove they preserve every relation of §1.1:

- the **mirror** (left–right reflection): 𝕜-linear, reversing the order of tensor products
- the **orientation reversal**: 𝕜-linear and monoidal, exchanging k↑ and k↓
- the **bar involution** on OWeb_N(A): antilinear for q ↦ q⁻¹, the identity on diagrams

**Base change.** For a ring map 𝕜 → 𝕜′, prove that the induced functor identifies every Hom
module of OWeb_N(𝕜′) with 𝕜′ ⊗_𝕜 Hom_(OWeb_N(𝕜))(s, t), compatibly with composition and tensor
product. Both are cokernels of the same presentation, and extension of scalars is right exact;
this is the argument of SpidersAndWebs §0.3.

*Needs:* §1.1; SpidersAndWebs §0.3.

**Checks.**

- The bar involution fixes [n] and every relation coefficient.
- Mirror reflection exchanges the two cups ∅ → k↑ k↓ and ∅ → k↓ k↑.

### 1.3 Ladders

Define an *N-ladder with m uprights* as in CKM Definition 5.1.1, using only upward edges.

- The divided-power rungs E_i^(r)1_λ and F_i^(r)1_λ act between adjacent uprights i and i+1.
- The labels are λ ∈ {0, …, N}^m, with 0-labelled uprights erased.
- A ladder whose labels leave [0, N] is zero.

Prove the following rung relations over A.

- Relation 6 (CKM (2.9)) is the rung identity E^(r)E^(s) = [r+s choose r]E^(r+s).
- Relation 7 is the commutation of divided-power rungs. At r = s = 1 it is
  [E, F]1_λ = [λᵢ − λᵢ₊₁]1_λ.
- Rungs between non-adjacent pairs of uprights commute, by the interchange law.

That upward webs span the Hom modules between upward words of OWeb_N(A) is the localization
theorem of §4.3; over every A-algebra it is §5.2. No milestone before §4.3 assumes it.

*Needs:* §§1.1–1.2.

**Checks.**

- m = 2, λ = (1, 1), N = 2: the ladder E1_(1,1) followed by F1_(2,0) is m_(1,1) ≫ s_(1,1),
  after the erasure of 0-labelled uprights.
- EF1_λ − FE1_λ = [λ₁ − λ₂]1_λ holds in OWeb_N for every λ. This is relation 7 at r = s = 1.

### Examples

- **Temperley–Lieb at N = 2.** Send TemperleyLieb's generator eᵢ to
  id ⊗ (m_(1,1) ≫ s_(1,1)) ⊗ id on 1↑^n. With δ = [2], this defines an A-algebra map
  `TauCeti.TemperleyLieb` A δ n → End_(OWeb_2)(1↑^n). §4.4 proves it is an isomorphism.
- **The theta web at N = 3 and labels (1, 1, 2)** has value [2][3] (§2.2).

### Dependencies

Layer 0; SpidersAndWebs §§0.1–0.3; TemperleyLieb §§7.2 and 8.1; Foams §0.9.

## Layer 2: the representation functor

### 2.1 Construction

For every commutative A-algebra 𝕜, define Γ_N : OWeb_N(𝕜) → FundRep_𝕜(GL_N) on objects and
generators, through the presentation on rank-N words (§1.1). FundRep_𝕜(GL_N) is SpidersAndWebs §1.3's full pivotal subcategory of
`FGPHopfModuleCat` 𝕜 U_𝕜(GL_N) on tensor products of the Λ^k_𝕜 and their duals.

- k↑ ↦ Λ^k_𝕜 and k↓ ↦ (Λ^k_𝕜)*
- merge ↦ M_(k,l), split ↦ M′_(k,l) (SpidersAndWebs §1.2)
- cups and caps ↦ the pivotal duality maps for the pivot K_(−2ρ̌)

Prove that every relation of §1.1 holds. Then Γ_N is a 𝕜-linear pivotal monoidal functor,
compatible with base change. (CKM Theorem 3.2.1; TVW Definition 3.17 and Proposition 3.19.)

**How the relations are verified.** Hom modules between the free A-modules Λ^w_A embed into
their ℚ(q)-versions. So it suffices to verify each relation over ℚ(q), and base change gives
every 𝕜. Over ℚ(q):

- Relation 2 comes from the pivotal structure.
- Relation 4 is M′ ≫ M = [k+l choose k] · id, as in SpidersAndWebs §1.2's check.
- Relation 3 is associativity of Λ, and coassociativity of M′ (SpidersAndWebs §1.2).
- Relation 6 follows from coassociativity of M′ and relation 4 (CKM, Remark after (2.10)).
- Relation 7: the thin commutator, r = s = 1, is checked on the basis x_S (CKM, proof of
  Theorem 3.2.1). The divided-power switch is verified as an identity of maps between the
  exterior tensor spaces Λ^w_(ℚ(q)): there the image of the r-rung is (image of the 1-rung)^r / [r]!,
  by relations 3–6 on the images, so the general case follows from the thin commutator (CKM,
  Remark after (2.10)). Both sides are maps between the free A-modules Λ^w_A whose matrices agree
  over ℚ(q), so they agree over A.
- Relation 5 holds because End(Λ^k_(ℚ(q))) is ℚ(q), so the scalar is fixed by the theta-web
  identity [k+l choose k][N choose k+l] = [N choose k][N−k choose l] and sphericity.
- Relations 8, 9 and 10 are checked directly on the bases x_S and the dual bases.

*Needs:* §1.1; SpidersAndWebs §§0.4, 1.2 and 1.3.

**Checks.**

- Γ_N of the k-labelled circle is [N choose k], the trace of K_(∓2ρ̌) on Λ^k (SpidersAndWebs
  §3.1's check, for GL_N).
- Γ_2 of the Temperley–Lieb map of §1.3 sends eᵢ to the operator on V^(⊗n) that factors through
  Λ^2 in positions i, i+1.
- N = 2, k = l = 1: M′_(1,1)(x₁ x₂) = q⁻¹ x₁ ⊗ x₂ − x₂ ⊗ x₁, and Γ_2(s_(1,1) ≫ m_(1,1)) =
  M_(1,1) ∘ M′_(1,1) = (q⁻¹ + q)·id on Λ², as relation 4 requires.

### 2.2 Closed-web evaluation

Define the evaluation of a closed web W as ⟨W⟩ = Γ_N(W) ∈ End(𝟙) = A. Prove the following.

- ⟨−⟩ is multiplicative under disjoint union.
- ⟨−⟩ is invariant under the mirror and orientation reversal of §1.2. The bar involution acts
  on values.
- ⟨−⟩ is compatible with base change.
- The right trace closure of an endomorphism f of a word s evaluates to the right pivotal trace
  of Γ_N(f), computed directly: the trace of Γ_N(f) followed by K_(−2ρ̌). The scalar trace
  formula of PivotalSpherical §2.1 applies when Γ_N(s) has scalar endomorphisms.

*Needs:* §2.1; PivotalSpherical §2.1.

**Checks.**

- Theta web (k, l, k+l): [k+l choose k][N choose k+l].
- At N = 2, the 1-labelled circle squared is [2]² = [3] + [1].
- At N = 4, the 2-labelled circle has value [4 choose 2] = q⁻⁴ + q⁻² + 2 + q² + q⁴.

### Dependencies

Layer 1; SpidersAndWebs §§0.4, 1.2 and 1.3; PivotalSpherical §2.1.

## Layer 3: Brundan's q-Schur category

This layer builds Brundan's q-Schur category over A: its standard basis, its presentation by
merges and splits, its realization by polynomial representations of quantum GL_n, its
codeterminant basis and its truncations. Brundan's numbering is cited throughout; the
arrangement is this roadmap's own. Layer 4 consumes the integral realization of the truncation
(§3.9) and the codeterminant spanning (§3.8). Layer 5 consumes the presentation (§3.5).

**Notation.**

- n ≥ 0 is a matrix size and r ≥ 0 a degree. Layer 4 takes n = N.
- A *composition* λ = (λ₁, …, λ_ℓ) has entries λᵢ ≥ 0, length ℓ(λ) = ℓ and size
  |λ| = λ₁ + ⋯ + λ_ℓ. It is *strict* if every λᵢ > 0. An upward word of OWeb_N is read as the
  strict composition of its labels. Λ(n, r) is the set of compositions of length n and size r.
  A *partition* is a weakly decreasing strict composition, and Λ⁺ is the set of partitions.
- Mat(λ, μ) is the set of ℓ(λ) × ℓ(μ) matrices with entries in ℕ, row sums λ and column sums μ
  (Brundan §2). Following Brundan, matrices are named A, B, C; the ring A = ℤ[q,q⁻¹] is never
  a matrix.
- For a composition λ and a partition κ, Row(λ, κ) is Brundan's set of row tableaux of shape κ
  and content λ, with entries weakly increasing along rows, and A : Row(λ, κ) ≃ Mat(λ, κ) is his
  bijection (2-2). Std(λ, κ) ⊆ Row(λ, κ) is the subset of semistandard tableaux, whose entries
  also increase strictly down columns (Brundan §7).
- ⚠ **Brundan's coproduct.** Write U^B for U_q(gl_n) with Brundan's Hopf structure
  Δ(Eᵢ) = 1 ⊗ Eᵢ + Eᵢ ⊗ Kᵢ⁻¹, Δ(Fᵢ) = Fᵢ ⊗ 1 + Kᵢ ⊗ Fᵢ, Δ(Dⱼ) = Dⱼ ⊗ Dⱼ, where
  Kᵢ = DᵢDᵢ₊₁⁻¹ (Brundan pp. 68–69). Its algebra is U_q(gl_n) of *Conventions*. Formalize it
  as a type synonym of U_q(gl_n) whose Hopf structure is transported along the algebra
  automorphism of *Change of conventions* (§3.6); that target then says the transported
  coproduct is given by the formulas above. §§3.1–3.5 and 3.8 do not use U_q(gl_n), and §3.7
  uses it only through §3.6. Brundan's quantum integers and binomials (3-1)–(3-2) are those of *Conventions*.

### 3.1 The quantized coordinate algebra

Define Manin's quantized coordinate algebra O_q(n) as the A-algebra on generators x_(i,j),
1 ≤ i, j ≤ n, subject to Brundan's relations (3-5):

- x_(i,j) x_(k,l) = x_(k,l) x_(i,j) if i < k and j > l
- x_(i,j) x_(k,l) = x_(k,l) x_(i,j) − (q − q⁻¹) x_(i,l) x_(k,j) if i > k and j > l
- x_(i,j) x_(k,l) = q⁻¹ x_(k,l) x_(i,j) if i = k and j > l
- x_(i,j) x_(k,l) = q x_(k,l) x_(i,j) if i < k and j = l

Build it as the quotient of Mathlib's `FreeAlgebra` A (Fin n × Fin n) by these relations, with
`RingQuot`. Make it a bialgebra (Mathlib `Bialgebra`) with Δ(x_(i,k)) = Σ_j x_(i,j) ⊗ x_(j,k)
and ε(x_(i,j)) = δ_(i,j) (3-6). Grade it by degree, with x_(i,j) in degree one, and by the
bidegree (εᵢ, εⱼ) ∈ ℤ^n × ℤ^n of x_(i,j) (3-7). O_q(n, r) is the degree-r part and O_q[λ, μ]
the part of bidegree (λ, μ), so O_q(n, r) = ⊕ O_q[λ, μ] over λ, μ ∈ Λ(n, r) (3-8). For a
commutative A-algebra 𝕜, O_q(n)_𝕜 = 𝕜 ⊗_A O_q(n).

Prove the following.

- **Basis.** O_q(n, r) is free over A on the normally ordered monomials (3-10):
  x_(i₁,j₁) ⋯ x_(i_r,j_r) with j₁ ≤ ⋯ ≤ j_r, and i_s ≥ i_(s+1) whenever j_s = j_(s+1). Index
  them as x_A, for A ∈ Mat(λ, μ) with λ, μ ∈ Λ(n, r), by Brundan (3-14). O_q(n, r) is a
  subcoalgebra of finite rank, and the basis is compatible with base change.
- **Block restriction.** For m, n ≥ 0 there is a surjective bialgebra homomorphism
  O_q(m + n) → O_q(m) ⊗ O_q(n) sending x_(i,j) to x_(i,j) ⊗ 1 for i, j ≤ m, to
  1 ⊗ x_(i−m,j−m) for i, j > m, and to 0 otherwise (Brundan Lemma 3.9).
- **Bar involution** (Brundan (3-12)–(3-13), Lemma 3.6). There is a unique antilinear map
  x ↦ x̄ of O_q(n), with q̄ = q⁻¹, that fixes every x_(i,j) and satisfies
  \overline{xy} = q^(λ·μ − λ′·μ′) ȳ x̄ for x of bidegree (λ, λ′) and y of bidegree (μ, μ′). It is an
  involution and an antilinear coalgebra automorphism.
- **Transposition.** The antilinear algebra antiautomorphism T^* : x_(i,j) ↦ x_(j,i) is a
  coalgebra antiautomorphism with T^*(x_A) = x̄_(Aᵀ) (Brundan (3-18)). Hence
  T* = bar ∘ T^* is a linear coalgebra antiautomorphism of O_q(n) with T*(x_A) = x_(Aᵀ)
  (Brundan (3-19)). It is not an algebra map.

*Route for the basis.* Brundan §3 takes it from Brundan 2006, §6, which realizes O_q(n) as a
braided tensor product of quantum symmetric algebras, where normally ordered monomials are the
terminal double indexes. Build that realization here: spanning is straightening with (3-5), and
independence comes from the braided tensor product.

*Route for the bar involution and transposition.* Define the bar involution on the free algebra
by the twisted rule, and check that it preserves the relations (3-5); this is Brundan 2006,
Theorem 16. The coalgebra property is Brundan's induction on degree (Lemma 3.6). For T^*, check
the relations and the coproduct on generators. For T^*(x_A), prove (3-15): x̄_A is the monomial
x_(i,j) of (3-11) with (i, j) in the orbit of A, i₁ ≥ ⋯ ≥ i_r, and j_k ≤ j_(k+1) when i_k = i_(k+1)
(Brundan 2006, Theorem 16). T^* reverses a normally ordered monomial for A into exactly this
monomial for Aᵀ.

*Source:* Brundan §3, (3-5)–(3-15), (3-18), (3-19) and Lemmas 3.6 and 3.9; Brundan 2006,
§6 and Theorem 16; Manin 1988.

*Needs:* Mathlib `FreeAlgebra`, `RingQuot`, `Bialgebra`.

**Checks.**

- n = 1: O_q(1) = A[x_(1,1)].
- n = 2: x_(2,2) x_(1,1) = x_(1,1) x_(2,2) − (q − q⁻¹) x_(2,1) x_(1,2), the case a = 1 of the
  identity in the proof of Brundan Lemma 3.4. O_q(2, 2) has rank 10, the number of monomials of
  degree 2 in four commuting variables.
- At q ↦ 1 the relations become commutativity, and ℤ ⊗_A O_q(n) is Tau Ceti's
  `TauCeti.MatrixMonoid.CoordinateRing` ℤ (Fin n) with the bialgebra structure
  `TauCeti.MatrixMonoid.bialgebra`.

### 3.2 Polynomial representations and the quantum exterior algebra

A *polynomial representation* of q-GL_n over 𝕜 is a finitely generated right
O_q(n)_𝕜-comodule: an object of Tau Ceti's `TauCeti.FGComoduleCat` 𝕜 O_q(n)_𝕜, with the
monoidal structure that Tau Ceti gives it over a bialgebra (Brundan §3). It has *degree r* if
its coaction lands in M ⊗ O_q(n, r)_𝕜.

- **The natural representation.** V is free on v₁, …, v_n with η(v_j) = Σ_i v_i ⊗ x_(i,j)
  (3-22). The braiding c_(V,V) of Brundan (1-5) is a comodule endomorphism of V ⊗ V with
  (c_(V,V) + q)(c_(V,V) − q⁻¹) = 0, and the span of the vectors (3-23),
  v_j ⊗ v_i + q v_i ⊗ v_j for i < j and v_k ⊗ v_k, is the kernel of c_(V,V) − q⁻¹. So it is a
  subcomodule.
- **The quantum exterior algebra.** Λ(V) is SpidersAndWebs §1.2's Λ_A, with vᵢ = xᵢ (for n = 0,
  Λ(V) = A), made into a comodule algebra. It is Brundan's quotient of the tensor algebra T(V) by
  the two-sided ideal generated by the vectors (3-23) (Brundan (3-24)): those generators are the
  relations v_j v_i = −q v_i v_j for i < j and v_i² = 0 of Λ_A. It is free on the monomials
  v_I = v_(i₁) ∧ ⋯ ∧ v_(i_r) for I = {i₁ < ⋯ < i_r}, by SpidersAndWebs §1.2. Its coaction is η(v_J) = Σ_I v_I ⊗ x_(I,J), with
  the quantum minors x_(I,J) of (3-25). Λ^r V = 0 for r > n, and Λ^n V is free of rank one with
  coaction v_(1,…,n) ↦ v_(1,…,n) ⊗ det_q, for the quantum determinant
  det_q = Σ_(w ∈ S_n) (−q)^(ℓ(w)) x_(w(1),1) ⋯ x_(w(n),n) (3-21).
- **Exterior tensor products.** For a composition λ, Λ^λ V = Λ^(λ₁)V ⊗ ⋯ ⊗ Λ^(λ_ℓ)V (4-15), a
  polynomial representation of degree |λ|.

*Source:* Brundan §3, (1-5) and (3-21)–(3-25); (4-15).

*Needs:* §3.1; SpidersAndWebs §1.2; Tau Ceti `TauCeti.FGComoduleCat` and its monoidal structure.

**Checks.**

- n = 2: c_(V,V) has eigenvalue q⁻¹ on the three vectors v₁ ⊗ v₁, v₂ ⊗ v₂ and
  v₂ ⊗ v₁ + q v₁ ⊗ v₂, and eigenvalue −q on v₂ ⊗ v₁ − q⁻¹ v₁ ⊗ v₂.
- The coaction on Λ^2 V for n = 2 is v₁ ∧ v₂ ↦ v₁ ∧ v₂ ⊗ det_q, with
  det_q = x_(1,1) x_(2,2) − q x_(2,1) x_(1,2).

### 3.3 The q-Schur algebra and the standard q-Schur category

**The q-Schur algebra.** Define S_q(n, r) = O_q(n, r)* with the convolution product (4-1), as
Tau Ceti's `TauCeti.ConvolutionDual` A O_q(n, r). Tau Ceti builds the classical Schur algebra
`TauCeti.SchurAlgebra` the same way. Define:

- the idempotents 1_λ, for λ ∈ Λ(n, r), equal to ε on O_q[λ, λ] and to 0 on the other blocks,
  so that 1_λ S_q(n, r) 1_μ = O_q[λ, μ]*
- the standard basis {ξ_A}, dual to the normally ordered monomials {x_A}
- the structure constants Z(A, B, C) = ⟨ξ_A ⊗ ξ_B, Δ(x_C)⟩ (4-8), so that
  ξ_A ∘ ξ_B = Σ_C Z(A, B, C) ξ_C (4-9)

Prove the following.

- **Comodules are modules.** For a coalgebra C over 𝕜, free of finite rank, right C-comodules
  are the same as left C*-modules: a 𝕜-linear map is a comodule map if and only if it is a
  C*-module map. Let S_q(n, r)_𝕜 = 𝕜 ⊗_A S_q(n, r) = (O_q(n, r)_𝕜)*. So polynomial representations
  of degree r over 𝕜 are S_q(n, r)_𝕜-modules, with the same morphisms.
- **Stability** (Brundan Lemma 4.2). Let A′ ∈ Mat(λ′, μ′), B′ ∈ Mat(μ′, ν′) and
  C′ ∈ Mat(λ′, ν′), and let i, j, k be indices with λ′_i = μ′_j = ν′_k = 0. Delete row i and
  column j of A′, row j and column k of B′, and row i and column k of C′. Then Z(A, B, C) =
  Z(A′, B′, C′).
- **Block embedding.** The dual of the block restriction of §3.1 is an injective algebra map
  ⊕_(a+b=r) S_q(m, a) ⊗ S_q(n, b) → S_q(m + n, r), with ξ_A ⊗ ξ_B ↦ ξ_(diag(A,B)) (4-2).
- **The standard q-Schur category** (Brundan Theorem 5.1). Schur^std(A) has:
  - objects all compositions
  - Hom(μ, λ) = 0 if |λ| ≠ |μ|, and otherwise the free ℤ[q,q⁻¹]-module on
    {ξ_A : A ∈ Mat(λ, μ)}
  - tensor product the concatenation of compositions on objects and ξ_A ⋆ ξ_B = ξ_(diag(A,B)) on
    morphisms
  - composition by (4-9), after padding λ, μ and the matrices with zeros to a common length

  Composition is well defined by stability. Schur^std(A) is a strict A-linear monoidal category
  with unit the empty composition and 1_λ = ξ_(diag(λ₁,…,λ_ℓ)). Associativity comes from
  S_q(n, r), and the interchange law from the block embedding. Its full subcategory on Λ(n, r)
  has path algebra S_q(n, r) (Brundan (5-1)). For a commutative A-algebra 𝕜,
  Schur^std(𝕜) = 𝕜 ⊗_A Schur^std(A).
- **Transposition.** The dual of T* gives a strict A-linear monoidal isomorphism
  T : Schur^std(A) → Schur^std(A)^op, the identity on objects, with T(ξ_A) = ξ_(Aᵀ) (Brundan (5-4)).

*Source:* Brundan §4, (4-1), (4-2), (4-8), (4-9) and Lemma 4.2; §5, Theorem 5.1, Remark 5.2 and
(5-4).

*Needs:* §§3.1–3.2; Tau Ceti `TauCeti.ConvolutionDual`.

**Checks.**

- n = 1: S_q(1, r) = A, and Hom_(Schur^std)((r), (r)) = A·1_(r).
- Hom_(Schur^std)((1, 1), (2)) is free of rank one on the merge ξ_([1 1]). Hom((1, 1), (1, 1)) is
  free of rank two, since Mat((1, 1), (1, 1)) has the two matrices diag(1, 1) and the
  permutation matrix.
- At q ↦ 1, ℤ ⊗_A S_q(n, r) is the classical Schur algebra `TauCeti.SchurAlgebra` of
  [ModularSchurWeyl](../ModularSchurWeyl/README.md): O_q(n, r) is free of finite rank, so its dual
  commutes with base change, and §3.1's check identifies ℤ ⊗_A O_q(n, r) with the classical
  coordinates.

### 3.4 The Hecke algebra and tensor space

Let H_r be Brundan's Hecke algebra over A, on generators τ₁, …, τ_(r−1) with
(τᵢ + q)(τᵢ − q⁻¹) = 0 and the braid relations, and with basis {τ_w : w ∈ S_r}. It is Tau Ceti's
`TauCeti.TypeAHeckeAlgebra` A q r through τᵢ ↦ −T(i − 1), since `TauCeti.TypeAHeckeAlgebra` has
(T − q)(T + q⁻¹) = 0. Under this map τ_w goes to (−1)^(ℓ(w)) times the basis element of
`TauCeti.TypeAHeckeAlgebra.basisTw` for w.

Prove the following.

- **The Schur idempotent** (Brundan Lemma 4.3). For r ≤ n and ω = (1^r, 0^(n−r)) ∈ Λ(n, r),
  there is an algebra isomorphism H_r ≅ 1_ω S_q(n, r) 1_ω sending τ_w to ξ_A for the permutation
  matrix with a_(w(i),i) = 1.
- **Tensor space.** H_r acts on V^(⊗r) on the right, with τᵢ acting as c_(V,V) on the factors
  i and i + 1. This action commutes with S_q(n, r), and S_q(n, r) → End_(H_r)(V^(⊗r)) is an
  algebra isomorphism (Brundan (4-10)).
- **Permutation modules.** For λ ∈ Λ(n, r), let M(λ) = X_λ ⊗_(H_λ) H_r be Brundan's right
  permutation module, induced from the parabolic subalgebra H_λ. The maps f_λ of (4-11) give an
  H_r-module isomorphism ⊕_λ M(λ) ≅ V^(⊗r) (4-12), and ξ_A acts through it by Brundan's formula
  (4-13) (Lemma 4.4).
- **Signed permutation modules** (Brundan Lemma 4.5). For m ≥ 0 and the left signed permutation
  modules N(λ) = H_r ⊗_(H_λ) Y(λ), λ ∈ Λ(m, r), there is an algebra isomorphism
  S_q(m, r) ≅ End_(H_r)(⊕_λ N(λ)), with ξ_A acting by Brundan's explicit formula.

*Route for (4-10).* Use the permutation modules, as Brundan does after Dipper–James 1986.
End_(H_r)(⊕_λ M(λ)) has a basis indexed by the double cosets S_λ \ S_r / S_μ, which are in
bijection with Mat(λ, μ) (Brundan §2), by the Mackey theorem. Lemma 4.4 shows that this basis is
the image of the standard basis, so the map is an isomorphism. The Mackey basis exists over every
commutative A-algebra 𝕜, so (4-10) and Lemma 4.5 hold over 𝕜, as §3.7 uses.

*Source:* Brundan §4, Lemmas 4.3–4.5 and (4-10)–(4-13); Dipper–James 1986.

*Needs:* §§3.2–3.3; Tau Ceti `TauCeti.TypeAHeckeAlgebra` and `TauCeti.TypeAHeckeAlgebra.basisTw`.

**Checks.**

- r = 2, n = 2: End_(H_2)(V ⊗ V) has rank Σ |Mat(λ, μ)| over λ, μ ∈ Λ(2, 2). The nine terms
  are 1, except |Mat((1,1), (1,1))| = 2, so the rank is 10, the rank of O_q(2, 2).
- r = 2: τ₁ acts on v₁ ⊗ v₂ by v₂ ⊗ v₁, and on v₁ ⊗ v₁ by q⁻¹ v₁ ⊗ v₁.

### 3.5 Presentations

**Definition.** Let 𝕜 be a commutative A-algebra. Define Schur_q(𝕜) as the 𝕜-linear monoidal
category given by the upward presentation of SpidersAndWebs §0.3:

- **Objects:** finite words in labels k ≥ 1, all upward, with no upper bound on the labels.
- **Generating morphisms:** the merges m_(k,l) and the splits s_(k,l), for k, l ≥ 1.
- **Relations:** associativity (relation 3 of §1.1) and the square switch (relation 7), for
  the instances whose left-hand side has every edge labelled ≥ 0, with the right-hand terms that
  have an edge labelled < 0 omitted and 0-labelled edges erased. These are
  Brundan's (1-1) and (1-3), the latter for a, b, c, d ≥ 0 with d ≤ a and c ≤ b + d. The rungs
  are the upward rungs of §1.1, without the bound N. Relation 4 is the instance of relation 7 on
  (k, 0) (§1.1, *Remarks*).

Prove the following.

- **Presentation** (Brundan Theorem 2). The functor Schur_q(A) → Schur^std(A) that sends a word
  to its strict composition, m_(a,b) to ξ_([a b]) and s_(a,b) to the standard basis vector of the
  2 × 1 matrix with entries a, b is an isomorphism onto the full subcategory on strict
  compositions. The same holds over every 𝕜: the Hom modules of Schur_q(𝕜) are base changes of
  those of Schur_q(A), by the base-change argument of SpidersAndWebs §0.3 (cokernels of the same
  presentation), which applies verbatim to upward presentations, and Schur^std(𝕜) is defined by
  base change.
- **Relations.** In Brundan's Theorem 2 a merge or split along a string of thickness 0 is an
  identity (Brundan p. 66). Relation 3 is (1-1), and the imposed instances of relation 7 are
  (1-3) in rung notation.

*Route.* Brundan's straightening argument: Theorem 6.1 presents Schur^std(A) by merges, splits
and positive crossings with 0-strings, and Theorem 6.3 removes the crossings. Brundan derives
some relations used in the proof of Theorem 6.1 (p. 98), and the second relation of (6-6) in the
proof of Theorem 6.3 (p. 102), in the appendix of the arXiv version. For the presentations
without 0-strings (Brundan p. 110): the relations hold by contracting 0-strings in those of
Theorems 6.1 and 6.3. Completeness of the relations of Theorem 1 is a straightening argument, the
same as in the proof of Theorem 6.1. Theorem 2 follows from Theorem 1 as Theorem 6.3 follows from
Theorem 6.1.

*Source:* Brundan Theorems 1, 2, 6.1 and 6.3.

*Needs:* §§1.1, 3.3; SpidersAndWebs §0.3.

**Checks.**

- In Schur_q(A), s_(1,1) ≫ m_(1,1) = [2]·id_(2↑) (relation 4). On the standard side, the merge
  after the split is [2] ξ_((2)) (Brundan Lemma 5.10 with a = b = 1).

### 3.6 Exterior words as U-modules

Prove the following.

Write U_q(gl_n), U_A, V, Λ, M_(a,b) and M′_(a,b) for the objects of *Conventions* at rank n.

- **Change of conventions.** The map Eᵢ ↦ q Kᵢ⁻¹Eᵢ, Fᵢ ↦ q⁻¹ FᵢKᵢ, which fixes the torus, is an
  isomorphism of Hopf algebras from U^B to U_q(gl_n) of *Conventions*. It maps Lusztig's integral
  form onto U_A: it sends each divided power Eᵢ^(r), Fᵢ^(r) to a unit multiple of a toral element
  times Eᵢ^(r), Fᵢ^(r), and fixes the toral binomials. Along it, Brundan's natural module, with
  Eᵢvⱼ = δ_(i+1,j)vᵢ, Fᵢvⱼ = δ_(i,j)vᵢ₊₁ and Dᵢvⱼ = q^(δ_(i,j))vⱼ, is V by vⱼ ↦ xⱼ. His exterior
  algebra (§3.2) is Λ, with vᵢ ∧ ⋯ ∧ vⱼ ↦ xᵢ ⋯ xⱼ on increasing monomials. On increasing
  monomials, his merge (5-5) is M_(a,b), and his split (the display after (5-5)) sends x_K to
  Σ q^(−ab)(−q)^(inv(I,J)) x_I ⊗ x_J over the decompositions K = I ⊔ J with |I| = a, where
  inv(I, J) is the number of pairs (i, j) ∈ I × J with i > j. This is M′_(a,b).
- **Comodule maps are U-linear.** For every commutative A-algebra 𝕜 and compositions λ, μ of
  size r with entries at most n, every comodule map Λ^μ V → Λ^λ V is U_𝕜-linear as a map
  Λ^μ_𝕜 → Λ^λ_𝕜.
- **Jimbo's theorem** (over ℚ(q)). For n, r ≥ 0, the image of U_q(gl_n) in End(V^(⊗r)), acting
  through the coproduct, is the commutant of the right action of H_r of §3.4.
- **Comparison on exterior words.** Let 𝕜 be A or ℚ(q), and let λ, μ be compositions of size r
  with entries at most n. Identify Brundan's Λ^μ V with Λ^μ_𝕜 of *Conventions* along the change
  of conventions. Then a 𝕜-linear map Λ^μ_𝕜 → Λ^λ_𝕜 is a comodule map if and only if it is
  U_𝕜-linear: Hom_(q-GL_n)(Λ^μ V, Λ^λ V) = Hom_(U_𝕜)(Λ^μ_𝕜, Λ^λ_𝕜). For n = N these are the Hom
  modules of FundRep_𝕜(GL_N) (SpidersAndWebs §1.3).

*Route for comodule maps.* On V ⊗ V, τ₁ acts as q⁻¹·id − M′_(1,1) ∘ M_(1,1) (compare on basis
vectors with the checks of §3.4), and M_(1,1), M′_(1,1) are U_A-linear (SpidersAndWebs §1.2). So
the image of U_A in End_A(V^(⊗r)) commutes with H_r, and by (4-10) it lies in the image of
S_q(n, r). Hence U_𝕜 acts on V^(⊗r)_𝕜 through S_q(n, r)_𝕜. The quotient map V^(⊗r) → Λ^μ V is
the multiplication of Λ, so it is a comodule map and U_𝕜-linear, and U_𝕜 acts on Λ^μ_𝕜 through
S_q(n, r)_𝕜 as well. Comodule maps are S_q(n, r)_𝕜-linear (§3.3), hence U_𝕜-linear.

*Route for Jimbo's theorem.* Baumann Theorem 4 is Jimbo's theorem in Baumann's conventions: send his v to q⁻¹, his
K_γ to D^(−γ) and fix Eᵢ, Fᵢ. His coproduct and natural module then become Brundan's, and his
Hecke generator T_(s_i) acts by q⁻¹τᵢ, so the two Hecke algebras have the same commutant. Prove the
theorem here by comparing dimensions over ℚ(q):
- The image of U_q(gl_n) lies in the commutant, as in the route for comodule maps.
- By (4-10) the commutant is the faithful image of S_q(n, r). Over ℚ(q) this is the base change of
  (4-10): both sides are free of finite rank, and End_(H_r) commutes with flat base change.
- V^(⊗r) is completely reducible (QuantumGroupsAtRootsOfUnity §3.2). By the dimension-count lemma
  (QuantumGroupsAtRootsOfUnity §4.2), Δ(ν) ⊗ V has the factors Δ(ν + εᵢ) with ν + εᵢ dominant.
  So the constituents of V^(⊗r) are the Δ(ν) for ν ⊢ r with at most n rows, each occurring.
- End Δ(ν) = ℚ(q) (QuantumGroupsAtRootsOfUnity §1.3). By density, the image of U_q(gl_n) has
  dimension Σ_ν (dim Δ(ν))².
- By the RSK correspondence (Brundan (7-5); RepresentationTheory/SchurWeyl §7.2),
  dim S_q(n, r) = Σ_(λ,μ ∈ Λ(n,r)) |Mat(λ, μ)| = Σ_(κ ⊢ r) d_κ², with
  d_κ = Σ_(λ ∈ Λ(n,r)) |Std(λ, κ)|.
- d_κ = 0 if κ has more than n rows, since a semistandard tableau with entries at most n has at
  most n rows. Otherwise d_κ = dim Δ(κ):
  - ch Δ(κ) is the Weyl character (QuantumGroupsAtRootsOfUnity §1.3). For gl_n, the Weyl character
    formula ch_κ · a_δ = a_(κ+δ), with δ = (n − 1, …, 1, 0), and Jacobi's bialternant formula
    (Tau Ceti `TauCeti.schurPoly_mul_alternant`) identify it with s_κ(x₁, …, x_n).
  - The coefficient of x^λ in s_κ(x₁, …, x_n) is |Std(λ, κ)|
    (`TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm`, with the symmetry of s_κ).

For the comparison over ℚ(q), the algebra S_q(n, r)_(ℚ(q)) acts on V^(⊗r) through the same
commutant ((4-10), §3.4), so it has the same image as U_q(gl_n). Each Λ^μ V is a quotient of
V^(⊗r) by a submodule for both actions, compatibly with the two quotient maps. So both actions on
Λ^μ V and Λ^λ V factor through that common image, and the two intertwining conditions agree.
Comodule maps are S_q(n, r)-linear maps (§3.3). Degree zero is the unit case. Over A, both Hom
modules are the intersections of Hom_A(Λ^μ_A, Λ^λ_A) with their counterparts over ℚ(q), because
the modules are free and U_(ℚ(q)) = ℚ(q) ⊗_A U_A.

*Source:* Brundan pp. 68–69, (5-5) and the display after it; Baumann §§1.2–1.3 and Theorem 4.

*Needs:* §§3.2–3.4; QuantumEnvelopingAlgebras §§1.2 and 3.1; SpidersAndWebs §§1.2 and 1.3;
QuantumGroupsAtRootsOfUnity §§1.3, 3.2 and 4.2; RepresentationTheory/SchurWeyl §7.2; Tau Ceti
`TauCeti.schurPoly_mul_alternant` and `TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm`.

**Checks.**

- The change of conventions preserves [Eᵢ, Fᵢ] = (Kᵢ − Kᵢ⁻¹)/(q − q⁻¹): the two scalars q and q⁻¹
  multiply to 1, and Kᵢ⁻¹EᵢFᵢKᵢ = EᵢFᵢ.
- N = 2, a = b = 1: the split sends x₁x₂ to q⁻¹ x₁ ⊗ x₂ − x₂ ⊗ x₁, which is M′_(1,1)(x₁x₂) of
  §2.1's check.

### 3.7 The realization functor

Prove the following.

- **The maps φ_A** (Brundan Lemma 4.6). For λ, μ ∈ Λ(m, r) and A ∈ Mat(λ, μ), there is a unique
  comodule map φ_A : Λ^μ V → Λ^λ V compatible, through the quotient maps V^(⊗r) → Λ^μ V and
  V^(⊗r) → Λ^λ V, with right multiplication by Brundan's element
  Σ_w (−1)^(ℓ(w)+ℓ(d_A)) q^(ℓ(w₀)−ℓ(w)) τ_w⁻¹ τ_(d_A)⁻¹ of H_r. Here:
  - d_A ∈ S_r is the minimal-length representative of the double coset in S_λ\S_r/S_μ
    corresponding to A (Brundan §2).
  - μ⁺ is the composition read from the entries of A down the columns, leftmost column first
    (Brundan Lemma 2.1).
  - w runs over the minimal-length representatives (S_(μ⁺)\S_μ)_min.
  - w₀ is the longest element of (S_(μ⁺)\S_μ)_min, not of S_r.
- **Truncation.** Let 𝕜 be a field under A and n ≤ n′. For a module M of Rep_q(GL_n′) with
  weights in ℕ^(n′), let Tr M be the sum of the weight spaces of M whose weights vanish outside
  the first n coordinates. It is a module of Rep_q(GL_n) through the inclusion
  U_𝕜(gl_n) ⊆ U_𝕜(gl_n′) on the first n indices, and Tr is an exact functor. If M has a Weyl
  filtration and N, with weights in ℕ^(n′), has a dual Weyl filtration, then restriction
  Hom_(GL_n′)(M, N) → Hom_(GL_n)(Tr M, Tr N) is surjective. For every composition λ,
  Tr(Λ^λ_𝕜) over gl_n′ is Λ^λ_𝕜 over gl_n.
- **Hom dimensions.** For a field 𝕜 under A and compositions λ, μ of size r with entries at most
  n, dim_𝕜 Hom_(U_𝕜)(Λ^μ_𝕜, Λ^λ_𝕜) = Σ_(κ ⊢ r, κ₁ ≤ n) |Std(μ, κ)|·|Std(λ, κ)|. For n ≥ r
  this is |Mat(λ, μ)|.
- **Endomorphism algebras** (Brundan Theorem 4.7). For all m, n, r ≥ 0, sending ξ_A to φ_A on
  the summand Λ^μ V and to 0 on the others defines a surjective algebra homomorphism
  S_q(m, r) → End_(q-GL_n)(⊕_(λ ∈ Λ(m,r)) Λ^λ V). It is an isomorphism if n ≥ r.
- **The realization functor** (Brundan Theorem 5.4). For every n ≥ 0 there is a full A-linear
  monoidal functor Σ^B_n from Schur^std(A) to polynomial representations of q-GL_n, with
  λ ↦ Λ^λ V and ξ_A ↦ φ_A. It sends merges and splits to Brundan's merge (5-5) and split (the
  display after it). Over every field 𝕜 under A the induced functor is full (Brundan Remark
  5.5(2)). For |λ|, |μ| ≤ n it is bijective on Hom(μ, λ) (Remark 5.5(1)).

*Route for truncation.* Weights add under ⊗, and those of the Λ^k_𝕜 lie in {0, 1}^(n′), so a
tensor of weight vectors of Λ^λ_𝕜 over gl_n′ lies in Tr exactly when every factor involves only
x₁, …, x_n. These span Λ^λ_𝕜 over gl_n, with the same action of U_𝕜(gl_n) (SpidersAndWebs
§1.2). For the surjectivity:
- Let M = Δ(ν). It is generated by its highest weight vector v_ν over U^−_𝕜
  (QuantumEnvelopingAlgebras §4.1), and its weights lie in ℕ^(n′), being those of its character
  (QuantumGroupsAtRootsOfUnity §1.3). A product of divided powers Fᵢ^(a) moves weight from
  coordinate i to i + 1, so it never decreases the total weight outside the first n coordinates,
  and a factor Fᵢ^(a) with i ≥ n either raises it or, for i > n, needs weight at coordinate i > n.
  - If ν has more than n parts, Tr Δ(ν) = 0.
  - Otherwise Tr Δ(ν) is spanned by the products in the Fᵢ^(a) with i < n applied to v_ν, so it
    is generated by v_ν over U_𝕜(gl_n). A map Tr Δ(ν) → Tr N is determined by the image w of
    v_ν, which is killed by the Eᵢ^(a) with i < n. It is also killed by those with i ≥ n, since
    they would make coordinate i + 1 > n negative and N has weights in ℕ^(n′). So w is
    primitive for gl_n′, and the map is the restriction of the map Δ(ν) → N with v_ν ↦ w
    (QuantumGroupsAtRootsOfUnity §1.3).
- In general, induct on the length of a Weyl filtration, with 0 → M′ → M → Δ(ν) → 0. Since
  Ext¹(Δ(ν), N) = 0 (QuantumGroupsAtRootsOfUnity §1.5), the sequence of Hom spaces over gl_n′ is
  short exact. The sequence over gl_n is left exact, since Tr is exact. Surjectivity on the outer
  terms gives it in the middle.

Donkin 1998, 4.2(11), as cited by Brundan, is the q-Schur form of this statement.

*Route for Hom dimensions.* By SpidersAndWebs §1.3, each Λ^λ_𝕜 is a tilting module of
Rep_q(GL_n). For M Weyl-filtered and N dual-Weyl-filtered, dim Hom(M, N) =
Σ_ν (M : Δ(ν))·(N : ∇(ν)), by induction along the filtrations from Ext¹(Δ, ∇) = 0
(QuantumGroupsAtRootsOfUnity §1.5) and Hom(Δ(ν), ∇(ν′)) = δ_(νν′)𝕜 (its §1.4). The
multiplicities are determined by characters, since ch Δ(ν) = ch ∇(ν) and the Weyl characters are
linearly independent. Λ^k_𝕜 ≅ Δ(ε₁ + ⋯ + ε_k) (SpidersAndWebs §1.2) has minuscule highest
weight. So Δ(ν) ⊗ Λ^k_𝕜 has a Weyl filtration with factors Δ(ν + ε_I), over the k-subsets I with
ν + ε_I dominant (QuantumGroupsAtRootsOfUnity §§4.2–4.3): this is the Pieri rule for a vertical
strip. Iterating, the multiplicity of Δ(κ′) in Λ^μ_𝕜, for κ′ the transpose of κ, is |Std(μ, κ)|.
Transposing the successive vertical strips gives horizontal strips of κ. Filling the i-th strip
with the entry i gives a semistandard tableau of shape κ and content μ, and every such tableau
arises once. The partitions κ′ with at most n rows are those with κ₁ ≤ n. For n ≥ r every κ ⊢ r
has κ₁ ≤ n, and the sum is |Mat(λ, μ)| by the RSK correspondence (Brundan (7-5);
RepresentationTheory/SchurWeyl §7.2).

⚠ Brundan's proof of Theorem 8.3 (p. 109) prints the multiplicities as |Row(μ, κ)| and
|Row(λ, κ)|. Row tableaux overcount: for μ = (1, 1) and κ = (1, 1), Row(μ, κ) has the two
fillings 1 over 2 and 2 over 1, while Std(μ, κ) has one. Use |Std|, as above. The statement of
Theorem 8.3 is unaffected.

*Route for Theorem 4.7.* First over every field 𝕜 under A, then over A. Over 𝕜, identify Λ^λ V
with Λ^λ_𝕜 along the change of conventions of §3.6. Comodule maps between them are U_𝕜-linear
(§3.6), so the realization map lands in comodule maps, which lie in U_𝕜-linear maps.

- **n ≥ r.** Write v = v₁ ⊗ ⋯ ⊗ v_r and v̄ for its image in Λ^λ V. The Schur functor π,
  truncation by the idempotent 1_ω of §3.4, sends Λ^λ V to its ω-weight space, a left H_r-module
  through Lemma 4.3.
  - For x ∈ S_r, τ_x v = v τ_x, since both are v_(x(1)) ⊗ ⋯ ⊗ v_(x(r)) (Brundan p. 86). So the
    left and right actions of H_r agree on v.
  - π(Λ^λ V) ≅ N(λ), with v̄ ↦ 1 ⊗ n_λ: the parabolic subalgebra H_λ acts on v̄ by the character
    of Y(λ), since v̄τᵢ = −q v̄ for sᵢ ∈ S_λ by the relations of Λ; so h ⊗ n_λ ↦ h v̄ is well
    defined. It is surjective, since the ω-weight space is spanned by the images of the
    v_(x(1)) ⊗ ⋯ ⊗ v_(x(r)). Both sides have dimension r!/(λ₁! ⋯ λ_ℓ!).
  - π(φ_A) is the action of ξ_A on ⊕_λ N(λ) of Lemma 4.5, over 𝕜 by §3.4. Both are H_r-linear,
    and 1 ⊗ n_μ generates N(μ). On it they agree: φ_A sends v̄ to the image of v under a right
    multiplication by an element of H_r (Lemma 4.6), ξ_A sends it to the image of v under a left
    multiplication (Lemma 4.5 through Lemma 4.3), and the first point identifies the two vectors,
    as in Brundan's proof of Theorem 4.7 (pp. 86–87). So the realization map followed by π is the
    isomorphism of Lemma 4.5, and the realization map is injective.
  - Its target, the U_𝕜-linear maps, has dimension Σ_(λ,μ) |Mat(λ, μ)| = dim S_q(m, r) by the
    Hom dimensions. So the realization map is bijective onto comodule maps, which equal the
    U_𝕜-linear maps, and π is bijective on these Hom spaces.
  - It is an algebra homomorphism, because composing with the functor π gives the algebra
    isomorphism of Lemma 4.5.
- **n < r.** Take n′ ≥ r. The realization map for n is the one for n′ followed by Tr, since Tr
  sends φ_A to φ_A: V_n^(⊗r) ⊆ V_(n′)^(⊗r) is stable under H_r, the quotient maps onto the
  Λ^λ V commute with the inclusion, and the uniqueness in Lemma 4.6 applies. The first is bijective onto U_𝕜(gl_n′)-linear
  maps, and Tr is surjective onto U_𝕜(gl_n)-linear maps by *Truncation*, since each Λ^μ_𝕜 is
  tilting. So the realization map for n is surjective onto U_𝕜-linear maps, and these equal the
  comodule maps. It is an algebra homomorphism because Tr is a functor.
- **From fields to A.** For X = Λ^μ V and Y = Λ^λ V of degree r, consider the complex of finite
  free A-modules

    1_λ S_q(m, r) 1_μ → Hom_A(X, Y) → Hom_A(X, Y ⊗ O_q(n, r)).

  The first map is the realization map, and the second is f ↦ ρ_Y f − (f ⊗ 1) ρ_X, whose kernel
  is the comodule maps. Base change commutes with all three terms. Fullness over each residue field
  is exactness at the middle term there. At a maximal ideal, split off identity blocks along
  invertible entries until both remaining maps vanish over the residue field. Exactness there forces
  the remaining middle term to have rank zero, so the complex is exact at the middle term over the
  localization (Stacks Project, Lemma 10.102.2). Exactness at every maximal ideal gives fullness over
  A. For n ≥ r the map is also injective over A, because S_q(m, r) is free over the domain A and
  the map is injective over ℚ(q).

Theorem 5.4 follows: functoriality and fullness from Theorem 4.7 with m ≥ ℓ(λ), ℓ(μ), ℓ(ν), and
monoidality from φ_A ⊗ φ_B = φ_(diag(A,B)), visible in the formula of Lemma 4.6.

*Source:* Brundan Lemma 4.6, Theorem 4.7, Theorem 5.4, Remark 5.5 and the proof of Theorem 8.3;
Donkin 1998, 4.2(11); Stacks Project, Lemma 10.102.2.

*Needs:* §§3.1–3.4, 3.6; QuantumEnvelopingAlgebras §4.1; SpidersAndWebs §§1.2 and 1.3;
QuantumGroupsAtRootsOfUnity §§1.1, 1.3–1.5, 4.2 and 4.3; RepresentationTheory/SchurWeyl §7.2.

**Checks.**

- n = 1, λ = μ = (1, 1): Λ^(1,1) V = V ⊗ V has rank one, so its endomorphism algebra is A, while
  End_(Schur^std)((1, 1)) has rank two. Σ^B_1 is full, and it kills the merge followed by the
  split, which factors through Λ² V = 0.
- n ≥ 2, λ = μ = (1, 1): Σ^B_n is bijective on End((1, 1)), both sides of rank two.

### 3.8 Codeterminants and truncation

Let 𝒦 be the path algebra of Schur^std(A), with idempotents 1_λ. For P ∈ Row(λ, κ) write
ϕ_P = ξ_(A(P)).

Prove the following.

- **Spanning** (Brundan Lemma 7.3). For |λ| = |μ| = r, 1_λ 𝒦 1_μ is spanned by the products
  ϕ_P T(ϕ_Q) with P ∈ Row(λ, κ), Q ∈ Row(μ, κ) and κ ⊢ r the dominant conjugate of μ.
- **Straightening** (Brundan Lemma 7.4). Order partitions lexicographically. Order tableaux of
  one shape lexicographically by the sequence of their entries read right to left along rows,
  top row first. For P ∈ Row(λ, κ) not semistandard, ϕ_P is an A-linear combination of:
  - the ϕ_S with S ∈ Row(λ, κ) and S <_lex P
  - products ϕ_(P′) T(ϕ_(Q′)) with P′ ∈ Row(λ, κ′), Q′ ∈ Row(κ, κ′) and κ′ >_lex κ
- **RSK count.** |Mat(λ, μ)| = Σ_(κ ⊢ r) |Std(λ, κ)|·|Std(μ, κ)| (Brundan (7-5)). This is the
  RSK correspondence for nonnegative integer matrices of RepresentationTheory/SchurWeyl §7.2.
- **Codeterminant basis** (Brundan Theorem 7.5). 𝒦 is a symmetrically based quasihereditary
  algebra in the sense of Brundan Definition 7.1, with weight poset Λ⁺ under the dominance
  order, anti-involution T and X(λ, κ) = {ϕ_P : P ∈ Std(λ, κ)}. In particular, the codeterminants
  ϕ_P T(ϕ_Q), for κ ⊢ r, P ∈ Std(λ, κ) and Q ∈ Std(μ, κ), form a basis of 1_λ 𝒦 1_μ over A. Along
  §3.5, on strict compositions these are Brundan's ξ_(A(P)) ξ_(A(Q)ᵀ) of Theorem 3.
- **Truncation** (Brundan Theorem 8.1). For N ≥ 0, let I_N be the tensor ideal of Schur^std(A)
  generated by the identities 1_((c)) with c > N, and let I_N also denote its image in
  Schur_q(A) along §3.5. Then I_N is the two-sided ideal of 𝒦 generated by the 1_κ for partitions
  κ with κ₁ > N, and the images of the codeterminants with κ₁ ≤ N form a basis of the path
  algebra of Schur^std(A)/I_N. So for words s, t with labels at most N,
  Hom_(Schur_q(A)/I_N)(s, t) is free of rank
  R(s, t) = Σ_(κ₁ ≤ N) |Std(s, κ)|·|Std(t, κ)|, compatibly with base change.

*Route.* Spanning and straightening are Brundan's computations with the coalgebra structure of
O_q(n). The basis follows by induction on the lexicographic orders, with the RSK count for the
number of codeterminants. For the truncation, every composition with a part c > N is isomorphic
to a partition κ with κ₁ > N, so I_N is the ideal generated by those 1_κ. These κ form an upper
set of Λ⁺. In a based quasihereditary algebra, the ideal generated by the 1_κ of an upper set U
has basis the triangular basis elements through weights in U (Brundan–Stroppel 2024, Corollary
5.6, as cited in the proof of Theorem 8.1). Brundan–Stroppel work over a field (Brundan Remark
7.2). Over A, prove the statement directly by downward induction on U ⊆ {κ ⊢ r}, a finite set,
removing one maximal weight at a time.

*Source:* Brundan §7, Definition 7.1, Lemmas 7.3–7.4, Theorem 7.5 and (7-5); Theorems 3 and
8.1; Brundan–Stroppel 2024.

*Needs:* §§3.3, 3.5; RepresentationTheory/SchurWeyl §7.2.

**Checks.**

- λ = μ = (1, 1, 1): R = 2² + 1² = 5 for N = 2, from the shapes (2, 1) and (1, 1, 1). Without
  the bound κ₁ ≤ N the shape (3) adds 1, giving the untruncated rank 3! = 6 = |Mat(λ, μ)|.
- For the content (1, N−1) with N ≥ 2, only the shapes (N) and (N−1, 1) have semistandard
  tableaux, one each. The N−1 entries 2 lie in distinct columns, so κ₁ ≥ N−1. For N ≥ 4 this
  excludes the transposed shapes (2, 1^(N−2)) and (1^N). For N = 3, (2, 1^(N−2)) = (N−1, 1).

### 3.9 The integral realization of the truncation

Prove the following.

- **Faithfulness over ℚ(q)** (Brundan Theorem 8.3, over ℚ(q)). For compositions λ, μ of size r
  with entries at most N, dim_(ℚ(q)) Hom_(q-GL_N)(Λ^μ V, Λ^λ V) = R(μ, λ). Hence Σ^B_N induces a
  fully faithful functor from Schur^std(ℚ(q))/I_N to polynomial representations of q-GL_N over
  ℚ(q).
- **The bounded q-Schur category.** For N ≥ 1 and a commutative A-algebra 𝕜, write I_N also for
  the base change to Schur_q(𝕜) of the ideal of §3.8, and let Schur_q^N(𝕜) be the full subcategory of
  Schur_q(𝕜)/I_N on the words with all labels at most N. Every other word is a zero object of
  Schur_q(𝕜)/I_N, since its identity factors through some 1_((c)) with c > N.
- **Integral realization** (Brundan Corollary 8.4). The kernel of Σ^B_N over A is I_N. Let
  Σ_N : Schur_q^N(A) → FundRep_A(GL_N) be the functor that Σ^B_N induces through §3.5 and the
  comparison on exterior words over A of §3.6, and over a commutative A-algebra 𝕜 let Σ_N be its
  base change. It sends merges and splits to M_(k,l) and M′_(k,l). Over A, Σ_N is fully faithful.

*Route for the dimension.* By §3.7's Hom dimensions with 𝕜 = ℚ(q) and n = N, and the comparison on
exterior words of §3.6, dim Hom_(q-GL_N)(Λ^μ V, Λ^λ V) = Σ_(κ₁ ≤ N) |Std(μ, κ)|·|Std(λ, κ)|, which
is R(μ, λ). With §3.7's fullness over ℚ(q) and §3.8's rank, the induced functor is bijective on
Hom spaces.

*Route for the integral realization.* Brundan's: I_N ⊆ ker Σ^B_N because Λ^c V = 0 for c > N, so
Σ^B_N factors through Schur^std(A)/I_N. The induced functor is full over A by §3.7. Its Hom
modules are free (§3.8), and it is injective after base change to ℚ(q) by the dimension count, so it
is faithful. Transport along §3.5 and the comparison on exterior words over A of §3.6.

*Source:* Brundan Theorem 8.3 and Corollary 8.4.

*Needs:* §§3.5–3.8.

**Checks.**

- N ≥ 2, λ = μ = (1, 1): the shapes (2) and (1, 1) each contribute 1·1, so
  End_(U_A)(V ⊗ V) is free of rank 2, on Σ_N(id) and Σ_N(m_(1,1) ≫ s_(1,1)). With |Row| in place
  of |Std| the count would be 1 + 2² = 5.
- N = 1: Schur_q(A)/I_1 has the objects 1↑^(⊗d) up to zero objects, with End(1↑^(⊗d)) = A, and
  Λ^(1,…,1) V = V^(⊗d) is free of rank one.

### Dependencies

Layer 1 (relations of §1.1); SpidersAndWebs §§0.3, 1.2 and 1.3; QuantumEnvelopingAlgebras §§1.2,
3.1 and 4.1; QuantumGroupsAtRootsOfUnity §§1.1, 1.3–1.5, 3.2, 4.2 and 4.3;
RepresentationTheory/SchurWeyl §7.2; Mathlib `FreeAlgebra`, `RingQuot`, `Bialgebra`; Tau Ceti
`TauCeti.FGComoduleCat`, `TauCeti.ConvolutionDual`, `TauCeti.TypeAHeckeAlgebra`,
`TauCeti.schurPoly_mul_alternant`, `TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm`.

## Layer 4: the sl(N) comparison and the integral presentation theorem

Throughout, 𝕜 is a commutative A-algebra. §§4.1 and 4.2 assume N ≥ 2. §4.3 holds for
every N ≥ 1 except its rank and generator-bound targets, and §4.4 treats N = 1 separately.

### 4.1 Restriction to sl(N)

Construct the Hopf algebra map ι : U_A(sl_N) → U_A(gl_N) induced by the inclusion of the coroot
lattice of the SL_N datum into ℤ^N: Eᵢ^(r) ↦ Eᵢ^(r), Fᵢ^(r) ↦ Fᵢ^(r), and K_y and the toral
binomials of y to themselves. Define it with QuantumEnvelopingAlgebras' universal property `lift`
over ℚ(q) and check that it preserves the integral forms (QuantumEnvelopingAlgebras §3.1). This is
the map of root data along which SpidersAndWebs §1.2 regards Λ^k_𝕜 as a U_𝕜(SL_N)-module.

Restriction along ι is a pivotal monoidal functor
Res : FundRep_𝕜(GL_N) → `FGPHopfModuleCat` 𝕜 U_𝕜(SL_N). Prove the following.

- **Trivial determinant.** Res Λ^N_𝕜 ≅ 𝟙, by x_1 ⋯ x_N ↦ 1. Λ^N has the single weight
  (1, …, 1), and every coroot y satisfies y_1 + ⋯ + y_N = 0. So K_y acts by 1, and every toral
  binomial [K_y; c choose t] acts by [c choose t], as on the counit module. Eᵢ^(r) and Fᵢ^(r)
  with r ≥ 1 act by zero, since they change the weight.
- **Image.** Res takes values in SpidersAndWebs' FundRep_𝕜(SL_N), after identifying Res Λ^N_𝕜
  with 𝟙. On Λ^k_𝕜 with 1 ≤ k ≤ N−1 it gives SpidersAndWebs' Λ^k_𝕜.
- **Hom comparison.** For words s, t of OWeb_N of equal weight, Res is a bijection
  Hom_(U_𝕜(gl_N))(Γ_N s, Γ_N t) → Hom_(U_𝕜(sl_N))(Res Γ_N s, Res Γ_N t).

*Proof route for the Hom comparison.* Injectivity is clear. The SL_N weight lattice is
ℤ^N/ℤ(1, …, 1). Every U_𝕜(sl_N)-linear map preserves SL_N weights (SpidersAndWebs §1.3, for the
SL_N datum). All GL_N weights of Γ_N s and of Γ_N t have total degree weight(s) = weight(t), and
two GL_N weights of equal total degree with the same SL_N image are equal. So the map preserves
GL_N weights. On each GL_N weight space the K_y and toral binomials of U_𝕜(gl_N) act by scalars,
so they commute with the map. U_𝕜(gl_N) is generated by ι(U_𝕜(sl_N)) and these toral elements,
so the map is U_𝕜(gl_N)-linear.

*Needs:* §2.1; QuantumEnvelopingAlgebras §§1.1–1.2 and 3.1–3.2; SpidersAndWebs §§1.2–1.3.

**Checks.**

- N = 2, s = 1↑ 1↑, t = 2↑: both Hom modules are free of rank one, on Γ_2(m_(1,1)) and its
  restriction.
- N = 2, s = 2↑, t = ∅: Hom_(gl_2)(Λ², 𝟙) = 0 by weight, while Hom_(sl_2)(Res Λ², 𝟙) =
  Hom(𝟙, 𝟙) = 𝕜. The Hom comparison needs equal weights; here it applies to s = t = 2↑.

### 4.2 The functor to the SL_N spider

Let Sp_𝕜(SL_N) be SpidersAndWebs §2.1's spider, with its functor Γ^sl : Sp_𝕜(SL_N) →
FundRep_𝕜(SL_N) of SpidersAndWebs §3.1, an equivalence by SpidersAndWebs §3.3.

**Definition.** Define the 𝕜-linear pivotal functor τ_N : OWeb_N(𝕜) → Sp_𝕜(SL_N) by the
presentation on rank-N words (§1.1):

- k↑ ↦ k↑ and k↓ ↦ k↓ for 1 ≤ k ≤ N−1, and N↑, N↓ ↦ ∅
- each generator g goes to the unique morphism τ_N(g) with Γ^sl(τ_N(g)) = Res Γ_N(g), after the
  identification Res Λ^N ≅ 𝟙 of §4.1. It exists and is unique because Γ^sl is fully faithful.

Every relation of §1.1 holds, because Res ∘ Γ_N satisfies it and Γ^sl is faithful. So τ_N is
well defined, and Γ^sl ∘ τ_N ≅ Res ∘ Γ_N as pivotal monoidal functors.

Prove the following.

- **Images of generators.** τ_N sends merges, splits, cups and caps with all labels at most N−1
  to the generators of the same name, and the N-labelled cups and caps to id_∅. For
  1 ≤ k ≤ N−1, let t_k : k↑ → (N−k)↓ be the tag of SpidersAndWebs §2.1 whose image under Γ^sl is
  the adjoint x ↦ p_k(x ⊗ −) of the pairing p_k of SpidersAndWebs §1.2. SpidersAndWebs §3.1
  sends the two sides of a tag to this map and to (−1)^(k(N−k)) times it. t_k is invertible,
  because Γ^sl is fully faithful. Then:
  - τ_N(m_(k,N−k)) = (t_k ⊗ id_((N−k)↑)) ≫ cap_((N−k)↓ (N−k)↑), because Res M_(k,N−k) is p_k
    after the identification Res Λ^N ≅ 𝟙.
  - τ_N(s_(k,N−k)) = (−1)^(k(N−k)) · cup_(k↑ k↓) ≫ (id_(k↑) ⊗ t_(N−k)⁻¹). Indeed
    (id_(Λ^(N−k)) ⊗ Res M′_(k,N−k)) ≫ (p_(N−k) ⊗ id_(Λ^(N−k))) = (−1)^(k(N−k)) id_(Λ^(N−k)): on x_J
    only the term (Jᶜ, J) of the split pairs nontrivially with x_J, with coefficient
    q^(−k(N−k))(−q)^(inv(Jᶜ,J)) times (−q)^(inv(J,Jᶜ)), and inv(Jᶜ, J) + inv(J, Jᶜ) = k(N−k).
  - The other merges and splits with an N-labelled edge are rotations of these (*Conventions*).
- **Surjectivity.** For words s, t of equal weight, τ_N : Hom(s, t) → Hom_(Sp)(τ_N s, τ_N t) is
  surjective.

*Proof route for surjectivity.* By the presentation of SpidersAndWebs §2.1, every morphism of the
spider is a linear combination of webs built from merges, splits, tags, cups and caps. Lift such a
web W as follows.

- Replace each tag by a merge or split with an N-labelled edge whose image under τ_N is ± that
  tag, by the images of generators and the sign (−1)^(k(N−k)) for moving a tag to the other side
  of its strand (SpidersAndWebs §2.1).
  Each new N-labelled edge has a free end inside the diagram.
- **Routing rule.** Isotope W so that its free N-ends lie at distinct heights. Route each free
  end horizontally to the right, to the right edge of the diagram, avoiding vertices and points
  of horizontal tangency. Where the route meets a j-labelled edge, replace a segment of that edge
  by two vertices joined by an (N−j)-labelled edge of the opposite orientation, with the N-edge
  entering at one vertex and leaving at the other (relation 10). This pair is an isomorphism of
  determinant movement (§1.1), and τ_N sends it to ± the identity of the strand.
- **Boundary.** Count the routed N-ends at the right edge with sign, +1 for an end oriented
  outwards and −1 for one oriented inwards. Count the N-labels of s and t with sign, +1 for N↑
  and −1 for N↓. The signed count of ends is the count for t minus the count for s: flux
  conservation at each vertex makes N times the signed count of ends equal to
  weight(τ_N s) − weight(τ_N t), and weight(s) = weight(t). So the ends pair up with each other
  and with the N-labels of s and t. Bring them to those N-labels by determinant movement (§1.1),
  cap off pairs N↑ N↓ by relation 9, and add through N-strands where needed.

Each step multiplies the image under τ_N by an explicit local sign, read off from the images of
generators: (−1)^(k(N−k)) or 1 for each replaced tag, ± for each determinant-movement pair, and 1
for each cap-off by relation 9. So τ_N of the result is ε_W·W, where ε_W ∈ {±1} is the product of
the local signs. Dividing by ε_W gives a lift of W. (Comparing images on a single basis vector
does not determine ε_W, since a web can vanish on the chosen vector.)

*Needs:* §§1.1, 2.1, 4.1; SpidersAndWebs §§2.1, 3.1 and 3.3.

**Checks.**

- τ_N sends the N-labelled circle to the empty web, and ⟨N-circle⟩ = 1. These agree.
- N = 2: τ_2 sends the merge 1↑ 1↑ → 2↑ to a unit multiple of a tag on a 1-labelled strand
  (CKM p. 6).
- N = 2, s = t = 2↑: Hom_(OWeb_2)(2↑, 2↑) = 𝕜 (§4.4) maps onto Hom_(Sp)(∅, ∅) = 𝕜.

### 4.3 The localization theorem

This section holds for every N ≥ 1, except the *Rank* and *Generator bound* targets, which
assume N ≥ 2.

For words s, t of OWeb_N of equal weight and N ≥ 2, let r(s, t) be the rank of the free A-module
Hom_(Sp_A(SL_N))(τ_N s, τ_N t). It is free of finite rank by SpidersAndWebs §3.2, after rotating
both words to upward words with cups, caps and tags. For upward s and t, τ_N s and τ_N t are
upward, and r(s, t) is the number of SpidersAndWebs §3.2's double ladders between them. Write
D = N↑. Since τ_N(D) = ∅, r(s ⊗ D, t ⊗ D) = r(s, t). Let OWeb_N^+(𝕜) be the full subcategory
of OWeb_N(𝕜) on upward words; D is one of its objects. Schur_q^N(𝕜), Σ_N and R(s, t) are those
of §§3.8–3.9.

Prove the following.

- **The inclusion.** There is a functor ι_N : Schur_q^N(𝕜) → OWeb_N^+(𝕜), the identity on
  objects and on merges and splits.
  - Define a functor Schur_q(𝕜) → Mat_(OWeb_N(𝕜)). It sends a word with all labels at most N to
    itself and every other word to the zero object. It sends a merge (k, l) → k + l or a split
    k + l → (k, l) with k, l and k + l all at most N to itself, and the others to zero.
  - It is well defined because relation 3 and the instances of relation 7 imposed in §3.5 hold in
    OWeb_N, with diagrams that have an edge labelled > N equal to zero (§1.1).
  - It kills I_N, and restricting it to Schur_q^N(𝕜) gives ι_N.

  Γ_N ∘ ι_N = Σ_N, since both send merges and splits to M_(k,l) and M′_(k,l) (§§2.1 and 3.9).
- **Determinant cancellation and interchange.** Over A, for all upward words s, t with labels at
  most N:
  - − ⊗ id_D : Hom_(Schur_q^N(A))(s, t) → Hom_(Schur_q^N(A))(s ⊗ D, t ⊗ D) is bijective. Eᵢ and
    Fᵢ act by 0 on Λ^N_A, and K_y by a unit, so − ⊗ Λ^N_A is an autoequivalence of U_A-modules
    with inverse − ⊗ (Λ^N_A)*, bijective on Hom modules. Transfer this along the integral
    realization (§3.9).
  - There is a unique isomorphism σ_s : D ⊗ s → s ⊗ D whose image under Σ_N is the flip
    v ⊗ x ↦ x ⊗ v. The flip is U_A-linear, because Eᵢ and Fᵢ act by 0 on Λ^N_A and Kᵢ by 1;
    existence and uniqueness then come from the integral realization. The σ_s are natural in s,
    σ_(s⊗t) = (id_s ⊗ σ_t) ∘ (σ_s ⊗ id_t), σ_∅ = id_D and σ_D = id_(D⊗D). Write
    σ^(k)_s : D^(⊗k) ⊗ s → s ⊗ D^(⊗k) for the iterate.
  - For 1 ≤ a ≤ N−1, σ_(a) = (−1)^(a(N−a)) F^(N−a)1_(N,a). On x₁ ⋯ x_N ⊗ x_I only the term
    (I, Iᶜ) of the split survives the merge, with coefficient q^(−a(N−a))(−q)^(a(N−a)).
- **Determinant localization.** Define the strict A-linear monoidal category Loc_N(A):
  - **Objects:** pairs (s, k) of an upward word s with labels at most N and k ≥ 0, written
    sD^(−k).
  - **Morphisms:** Hom(sD^(−k), tD^(−l)) = Hom_(Schur_q^N(A))(s ⊗ D^(⊗l), t ⊗ D^(⊗k)).
  - **Composition:** for f : sD^(−k) → tD^(−l) and g : tD^(−l) → wD^(−m), g ∘ f is the unique
    morphism with (g ∘ f) ⊗ id_(D^(⊗l)) = (g ⊗ id_(D^(⊗k))) ∘ (f ⊗ id_(D^(⊗m))), by determinant
    cancellation.
  - **Tensor product:** (s ⊗ u)D^(−(k+a)) on objects. For f : sD^(−k) → tD^(−l) and
    f′ : uD^(−a) → vD^(−b), f ⊗ f′ is
    (id_t ⊗ σ^(k)_v ⊗ id_(D^(⊗a))) ∘ (f ⊗ f′) ∘ (id_s ⊗ (σ^(l)_u)⁻¹ ⊗ id_(D^(⊗b))),
    a morphism s ⊗ u ⊗ D^(⊗(l+b)) → t ⊗ v ⊗ D^(⊗(k+a)).

  Prove that Loc_N(A) is a strict A-linear monoidal category. Each f : sD^(−k) → tD^(−l)
  determines a unique A-linear map M_f : Λ^s → Λ^t with
  Σ_N(f)(x ⊗ d^(⊗l)) = M_f(x) ⊗ d^(⊗k), where d = x₁ ⋯ x_N. Moreover, f ↦ M_f is injective and
  sends composition and tensor product to composition and tensor product of linear maps, which
  reduces every axiom to an identity of linear maps. The inclusion J : Schur_q^N(A) → Loc_N(A),
  J(s) = sD^0, is fully faithful and strict monoidal, and J(D) has tensor inverse ∅D^(−1).
  **Universal property:** an A-linear strong monoidal functor F out of Schur_q^N(A) extends along
  J if and only if F(D) is tensor invertible. The extension is unique up to unique monoidal
  natural isomorphism over F. This is the monoidal localization at the central object (D, σ),
  with σ_D = id_(D⊗D). Prove it directly: send sD^(−k) to F(s) ⊗ F(D)^(−⊗k), and a morphism f to
  F(f) conjugated by the isomorphisms F(D) ⊗ F(D)⁻¹ ≅ 𝟙 and the images of σ.
- **Localization theorem.** For every N ≥ 1, let Ψ_N : Loc_N(A) → OWeb_N(A) be the extension
  of ι_N along J. It exists because ι_N(D) = N↑ has tensor inverse N↓ (§1.1), and it can be
  chosen with Ψ_N ∘ J = ι_N, so that Γ_N ∘ Ψ_N ∘ J = Σ_N. Ψ_N is an equivalence of A-linear
  monoidal categories.
  Consequently, over A:
  - ι_N : Schur_q^N(A) → OWeb_N^+(A) is an isomorphism of A-linear monoidal categories. Every
    morphism between upward words is an A-linear combination of upward webs with the same source
    and target.
  - Γ_N : OWeb_N(A) → FundRep_A(GL_N) is fully faithful.
  - Every Hom module of OWeb_N(A) is free of finite rank (§3.8).
- **Rank.** For N ≥ 2 and upward words s, t of equal weight with all labels at most N,
  R(s, t) = r(s, t). By the integral realization (§3.9), Hom_(U_A)(Γ_N s, Γ_N t) is isomorphic to
  Hom_(Schur_q^N(A))(s, t), which is free of rank R(s, t) (§3.8). It is isomorphic to
  Hom_(Sp_A(SL_N))(τ_N s, τ_N t) by §4.1 and SpidersAndWebs §3.3.
- **Generator bound.** For N ≥ 2 and words s, t of equal weight, Hom_(OWeb_N(A))(s, t) is
  generated as an A-module by r(s, t) elements. By the reduction to upward words (§1.1), whose
  isomorphisms τ_N sends to isomorphisms, assume s and t are upward. Then Hom(s, t) is the image
  of ι_N, which is spanned by the images of the R(s, t) = r(s, t) truncated codeterminants
  (§3.8).

*Proof route for the localization theorem.*

- **Well defined.** ι_N satisfies the relations of Schur_q and kills I_N (the inclusion target),
  and N↑ ⊗ N↓ ≅ ∅ ≅ N↓ ⊗ N↑ (§1.1). Choose Ψ_N(∅D^(−1)) = N↓ so that the unit isomorphism
  ∅ → J(D) ⊗ ∅D^(−1) goes to the cup ∅ → N↑ N↓ and its inverse to the cap.
- **Γ_N ∘ Ψ_N is fully faithful.** Between objects in the image of J, this is the integral
  realization (§3.9), since J is fully faithful and Γ_N ∘ Ψ_N ∘ J = Σ_N. Right tensoring with
  J(D)^(⊗(k+l)) identifies sD^(−k) and tD^(−l) with J(s ⊗ D^(⊗l)) and J(t ⊗ D^(⊗k)).
  Γ_N ∘ Ψ_N takes it to right tensoring with (Λ^N_A)^(⊗(k+l)), up to the tensor
  identifications. Both are bijective on Hom modules, because the tensor factors are invertible.
- **Essentially surjective.** N↑ = Ψ_N(J(D)) and N↓ = Ψ_N(∅D^(−1)). For 1 ≤ k ≤ N−1,
  k↓ ≅ (N−k)↑ ⊗ N↓ by φ_k of relation 10.
- **Full.** For each word P of OWeb_N, fix an object P̂ of Loc_N(A) and an isomorphism
  α_P : P → Ψ_N(P̂):
  - α_(k↑) = id with P̂ = J(k↑), for 1 ≤ k ≤ N, and α_(N↓) = id with P̂ = ∅D^(−1)
  - α_(k↓) = φ_k : k↓ → (N−k)↑ N↓ with P̂ = J((N−k)↑) ⊗ ∅D^(−1), for 1 ≤ k ≤ N−1
  - α_(P⊗Q) = μ_(P̂,Q̂) ∘ (α_P ⊗ α_Q) with (P ⊗ Q)^ = P̂ ⊗ Q̂, where μ is the monoidal structure
    of Ψ_N

  Call g : P → Q *liftable* if α_Q ∘ g ∘ α_P⁻¹ = Ψ_N(f) for some f : P̂ → Q̂. Liftable morphisms
  contain the identities and are closed under composition, A-linear combinations and tensor
  products, since α is defined monoidally. Every object of Loc_N(A) is P̂ for P = s ⊗ N↓^(⊗k).
  So Ψ_N is full once every generator of OWeb_N(A) (§1.1) is liftable. Merges and splits
  between upward words, and the N-labelled cups and caps, are liftable by the choice of the
  unit isomorphisms. The cup ∅ → k↑ k↓ and the cap k↑ k↓ → ∅ are liftable by the snake
  identities: (id_(k↑) ⊗ φ_k) ∘ cup_(k↑k↓) = (s_(k,N−k) ⊗ id_(N↓)) ∘ cup_(N↑N↓), and the cap
  composed with id_(k↑) ⊗ ψ_k is m_(k,N−k) followed by the cap N↑ N↓ → ∅. For the cup
  ∅ → k↓ k↑ and the cap k↓ k↑ → ∅, let c and e be the morphisms of Loc_N(A) whose images under
  Γ_N ∘ Ψ_N are Γ_N of their conjugates by α, which exist by full faithfulness. The snake
  identities pairing c and e with the lifts of the first pair hold after Γ_N ∘ Ψ_N, hence in
  Loc_N(A) by faithfulness. So Ψ_N(c) and Ψ_N(e) are duality data for the conjugate of k↑, as
  are the conjugates of the cup and cap. Duality data are unique, so they agree.
- **Faithful.** Γ_N ∘ Ψ_N is faithful.

The consequences follow. ι_N = Ψ_N ∘ J is fully faithful, and it is the identity on objects.
Γ_N is fully faithful because Γ_N ∘ Ψ_N is and Ψ_N is an equivalence. Freeness comes from the
isomorphism of each Hom module with one of Schur_q^N(A).

This route uses Layers 1–3 and §§4.1–4.2, and nothing from §§4.4 and 5.2.

*Needs:* §§1.1, 2.1, 3.8, 3.9, 4.1, 4.2; SpidersAndWebs §§3.2 and 3.3.

**Checks.**

- N ≥ 2: Hom(1↑1↑, 1↑1↑) has r = 2, generated by id and m_(1,1) ≫ s_(1,1). On Brundan's side
  the shapes (2) and (1, 1) each contribute 1·1, so R = 2.
- N ≥ 2: through 1↓ ≅ (N−1)↑ ⊗ N↓ and padding, End_(OWeb_N(A))(1↑ 1↓) is isomorphic to
  End_(Schur_q^N(A))(1↑ (N−1)↑). For the content (1, N−1), the shapes (N) and (N−1, 1) each
  contribute 1·1 (§3.8), so it is free of rank 2, on the identity and the turnback
  cap_(1↑1↓) ≫ cup_(1↑1↓).
- N = 2: r(1↑^(⊗n), 1↑^(⊗n)) is catalan n, the rank of the Temperley–Lieb algebra on n strands
  (TemperleyLieb §3.1; SpidersAndWebs §3.2's check for n = 2). Here R is the sum of the squares of
  the numbers of standard tableaux of the shapes κ ⊢ n with κ₁ ≤ 2. By the RSK correspondence
  this counts the permutations of n with no increasing subsequence of length 3, which is
  catalan n.
- N = 2, interchange: σ_(1) = −F1_(2,1), and F1_(2,1) followed by E1_(1,2) is
  EF1_(2,1) = id_(2↑ 1↑) by relation 7 at (2, 1), since FE1_(2,1) passes through the label 3.

### 4.4 The integral presentation theorem

For every commutative A-algebra 𝕜, Γ_N : OWeb_N(𝕜) → FundRep_𝕜(GL_N) is fully faithful. It is
essentially surjective by definition of FundRep_𝕜(GL_N), so it is an equivalence of 𝕜-linear
pivotal categories.

*Proof route.* Over A, this is the localization theorem of §4.3. The steps below cover every
commutative A-algebra 𝕜, where the Hom modules of FundRep_𝕜(GL_N) are not known in advance to
be base changes of those over A.

- **Words of different weight.** Both Hom modules are zero: by §1.1 for webs, and by weight
  preservation (SpidersAndWebs §1.3) for modules, since all weights of Γ_N s have total degree
  weight(s).
- **Fullness, for words of equal weight.** Res (§4.1) and Γ^sl (SpidersAndWebs §3.3) are
  bijective on the relevant Hom modules, and Γ^sl ∘ τ_N ≅ Res ∘ Γ_N (§4.2). So Γ_N is surjective
  on Hom(s, t) because τ_N is (§4.2).
- **Faithfulness, for words of equal weight.** The target Hom_(U_𝕜)(Γ_N s, Γ_N t) is isomorphic
  to Hom_(Sp_𝕜(SL_N))(τ_N s, τ_N t), which is free of rank r(s, t) (SpidersAndWebs §3.2). By §4.3
  and base change (§1.2), Hom_(OWeb_N(𝕜))(s, t) is generated by r(s, t) elements. Choose a
  surjection 𝕜^r → Hom_(OWeb_N(𝕜))(s, t). Its composite with Γ_N is a surjective endomorphism
  of 𝕜^r, hence injective (Mathlib `OrzechProperty.injective_of_surjective_endomorphism`, with
  `CommRing.orzechProperty`). So Γ_N is injective on Hom(s, t).
- **N = 1.** Every word is isomorphic to 1↑^(⊗d) or 1↓^(⊗d), by relation 9. Both sides have
  Hom(1↑^(⊗d), 1↑^(⊗e)) = 𝕜 if d = e and 0 otherwise. Prove this directly.

Corollaries:

- **sl(N) comparison.** For words s, t of equal weight, τ_N : Hom(s, t) → Hom_(Sp)(τ_N s, τ_N t)
  is bijective.
- **Freeness and base change.** For N ≥ 2 and words s, t of equal weight,
  Hom_(OWeb_N(𝕜))(s, t) is free over 𝕜 on the lifts of SpidersAndWebs' double ladders,
  transported along the isomorphisms of the reduction to upward words (§1.1). For words of
  different weight it is 0, even when τ_N s = τ_N t, as for D and ∅. OWeb_N(A) → OWeb_N(ℚ(q))
  is faithful, and
  Hom_(U_𝕜)(Γ_N s ⊗ 𝕜, Γ_N t ⊗ 𝕜) = 𝕜 ⊗_A Hom_(U_A)(Γ_N s, Γ_N t).
- **Integral evaluation.** Every closed web in OWeb_N(A) is an A-multiple of the empty web.
- **Generic case.** Over every field 𝕜 under A with q not a root of unity, Γ_N is an equivalence
  onto the full subcategory of finite-dimensional type-1 modules on tensor products of the Λ^k_𝕜
  and their duals.
- **Temperley–Lieb.** The map of §1.3 is an isomorphism `TauCeti.TemperleyLieb` A [2] n ≅
  End_(OWeb_2)(1↑^n). τ_2 is bijective on this Hom module and sends the map, up to eᵢ ↦ −eᵢ and
  the signs of §4.2, to the functor TL(A, −[2]) ⥤ Sp_A(SL₂) of SpidersAndWebs §2.4, compared
  with the presented algebra by TemperleyLieb §§4.1–4.2, which is
  bijective on Hom modules by SpidersAndWebs §3.2. eᵢ ↦ −eᵢ identifies TL_n([2]) with TL_n(−[2]).

*Source:* Elias Theorem 2.58, for sl_n and every A-algebra; CKM Theorem 3.3.1, over ℂ(q);
TVW Theorem 3.20, for upward words over ℂ(q).

*Needs:* §§1.1–1.3, 2.1, 4.1–4.3; SpidersAndWebs §§1.3, 2.4, 3.2 and 3.3; TemperleyLieb §§4.1–4.2.

**Checks.**

- 𝕜 = ℚ, q ↦ 1: OWeb_N(ℚ) ≅ the full subcategory of GL_N(ℚ)-representations on tensor products
  of exterior powers and their duals.
- 𝕜 = 𝔽_p, q ↦ 1, N = p: Λ^p V is a one-dimensional tilting module, while V^(⊗p) is not
  semisimple. The equivalence still holds.
- 𝕜 = ℚ[ε]/(ε²) with q ↦ 1 + ε, which is not a domain: Hom_(U_𝕜)(V ⊗ V, V ⊗ V) is free over 𝕜
  on Γ_N(id) and Γ_N(m_(1,1) ≫ s_(1,1)), for N ≥ 2.
- N = 1, over A: Hom(1↑, 1↑) = A and Hom(∅, 1↑) = 0, on both sides.
- m = 1 contrast with SpidersAndWebs §5.3: Hom_(OWeb_N)(N↑, ∅) = 0 by weight, while
  Hom_(Sp)(τ_N N↑, τ_N ∅) = Hom_(Sp)(∅, ∅) = 𝕜. The Hom comparison of §4.1 needs equal weights.

### 4.5 Completions

Let 𝕜 be a field under A, with q ∈ 𝕜ˣ arbitrary (roots of unity included). Tilting modules are
those of QuantumGroupsAtRootsOfUnity Layer 8 at the root datum GL_N.

- **Tilting.** Kar(Mat_(OWeb_N(𝕜))) is equivalent, as a pivotal category, to the category of
  tilting modules Tilt_q(GL_N). The indecomposables are the T_𝕜(λ), for λ ∈ ℤ^N dominant.
- **Generic q.** If q is not a root of unity, or q = ±1 in characteristic 0,
  Kar(Mat_(OWeb_N(𝕜))) ≌ Rep_q(GL_N) (QuantumGroupsAtRootsOfUnity §8.4).

*Proof route.* §4.4 gives full faithfulness on OWeb_N(𝕜). SpidersAndWebs §1.3 makes
FundRep_𝕜(GL_N) a full pivotal subcategory of Tilt_q(GL_N), and Mat_ and Karoubi preserve this
(TemperleyLieb §§7.1 and 8.1; QuantumGroupsAtRootsOfUnity §8.2 for summands). For essential
surjectivity, write a dominant λ ∈ ℤ^N as ν + d·(1, …, 1) with ν a partition with at most N
rows and d ∈ ℤ. Tensor the Λ^c_𝕜 over the column lengths c of ν with d copies of Λ^N_𝕜, or with
−d copies of its dual if d < 0. This module has top weight λ with multiplicity one, so it has
T_𝕜(λ) as a summand (QuantumGroupsAtRootsOfUnity §8.1).

*Needs:* §4.4; SpidersAndWebs §1.3; TemperleyLieb §§7.1 and 8.1; QuantumGroupsAtRootsOfUnity
§§8.1, 8.2 and 8.4.

**Checks.**

- N = 2, 𝕜 = ℚ(i) with q ↦ i (so [2] = 0): V ⊗ V is tilting and indecomposable. It is not a
  direct sum of Δ(2e₁) and Δ(e₁ + e₂), because the digon idempotent needs [2]⁻¹.
- N = 2, generic q: the idempotent [2]⁻¹ (m_(1,1) ≫ s_(1,1)) on 1↑1↑ projects onto a copy of Λ².
  Its complement projects onto the three-dimensional V(2e₁).
- The object N↑ is invertible, with inverse N↓ (relation 9 and the N-labelled circle).

### Dependencies

Layers 1–3; QuantumEnvelopingAlgebras §§1.1–1.2 and 3.1–3.2; SpidersAndWebs §§1.2–1.3, 2.1,
2.4 and 3.1–3.3; TemperleyLieb §§4.1–4.2, 7.1 and 8.1; QuantumGroupsAtRootsOfUnity §§8.1, 8.2
and 8.4.

## Layer 5: skew Howe duality and the q-Schur category

### 5.1 The skew Howe functor

Let N ≥ 2. Let U̇^N(gl_m) be SpidersAndWebs §5.1's quotient of U̇(gl_m) over ℚ(q) by the idempotents
1_λ with λ ∉ [0, N]^m, and let U̇^N_b(gl_m) be its full subcategory on the N-bounded weights
λ ∈ [0, N]^m. Every other object of U̇^N(gl_m) is a zero object. Let Ψ^N_m : U̇^N_b(gl_m) ⥤
Sp^+_(ℚ(q))(SL_N) be SpidersAndWebs §5.4's ladder functor on N-bounded weights. The spider has no
zero object, so Ψ^N_m is only used on this domain.

**Definition.** Define Φ^N_m : U̇^N_b(gl_m) → OWeb_N(ℚ(q)) on objects by sending λ to the upward
word of λ, with 0-labels erased and N-labels kept as N↑. On morphisms, set
Φ^N_m(u) = τ_N⁻¹(Ψ^N_m(u)) for u ∈ 1_μ U̇^N(gl_m) 1_λ with λ₁ + ⋯ + λ_m = μ₁ + ⋯ + μ_m, where τ_N⁻¹
is the inverse of the bijection of §4.4, and Φ^N_m(u) = 0 otherwise. Between weights of different
totals 1_μ U̇(gl_m) 1_λ = 0, so this is a ℚ(q)-linear functor.

Prove the following.

- **Full faithfulness.** Φ^N_m is fully faithful: for equal totals by SpidersAndWebs §5.4 and
  §4.4, and for different totals both sides are zero (§1.1). This is CKM Theorem 4.4.1 for gl_N.
- **Rungs.** Φ^N_m(Eᵢ^(r)1_λ) = E^(r)1_λ and Φ^N_m(Fᵢ^(r)1_λ) = F^(r)1_λ, the rungs of
  §1.3, including rungs incident to an N-labelled upright. Γ^sl ∘ Ψ^N_m is SpidersAndWebs §5.3's
  action (SpidersAndWebs §5.4), Γ^sl is faithful and Γ^sl ∘ τ_N ≅ Res ∘ Γ_N (§4.2). So the
  target says that Res ∘ Γ_N of each rung is that action. Prove it by computing the action on the
  bases x_S through SpidersAndWebs §5.2's identification of the weight spaces with tensor
  products of the Λ^k. CKM Proposition 5.2.1 describes the images.
- **Triangle.** Res ∘ Γ_N ∘ Φ^N_m is the action of U̇^N(gl_m) of SpidersAndWebs §5.3 (CKM
  Proposition 5.2.2), by §4.2 and SpidersAndWebs §5.4.
- **Integral form.** U̇_A(gl_m) is generated as an A-algebra by the Eᵢ^(r)1_λ and Fᵢ^(r)1_λ
  (QuantumEnvelopingAlgebras §5.3). Their images are rungs in OWeb_N(A), and OWeb_N(A) ⊆
  OWeb_N(ℚ(q)) by §4.4. So Φ^N_m restricts to an A-linear functor from the full subcategory of
  U̇_A(gl_m) on N-bounded weights to OWeb_N(A). Base change gives the same over every A-algebra
  𝕜.

*Needs:* §§1.3, 4.2, 4.4; SpidersAndWebs §§5.1–5.4; QuantumEnvelopingAlgebras §5.3.

**Checks.**

- m = 1: 1_(0) U̇^N(gl_1) 1_(N) = 0 and Hom_(OWeb_N)(N↑, ∅) = 0. So Φ^N_1 is full here, while
  SpidersAndWebs §5.3's functor to SL_N representations is not.
- N ≥ 3: Φ^N_2(E^(2)1_(0,2)) = id_(2↑), after erasure of the 0-labelled upright, and
  Φ^N_2(E1_(1,1)) = m_(1,1).
- N = 2, rung at a determinant strand: Res Γ_2(F1_(2,1)) acts as −id_V after identifying
  Res Λ² with 𝟙, because the split and merge contribute q⁻¹(−q) = −1. The *Rungs* target asserts
  that SpidersAndWebs §5.3's action of F1_(2,1) on the weight space Λ² ⊗ Λ¹, identified with V in
  the same way, is also −id_V. In general F^(N−k)1_(N,k) contributes (−1)^h with h = k(N−k), as
  for the interchange σ_(k) of §4.3.
- N ≥ 2: [E, F]1_(2,0) ↦ [2]·id_(2↑). Φ(EF1_(2,0)) = s_(1,1) ≫ m_(1,1), and s_(1,1) ≫ m_(1,1) =
  [2]·id_(2↑) by relation 4. Φ(FE1_(2,0)) = 0, since E1_(2,0) would take a strand from the
  0-labelled upright.

### 5.2 Upward webs and the q-Schur category

Let Schur_q^N(𝕜) be the bounded q-Schur category of §3.9, and let OWeb_N^+(𝕜) and
ι_N : Schur_q^N(𝕜) → OWeb_N^+(𝕜) be those of §4.3. None of these needs N ≥ 2. For N ≥ 2, let
Web_𝕜(GL_N) be SpidersAndWebs §6.1's upward gl_N web category. The objects of OWeb_N^+(𝕜) are
graded by weight, and N↑ is kept.

Prove the following.

- **Presentation theorem.** For every commutative A-algebra 𝕜 and every N ≥ 1, ι_N is an
  isomorphism of 𝕜-linear monoidal categories. For N ≥ 2, ι_N factors as
  Schur_q^N(𝕜) → Web_𝕜(GL_N) → OWeb_N^+(𝕜), and both factors are isomorphisms. In particular
  every morphism of OWeb_N between upward words is a linear combination of upward webs with the
  same source and target.

*Proof route.* Over A, ι_N is an isomorphism by the localization theorem of §4.3, for every
N ≥ 1. Over an A-algebra 𝕜, the Hom modules of Schur_q^N(𝕜) (§3.8) and of OWeb_N^+(𝕜) (§1.2)
are the base changes of those over A. ι_N over 𝕜 is the base change of ι_N over A, so it is an
isomorphism.

For the factorization with N ≥ 2:
- The first functor is defined as ι_N is, through Mat_(Web_𝕜(GL_N)). It is well defined because
  Brundan's relations are instances of SpidersAndWebs §2.1's associativity and square switch,
  which §6.1 imposes in Web_𝕜(GL_N) with labels > N set to zero.
- It is surjective on Hom modules, because merges and splits generate Web_𝕜(GL_N).
- The second functor is the identity on merges and splits. It is well defined because the
  relations of SpidersAndWebs §6.1 are relations 3, 4 and 7 of §1.1 on upward words.
- The composite is ι_N, an isomorphism, so the first functor is faithful. Both functors are the
  identity on objects, so both are isomorphisms.

**Polynomial tilting.** For every field 𝕜 under A, Kar(Mat_(OWeb_N^+(𝕜))) is equivalent to the
full subcategory of polynomial tilting modules, those whose weights lie in ℕ^N. Restrict §4.5 to
upward words. For a partition λ with at most N rows, the tensor product of the Λ^c_𝕜 over the
column lengths c of λ has top weight λ with multiplicity one, so it has T_𝕜(λ) as a summand
(QuantumGroupsAtRootsOfUnity §8.1). Brundan Theorem 4 proves the same statement for his
category.

Over ℚ(q), the presentation theorem gives the green, upward part of SpidersAndWebs §6.2's
presentation theorem. §6.2(10) compares OWeb_N(ℚ(q)) with that section's pivotal extension.

⚠ Brundan's explicit formulas use his coproduct. Transport each along the change of conventions
of §3.6 before using it.

*Source:* Brundan Theorems 2 and 4.

*Needs:* §§1.1–1.3, 2.1, 3.8, 3.9, 4.3 and 4.5; SpidersAndWebs §§0.3 and 6.1; TemperleyLieb §7.1;
QuantumGroupsAtRootsOfUnity §8.1.

**Checks.**

- N = 1: OWeb_1^+(A) has objects 1↑^(⊗d), with End = A and no other morphisms.
- Hom_(OWeb_N^+(A))(1↑ 1↑, 2↑) is free of rank one on m_(1,1), for N ≥ 2.
- In Schur_q(A), the endomorphism s_(1,1) ≫ m_(1,1) of 2↑ is [2]·id_(2↑) (relation 4). The
  merge m_(1,1) is nonzero in Schur_q(A) and lies in I_1.

### Dependencies

Layers 1–4; SpidersAndWebs §§0.3, 5.1–5.4 and 6.1; QuantumEnvelopingAlgebras §5.3;
TemperleyLieb §7.1; QuantumGroupsAtRootsOfUnity §8.1.

## Layer 6: crossings and link invariants

### 6.1 Crossings

**Upward crossings.** For 1 ≤ k, l ≤ N, define β_(k,l) : k↑ l↑ → l↑ k↑ in OWeb_N(A) by TVW
Definition 2.17, equation (2-11), green case:

  β_(k,l) = (−1)^(k+kl) q^k Σ_(j₁ − j₂ = k − l, j₁, j₂ ≥ 0) (−q)^(−j₁) E^(j₂)F^(j₁)1_(k,l).

Here F^(j₁) moves j₁ from the left upright to the right one, and then E^(j₂) moves j₂ back. The
rungs are those of §1.1.

**Inverse crossings.** Define β⁻_(l,k) : l↑ k↑ → k↑ l↑ by the same formula with (k, l) replaced by
(l, k) and q by q⁻¹ (TVW Lemma 2.20):

  β⁻_(l,k) = (−1)^(l+lk) q^(−l) Σ_(j₁ − j₂ = l − k) (−q)^(j₁) E^(j₂)F^(j₁)1_(l,k).

**Crossings with downward strands.** Define them as explicit composites with cups and caps, and
as duals. Duality reverses tensor order and arrow direction.

- β_(k↑,l↓) : k↑ l↓ → l↓ k↑ is
  (cup_(l↓ l↑) ⊗ id_(k↑ l↓)) ≫ (id_(l↓) ⊗ β⁻_(l,k) ⊗ id_(l↓)) ≫ (id_(l↓ k↑) ⊗ cap_(l↑ l↓)).
- β_(k↓,l↑) : k↓ l↑ → l↑ k↓ is
  (id_(k↓ l↑) ⊗ cup_(k↑ k↓)) ≫ (id_(k↓) ⊗ β⁻_(l,k) ⊗ id_(k↓)) ≫ (cap_(k↓ k↑) ⊗ id_(l↑ k↓)).
- β_(k↓,l↓) = (β_(k,l))^∨ : k↓ l↓ → l↓ k↓, with candidate inverse
  (β⁻_(l,k))^∨ : l↓ k↓ → k↓ l↓. Here f^∨ is the dual morphism of the rigid structure (§1.1).

**Words.** Extend β to arbitrary words by the hexagon formulas (TVW (2-13)).

*Source:* TVW Definition 2.17, Example 2.18 and Lemma 2.20; CKM Lemma 6.1.1 and Corollary 6.2.3
(the sl form, which carries the factor q^(−kl/N)).

*Needs:* §§1.1–1.3.

**Checks.**

- k = l = 1: β_(1,1) = q·id − m_(1,1) ≫ s_(1,1) and β⁻_(1,1) = q⁻¹·id − m_(1,1) ≫ s_(1,1).
  Their composite is id, by the digon relation.
- Hecke relation: (β_(1,1) − q)(β_(1,1) + q⁻¹) = 0.
- s_(1,1) ≫ β_(1,1) = q·s_(1,1) − s_(1,1) ≫ m_(1,1) ≫ s_(1,1) = (q − [2])·s_(1,1) = −q⁻¹·s_(1,1), by the
  digon relation. So s_(1,1) ≫ β_(1,1)² = q⁻²·s_(1,1), over A.
- Downward types at k = 1, l = 2: β_(1,2) : 1↑ 2↑ → 2↑ 1↑, so (β_(1,2))^∨ : (2↑ 1↑)^∨ = 1↓ 2↓ →
  (1↑ 2↑)^∨ = 2↓ 1↓, which is the type of β_(1↓,2↓); and β⁻_(2,1) : 2↑ 1↑ → 1↑ 2↑ dualizes to
  2↓ 1↓ → 1↓ 2↓. Dualizing the two upward identities β_(1,2) ≫ β⁻_(2,1) = id and
  β⁻_(2,1) ≫ β_(1,2) = id gives both downward composites.

### 6.2 The braided and ribbon structure

Prove the following, in OWeb_N(A).

1. **Upward Reidemeister moves.** β_(k,l) ≫ β⁻_(l,k) = id and β⁻_(l,k) ≫ β_(k,l) = id. The
   braid relations hold on upward words (TVW Lemma 2.20).
2. **Pitchfork naturality.** β is natural with respect to merges and splits (TVW Lemma 2.19).
3. **Sideways invertibility (oriented Reidemeister II).** The crossings β_(k↑,l↓), β_(k↓,l↑) and
   β_(k↓,l↓) are invertible. For β_(k↓,l↓) the inverse is (β⁻_(l,k))^∨, by dualizing item 1.
4. **Naturality for cups and caps.** β is natural with respect to cups and caps. Together with 2,
   OWeb_N(A) is a braided monoidal category.
5. **Twist.** Define θ on k↑ as q^(c(k))·id, where c(k) = k(N+1−k). Set θ_(k↓) = θ_(k↑)^∨.
   Define θ on words by the balancing axiom, θ_(X⊗Y) = (θ_X ⊗ θ_Y) ≫ β_(X,Y) ≫ β_(Y,X). Prove
   θ is natural. For merges, this is m_(k,l) ∘ β_(l,k) ∘ β_(k,l) = q^(−2kl) m_(k,l), since
   c(k+l) − c(k) − c(l) = −2kl.

   This makes OWeb_N(A) a `TauCeti.BalancedCategory`. It satisfies
   `TauCeti.RibbonCategory.twist_rightDual`, so it is a `TauCeti.RibbonCategory`.
6. **Partial trace.** For every word X, the right pivotal partial trace of β_(X,X) is θ_X, and
   that of β⁻_(X,X) is θ_X⁻¹.
7. **Base change.** The braiding is compatible with base change, and Γ_N carries it to a
   braiding on FundRep_𝕜(GL_N).
8. **Comparison with the quantum-group braiding.** Let 𝕜 be a field under A. Give X = ℤ^N the
   trace form and take s = q, as QuantumGroupsAtRootsOfUnity's *Conventions* allow for GL_N
   (there L = 1). FundRep_𝕜(GL_N) is a full pivotal subcategory of Rep_q(GL_N) (SpidersAndWebs
   §1.3), and Γ_N is a braided functor for the braiding c of QuantumGroupsAtRootsOfUnity §2.2:
   Γ_N(β_(k,l)) = c_(Λ^k, Λ^l). It carries θ to the twist of QuantumGroupsAtRootsOfUnity §2.3,
   which acts on Δ(λ) by q^((λ, λ+2ρ)).
9. **Comparison with the sl(N) braiding.** Let B = A[s]/(s^N − q) = ℤ[s, s⁻¹]. For
   1 ≤ k, l ≤ N−1, let β^sl_(k,l) : k↑ l↑ → l↑ k↑ be SpidersAndWebs §5.5's crossing of strands
   labelled k and l. That section writes it as the ladder (l, k) → (k, l) of Cautis–Kamnitzer–
   Morrison, mirrored for our coproduct; mirrored, it is
   (−1)^(k+kl) s^(Nk−kl) Σ_(j₁ − j₂ = k − l, j₁, j₂ ≥ 0) (−q)^(−j₁) E^(j₂)F^(j₁)1_(k,l),
   with q^(k−kl/N) = s^(Nk−kl) and the rungs of SpidersAndWebs §2.3. Over every B-algebra,
   τ_N(β_(k,l)) = s^(kl) β^sl_(k,l): compare the formula of §6.1 term by term, using the images
   of generators of §4.2 for the terms through a label N, and q^k = s^(kl)·s^(Nk−kl). Projection
   to SL_N subtracts kl/N from the weight pairing, which is the factor q^(−kl/N) in the prefactor
   of CKM Corollary 6.2.3.
10. **Comparison with super webs.** Over ℚ(q), OWeb_N is equivalent, as a braided pivotal
    category and compatibly with Γ_N, to the full subcategory on green edges of the pivotal
    extension (TVW Remark 3.21) of SpidersAndWebs §6.2's web category N-Web_gr.

*Proof route.*

- **Items 1–2.** For 1-labelled strands, item 1 is the computation in §6.1. In general, items 1
  and 2 follow TVW Lemmas 2.19–2.20: Murakami–Ohtsuki–Yamada §5 for the green pitchfork, and
  Lusztig §5.2.3 for invertibility. With the Lemma 6.1.1 simplification of CKM, β⁻ is the
  inverse of Lusztig's T″ in the c = 0 form.
- **Item 8 on 1↑ 1↑.** Compare matrices on the tensor basis x_i ⊗ x_j of V ⊗ V. For i < j,
  both Γ_N(β_(1,1)) = Γ_N(q·id − m_(1,1) ≫ s_(1,1)) and c_(V,V) send
  - x_i ⊗ x_i ↦ q·x_i ⊗ x_i
  - x_i ⊗ x_j ↦ x_j ⊗ x_i + (q − q⁻¹)·x_i ⊗ x_j
  - x_j ⊗ x_i ↦ x_i ⊗ x_j.

  Prove this over ℚ(q). Both matrices have entries in A: for c by QuantumGroupsAtRootsOfUnity
  §2.1, and for Γ_N(β_(1,1)) because M_(1,1) and M′_(1,1) are integral (SpidersAndWebs §1.2). So
  the equality specializes to every field under A.

  ⚠ Comparing eigenvalues does not suffice. At q = i the eigenvalues q and −q⁻¹ coincide, and
  for N = 2 the module V ⊗ V is indecomposable (§4.5).
- **Item 8 on upward words, before items 3–4.** Γ_N(β_(k,l)) and c_(Λ^k, Λ^l) are both natural
  for merges and splits (item 2 and the naturality of c), both satisfy the hexagon relations, and
  they agree on 1↑ 1↑. The merges V^(⊗k) → Λ^k are surjective, so the two agree on all upward
  words.
- **Items 3–4.** Write the candidate inverses of the sideways crossings as diagrams over A, by
  bending the opposite upward crossing:
  - for β_(k↑,l↓), the map l↓ k↑ → k↑ l↓ given by
    (id_(l↓ k↑) ⊗ cup_(l↑ l↓)) ≫ (id_(l↓) ⊗ β_(k,l) ⊗ id_(l↓)) ≫ (cap_(l↓ l↑) ⊗ id_(k↑ l↓))
  - for β_(k↓,l↑), the map l↑ k↓ → k↓ l↑ given by
    (cup_(k↓ k↑) ⊗ id_(l↑ k↓)) ≫ (id_(k↓) ⊗ β_(k,l) ⊗ id_(k↓)) ≫ (id_(k↓ l↑) ⊗ cap_(k↑ k↓))
  - for β_(k↓,l↓), the dual (β⁻_(l,k))^∨ of §6.1.

  Check both composites with each crossing, and naturality for cups and caps, after applying
  Γ_N over ℚ(q). The crossings and candidate inverses are mates or duals of upward crossings, and
  in the pivotal braided category Rep_q(GL_N) the mates and duals of c and c⁻¹ are again c and
  c⁻¹. So, by item 8 on upward words, the identities hold after applying Γ_N. Γ_N is faithful
  over ℚ(q) (§4.4), so they hold in OWeb_N(ℚ(q)). The diagrams have coefficients in A, and
  OWeb_N(A) → OWeb_N(ℚ(q)) is faithful (§4.4), so they hold in OWeb_N(A).
- **Item 8 in full.** With items 1–4, Γ_N is a braided functor, over every field under A.
- **Item 8 on twists.** On k↑ both twists are q^(c(k))·id, since Λ^k = Δ(ω_k). On k↓ both are
  the duals of these, because θ_(k↓) = θ_(k↑)^∨ and the twist of QuantumGroupsAtRootsOfUnity §2.3
  is a ribbon twist. On words both satisfy the balancing axiom, and Γ_N is braided.
- **Items 5–6.** Compute in OWeb_N(ℚ(q)). There Λ^k is simple, so the partial trace of β_(k,k)
  is a scalar. Its value q^(c(k)) is the eigenvalue q^((λ, λ+2ρ)) at λ = ω_k. The partial trace of
  β⁻_(k,k) is the scalar q^(−c(k)) in the same way. Extend from generators to duals and words by
  ribbon duality and balancing.
- **Item 9.** Both sides are determined by their images under the faithful functor Γ^sl
  (SpidersAndWebs §3.3). Compare Res Γ_N(β_(k,l)) = Res c_(Λ^k, Λ^l) with the braiding that
  SpidersAndWebs §5.5 compares its crossing with, for QuantumGroupsAtRootsOfUnity's L = N at
  SL_N. The two bicharacters differ by q^(−kl/N) on Λ^k ⊗ Λ^l. Prove the comparison over
  B. Its Hom modules are free (SpidersAndWebs §3.2) and embed into those over the field ℚ(s),
  where item 8 applies. Base change gives every B-algebra.
- **Item 10.** Both categories are equivalent to the same full subcategory of Rep_q(GL_N) over
  ℚ(q), as braided pivotal categories: OWeb_N(ℚ(q)) by §4.4 and item 8, and the green part of
  SpidersAndWebs §6.2's pivotal extension by that section's presentation theorem.

*Source:* TVW Lemmas 2.19–2.20, Proposition 2.22 and Corollary 2.23; CKM Theorem 6.1.4 and
Corollary 6.2.3; Lusztig §5.2.

*Needs:* §§1.1–1.2, 4.2, 4.4–4.5, 6.1; SpidersAndWebs §§1.2, 1.3, 2.3, 3.2, 3.3, 5.5 and 6.2;
QuantumGroupsAtRootsOfUnity §§2.1–2.3; Tau Ceti `TauCeti.PivotalCategory`,
`TauCeti.BalancedCategory`, `TauCeti.RibbonCategory`.

**Checks.**

- The positive kink on a 1↑ strand is q[N] − [N−1] = q^N, times the strand. Compute it as the
  right partial trace of β_(1,1) = q·id − m ≫ s: the partial trace of m ≫ s is [N−1].
- The negative kink on a 1↑ strand is q⁻¹[N] − [N−1] = q^(−N), times the strand, from
  β⁻_(1,1) = q⁻¹·id − m ≫ s. Negative stabilization in §6.4 uses it.
- θ_(1↑) = θ_(N↑) = q^N, and θ_(2↑) = q^(2N−2). This agrees with θ_(1↑)²·(β_(1,1)² on Λ²) =
  q^(2N)·q⁻².
- Item 8 on V ⊗ V over ℚ(q): β_(1,1) = q·id − m ≫ s acts by q on the symmetric part and by
  q − [2] = −q⁻¹ on Λ². The braiding c acts by q^((e₁, e₁)) = q on the highest-weight vector
  x₁ ⊗ x₁ and by −q⁻¹ on Λ².
- Item 8 at q = i, N = 2: in the ordered basis x₁ ⊗ x₂, x₂ ⊗ x₁, both operators have the block
  [[2i, 1], [1, 0]], which is not diagonalizable.
- Item 8 on twists: c(k) = k(N+1−k) = (ω_k, ω_k + 2ρ) for the trace form. For GL₂ the twist on
  the determinant Λ² is q², as in QuantumGroupsAtRootsOfUnity §2.3's check.

### 6.3 The Hecke algebra and the Jimbo R-matrix

Fix the unit q ∈ Aˣ, so q = `T 1`. Identify V_A^(⊗n) with Tau Ceti's q-tensor space by the
colour-reversing map:

  c_n : V_A^(⊗n) ≅ (Fin n → Fin N) →₀ A,  x_(j₁) ⊗ ⋯ ⊗ x_(j_n) ↦ single (i ↦ N − j_i) 1.

Prove the following.

- **Jimbo R-matrix.** For i : Fin (n − 1),
  c_n ∘ Γ_N(id ⊗ β_(1,1) ⊗ id) ∘ c_n⁻¹ is the value of `TauCeti.KnotTheory.jimboUnit` q i. That
  is, it is `TauCeti.KnotTheory.jimboGenerator` q (BraidGroup.strand i) (BraidGroup.strandSucc i),
  with the crossing on strands i and i + 1.
- **Trace.** For f ∈ End_(OWeb_N(A))(1↑^n), the right pivotal trace of f equals
  trace(c_n ∘ Γ_N(f) ∘ c_n⁻¹ ∘ `TauCeti.KnotTheory.jimboEnhancement` q). Here K_(−2ρ̌) acts on x_j
  by q^(2j−N−1) = `TauCeti.KnotTheory.jimboWeight` q (N − j).
  - By sphericity, the left trace has the same value.
  - Computed directly, the left trace uses the inverse weights.
- **Hecke algebra.** `TauCeti.TypeAHeckeAlgebra.T` i ↦ id ⊗ β_(1,1) ⊗ id defines an A-algebra map
  `TauCeti.TypeAHeckeAlgebra` A q n → End_(OWeb_N(A))(1↑^n). It is built with the
  `TauCeti.TypeAHeckeAlgebra` universal property and the Hecke relation of §6.1. Composed with
  Γ_N and conjugated by c_n, it is `TauCeti.TypeAHeckeAlgebra.jimbo`.

*Needs:* §§2.1, 6.1–6.2; TypeAHeckeAlgebras §§1.1 and 2.4; Tau Ceti
`TauCeti.KnotTheory.jimboUnit`, `TauCeti.KnotTheory.jimboGenerator`,
`TauCeti.KnotTheory.jimboEnhancement`, `TauCeti.TypeAHeckeAlgebra`,
`TauCeti.TypeAHeckeAlgebra.jimbo`.

**Checks.**

- N = 2, n = 2:
  - Γ_2(β_(1,1)) sends x₁ ⊗ x₂ ↦ x₂ ⊗ x₁ + (q − q⁻¹) x₁ ⊗ x₂ and x₂ ⊗ x₁ ↦ x₁ ⊗ x₂.
  - Under c₂, the colours of x₁, x₂ are 1, 0. This is the Jimbo rule, which puts the correction
    term on a word whose first colour is larger.
  - Without the colour reversal, the correction term would be on the wrong word.
- The weight of x₁ is q^(1−N) = `TauCeti.KnotTheory.jimboWeight` q (N−1).

### 6.4 Braid closures and HOMFLYPT

For 1 ≤ k ≤ N and n ≥ 1, define the group homomorphism
ρ_k : `TauCeti.BraidGroup` n → (End_(OWeb_N(A))(k↑^n))ˣ using `TauCeti.BraidGroup.lift`, with:

- generator i ↦ the unit id ⊗ β_(k,k) ⊗ id, whose inverse is id ⊗ β⁻_(k,k) ⊗ id
- the obligation `hcomm` discharged by the interchange law
- the obligation `hbraid` discharged by §6.2(1)

For b on n strands, let cl_k(b) ∈ A be the right pivotal trace of ρ_k(b), and e(b) its exponent
sum. For a `TauCeti.MarkovBraid` β, apply these to β.braid on β.predStrands + 1 strands.

Prove the following.

- **Markov invariance.** P_k(β) = q^(−c(k)e(β.braid)) cl_k(β.braid) is invariant under
  conjugation (cyclicity of the trace) and under positive and negative stabilization (§6.2(6)).
  It is therefore invariant under Markov equivalence. P_k is the k-coloured gl(N) invariant of
  the closed link.
- **Jimbo trace.** cl_1(b) = `TauCeti.KnotTheory.jimboWeightedTrace` q b, with N colours and
  R = A, by §6.3. Hence P_1(β) = `TauCeti.MarkovBraid.jimboTrace` β q.
- **HOMFLYPT.** Let ι : A → `RatFunc` ℚ be the ring map sending q = `T 1` to `RatFunc.X`. Then
  ι(P_1(β)) = `TauCeti.KnotTheory.homflySpecialization` ℚ N (β.homfly ℚ) for every MarkovBraid β.
  This uses `TauCeti.MarkovBraid.map_jimboTrace` and Tau Ceti's native specialization theorem
  `TauCeti.MarkovBraid.homflySpecialization_homfly`.
- **Normalization.** GeometricTopology §4.6 normalizes its HOMFLYPT polynomial by
  P(unknot) = 1. Its comparison with the weighted Jimbo trace gives, for the substitution
  a = q^N, z = q − q⁻¹ and a braid β on b ≥ 1 strands with closure L, the substituted
  polynomial q^(−N w(β)) tr_N(β)/[N], where w is the writhe and tr_N the weighted Jimbo trace.
  With c(1) = N and the Jimbo trace above, P_1(β) = [N] times this substituted polynomial. The
  unknot values, P_1(unknot) = [N] and `TauCeti.KnotTheory.homflySpecialization_homflyUnknot`,
  fix only the normalization, not the factor on every link.

Tau Ceti implements the Hecke algebra and the Jimbo convention of TypeAHeckeAlgebras §§1.1 and 2.4,
the Jimbo trace and the native HOMFLYPT specialization; this section supplies the web side. It also
implements two comparisons of braid invariants of `TauCeti.MarkovBraid`, under the convention
T² = (q − q⁻¹)T + 1. `TauCeti.MarkovBraid.jimboTrace_eq_mul_heckeTrace` holds over every commutative ring
in which [N] is a unit: jimboTrace = [N] · heckeTrace, the Ocneanu braid invariant with C = [N],
λ = q^(−N) and z = q^N/[N]. `TauCeti.MarkovBraid.jimboReducedTrace_eq_heckeTrace` is the same comparison
for the reduced trace over a field with [N] ≠ 0. Identifying the normalized functionals on the whole
Hecke tower is a separate statement of TypeAHeckeAlgebras §2.4. Through §6.3 these apply to P_1.
TypeAHeckeAlgebras §4.7's compact positive model stays outside this roadmap (*Scope*).

*Needs:* §§6.2–6.3; TypeAHeckeAlgebras §§1.1 and 2.4; GeometricTopology §4.6; Tau Ceti
`TauCeti.BraidGroup.lift`, `TauCeti.MarkovBraid`, `TauCeti.MarkovBraid.jimboTrace`,
`TauCeti.MarkovBraid.homfly`, `TauCeti.KnotTheory.homflySpecialization`,
`TauCeti.MarkovBraid.homflySpecialization_homfly`, `TauCeti.MarkovBraid.map_jimboTrace`,
`TauCeti.KnotTheory.homflySpecialization_homflyUnknot`,
`TauCeti.MarkovBraid.jimboTrace_eq_mul_heckeTrace`,
`TauCeti.MarkovBraid.jimboReducedTrace_eq_heckeTrace`.

**Checks.**

- Unknot (one strand, b = 1): cl_1(1) = [N], the sum of the Jimbo weights.
- Kink (n = 2, b = σ₁): cl_1(σ₁) = q^N[N], so P_1 = [N].
- Hopf link (n = 2, b = σ₁²): cl_1(σ₁²) = [N]² + (q − q⁻¹)q^N[N], so
  P_1 = q^(−2N)([N]² + (q − q⁻¹)q^N[N]).
- N = 1: β_(1,1) = q·id, and P_1(β) = 1 for every MarkovBraid β.

### Dependencies

Layers 1, 2 and 4; SpidersAndWebs §§1.2, 1.3, 2.3, 3.2, 3.3, 5.5 and 6.2; QuantumGroupsAtRootsOfUnity §§2.1–2.3;
TypeAHeckeAlgebras §§1.1 and 2.4; GeometricTopology §4.6; Tau Ceti's braid, Jimbo, Hecke, HOMFLYPT
and pivotal libraries (see *From Tau Ceti*).

## Worked examples across layers

| Example | Value or statement | Layers |
| --- | --- | --- |
| k-labelled circle | [N choose k], for either orientation | 1, 2 |
| Theta web (k, l, k+l) | [k+l choose k][N choose k+l] | 2 |
| N = 2 Temperley–Lieb | End_(OWeb_2)(1↑^n) ≅ TemperleyLieb A [2] n | 1, 4 |
| N = 2, sl(2) | τ_2(2↑) = ∅, and Hom_(OWeb_2)(2↑, 2↑) = 𝕜 maps onto Hom_(Sp(SL_2))(∅, ∅) = 𝕜 | 4 |
| q ↦ 1 | OWeb_N(ℚ) ≅ tensor products of exterior powers of GL_N(ℚ) | 4 |
| Root of unity, q ↦ i, N = 2 | V ⊗ V indecomposable tilting; Kar(Mat_) ≅ tilting modules | 4 |
| gl(N) versus sl(N) skew Howe | Hom_(OWeb_N)(N↑, ∅) = 0 = 1_(0) U̇^N(gl_1) 1_(N) | 4, 5 |
| Crossing on 1↑1↑ | q·id − m ≫ s; Hecke relation; equals the colour-reversed Jimbo R-matrix | 6 |
| HOMFLYPT | P_1 of a braid closure is the sl(N) specialization of HOMFLYPT | 6 |
| Integral evaluation | every closed web of OWeb_N(A) is an A-multiple of ∅ | 4 |
| gl(1) | Hom(1↑^(⊗d), 1↑^(⊗e)) = A if d = e, else 0 | 4 |

## Downstream consumers

- **Functorial link homology.** The ladder expansions of the crossings of Layer 6 are the
  decategorified crossing complexes of
  [EquivariantGlNLinkHomology §2.2](../EquivariantGlNLinkHomology/README.md#22-crossing-complexes),
  and a comparison of that roadmap's Euler characteristics (its §2.4) with closed-web evaluation
  here would use them. That roadmap does not consume this one: it takes the HOMFLY polynomial of
  braid closures and its sl(N) specializations from Tau Ceti. Foams' *Downstream consumers*
  section names the web-calculus and quantum-group comparison as the consumer of its labelled
  web syntax; this roadmap is that consumer for oriented webs with downward strands, and
  SpidersAndWebs §6.1 for upward webs.

## Scope and ownership

This roadmap owns:

- the rank-N restriction of the Foams web syntax and the zero-label erasure on expressions
  (Layer 0)
- the oriented gl(N) web category OWeb_N, its relations, pivotal structure, symmetries, base
  change and rungs (Layer 1)
- the representation functor Γ_N into FundRep_𝕜(GL_N) and closed-web evaluation (Layer 2)
- Brundan's q-Schur theory over A: Manin's quantized coordinate algebra O_q(n), polynomial
  representations of quantum GL_n and the quantum exterior algebra as a comodule algebra, the
  q-Schur algebras and the standard q-Schur category, the Hecke algebra on tensor space, the
  presentation of the q-Schur category by merges and splits, Jimbo's theorem and the comparison
  with U_q(gl_n)-modules on exterior words, the realization functor, the codeterminant basis,
  truncation and the integral realization of the truncation (Layer 3)
- the restriction from gl(N) to sl(N) on FundRep, the functor τ_N to the SL_N spider, the
  determinant localization and the localization theorem of §4.3, the integral
  gl(N) presentation theorem and the comparison of OWeb_N with tilting modules for GL_N
  (Layer 4)
- the gl(N) skew Howe functor Φ^N_m and the isomorphism of SpidersAndWebs' upward gl_N web
  category with OWeb_N^+, over every A-algebra (Layer 5). SpidersAndWebs §6.1 owns the upward
  category, with the upward determinant strand; this roadmap owns the downward strands and the
  inverse determinant
- crossings: the braiding and ribbon structure on OWeb_N(A), its comparison with the
  quantum-group braiding and twist, with the SL_N braiding of SpidersAndWebs and with its
  super webs over ℚ(q), the Hecke and
  Jimbo comparison, and the coloured link invariants of braid closures with their HOMFLYPT
  comparison (Layer 6)

It consumes, with exact sections listed under *Exact supplier contracts*:

- the raw web syntax, structural quotient and closures of [Foams §0.9](../Foams/README.md#09-web-presentations-and-reduction-coefficients),
  and the zero-label erasure of closed graph webs of [Foams §0.7](../Foams/README.md#07-the-gln-labelling-instances)
- from [SpidersAndWebs](../SpidersAndWebs/README.md): the monoidal linearization, generated tensor
  ideals and presentations of Layer 0, the module categories over a ring of §0.4, the integral
  quantum exterior algebra and its structure maps, FundRep_𝕜(G) and the preservation of weights
  of Layer 1, the SL_N spider with its double ladders and integral
  presentation theorem of Layers 2–3, the skew Howe functors of Layer 5 and its braiding, the
  upward gl_N web category of §6.1, and the super web category with its pivotal extension and
  presentation theorem over ℚ(q) of §6.2
- the quantum groups U_q(gl_N) and U_q(sl_N), their integral and idempotented forms, the Weyl
  lattices and the Gaussian binomials from [QuantumEnvelopingAlgebras](../QuantumEnvelopingAlgebras/README.md)
- the type-1 category Rep_q(GL_N) over a field, its highest-weight structure, complete
  reducibility and the dimension-count lemma, its tilting modules, and its braiding and twist,
  from [QuantumGroupsAtRootsOfUnity](../QuantumGroupsAtRootsOfUnity/README.md) Layers 1–4 and 8
- the RSK correspondence for nonnegative integer matrices from
  [RepresentationTheory/SchurWeyl §7.2](../RepresentationTheory/SchurWeyl/README.md#72-littlewoodrichardson-evacuation-and-rsk)
- finitely generated comodules, convolution duals, the Hecke algebra and Schur polynomials from
  Tau Ceti
- pivotal and spherical structures from [PivotalSpherical](../PivotalSpherical/README.md)
- tensor ideals and Karoubi envelopes from [TemperleyLieb §§7.1–7.2 and 8.1](../TemperleyLieb/README.md#71-the-envelope-reusable-infrastructure),
  and its Temperley–Lieb category and integral presentation (§§3.1 and 4.1–4.2)
- the Hecke algebra and the Jimbo convention from [TypeAHeckeAlgebras §§1.1 and 2.4](../TypeAHeckeAlgebras/README.md#11-the-finite-and-infinite-hecke-algebras)
- the HOMFLYPT polynomial from [GeometricTopology §4.6](../GeometricTopology/README.md#46-the-homfly-and-kauffman-polynomials)

This roadmap does not define a second U_q(gl_N), quantum exterior algebra or SL_N spider. Layer 3
puts Brundan's comodule structure on SpidersAndWebs' Λ_A and proves his presentation of it, and
its U^B is U_q(gl_N) with a transported coproduct.

The following are outside this roadmap:

- everything SpidersAndWebs owns, including the SL_N spider and its integral presentation
  theorem, cellularity and clasps, quantum skew Howe duality for sl_N, the super webs of
  Tubbenhauer–Vaz–Wedrich with their pivotal extension over ℚ(q) (compared with OWeb_N in
  §6.2(10)), the rank two spiders and the type BCD webs
- the quasi-R-matrix, braiding and twist of Rep_q(GL_N), owned by QuantumGroupsAtRootsOfUnity
  Layer 2; §6.2 compares the web braiding with them
- the comparison of Kar(Mat_(TL)) with tilting modules for SL₂, owned by
  QuantumGroupsAtRootsOfUnity §10.2
- Reshetikhin–Turaev functors on tangle categories, owned by
  [DiagrammaticCoherence](../DiagrammaticCoherence/README.md) Layers 7–8
- symmetric, super and annular webs
- the classical Schur algebra over a commutative ring, modular Schur–Weyl duality, the Schur
  functor and Härterich's lemma, owned by [ModularSchurWeyl](../ModularSchurWeyl/README.md). At
  q ↦ 1, Layer 3's S_q(n, r) is its Schur algebra (§3.3), and §§3.7–3.9 are the q-analogues of its
  reverse commutant and Härterich's lemma
- the kernel over A of the functor Φ^N_m of §5.1
- categorified quantum groups
- foam 2-categories themselves (owned by Foams)
- the Hecke-algebra theory of [TypeAHeckeAlgebras](../TypeAHeckeAlgebras/README.md). Its §4.7
  works with the fundamental module of U_Q(sl_r) over ℂ at the parameter √Q, with its compact
  real form, positive quantum trace and exterior-square idempotent, for its operator-algebra
  limits. That module is the restriction along ι (§4.1) of V, over ℂ with q ↦ √Q and up to the
  change from Sawin's conventions to *Conventions*. This roadmap builds neither the *-structure
  nor the positivity theory.
- toral sign twists for gl(N), and the signed sl(2) categories: the tensor subcategory generated
  by the vector representation twisted by the sign module, and the full signed category, which
  has no braiding (Wang–Wojciechowski Theorem 2.5)

## Exact supplier contracts

### From Mathlib

- `LaurentPolynomial` (Mathlib/Algebra/Polynomial/Laurent.lean): the coefficient ring A.
- `CategoryTheory.Free` (Mathlib/Algebra/Category/ModuleCat/Adjunctions.lean): the 𝕜-linear
  category that SpidersAndWebs §0.1 makes monoidal.
- `CategoryTheory.Linear`, `CategoryTheory.MonoidalPreadditive` and `CategoryTheory.MonoidalLinear`
  (Mathlib/CategoryTheory/Linear/Basic.lean, Monoidal/Preadditive.lean, Monoidal/Linear.lean):
  linear monoidal categories.
- `CategoryTheory.Mat_` and `CategoryTheory.Idempotents.Karoubi` (Mathlib/CategoryTheory/Preadditive/Mat.lean,
  Mathlib/CategoryTheory/Idempotents/Karoubi.lean): additive and idempotent completions.
- `CategoryTheory.RigidCategory` (Mathlib/CategoryTheory/Monoidal/Rigid/Basic.lean): duals.
- `OrzechProperty.injective_of_surjective_endomorphism` (Mathlib/RingTheory/OrzechProperty.lean)
  and the instance `CommRing.orzechProperty` (Mathlib/RingTheory/FiniteType.lean): a surjective
  endomorphism of a finitely generated module over a commutative ring is injective (§4.4).
- `PNat.coeAddHom` (Mathlib/Data/PNat/Basic.lean): the inclusion ℕ+ → ℕ, along which
  positive-label webs map to Foams' natural-label webs (§0.1).
- `FreeAlgebra` and `RingQuot` (Mathlib/Algebra/FreeAlgebra.lean, Mathlib/Algebra/RingQuot.lean):
  the presentation of O_q(n) (§3.1).
- `Bialgebra` (Mathlib/RingTheory/Bialgebra/Basic.lean): the bialgebra structure on O_q(n)
  (§3.1).

### From Tau Ceti

Names and paths are those of the TauCeti commit `f98bd9c` pinned by TauCetiRoadmap.

- `TauCeti.laurentQuantumInteger` (TauCeti/QuantumGroups/QuantumInteger/Laurent/Basic.lean):
  quantum integers in A.
- `TauCeti.laurentQuantumBinomial` and `TauCeti.signedLaurentQuantumBinomial`
  (TauCeti/QuantumGroups/QuantumInteger/Laurent/Binomial.lean, with Vandermonde.lean and
  Lucas.lean): the symmetric Gaussian binomials in A and their extension to integer upper
  arguments, with Pascal, bar invariance, signed Vandermonde and the product formula for integer
  upper arguments, and symmetry for 0 ≤ r ≤ n (`TauCeti.laurentQuantumBinomial_symm`). This
  implements QuantumEnvelopingAlgebras §0.3; `signedLaurentQuantumBinomial` is its
  `signedGaussian`.
- `TauCeti.WebExpr`, `TauCeti.WebDiagramCat`, `TauCeti.WebDiagram` and `TauCeti.WebBoundary`,
  with the closures `TauCeti.WebExpr.trace`, `TauCeti.WebExpr.cupWord` and
  `TauCeti.WebExpr.capWord` (TauCeti/KnotTheory/Foam/WebExpr/, WebDiagram/, WebBoundary.lean):
  the raw web syntax of Foams §0.9, with `TauCeti.WebExpr.map` along a label map,
  `TauCeti.WebExpr.weight_eq` (conservation of weight) and `TauCeti.WebBoundary.IsUpward`
  (TauCeti/KnotTheory/Foam/WebExpr/Basic.lean), used in §0.1. `TauCeti.WebDiagramCat` is presented through
  `TauCeti.TensorSignature.Presented`, with the snake identities and no pivotal compatibility.
- `TauCeti.schurPoly_mul_alternant` (TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Bialternant.lean)
  and `TauCeti.schurPoly_eq_sum_kostkaNumber_smul_msymm`
  (TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Monomial.lean): Jacobi's bialternant formula
  and the Kostka expansion of finite Schur polynomials (§3.6).
- Labelled closed graph webs (TauCeti/KnotTheory/Foam/ClosedWeb/), part of Foams §§0.7 and 0.9:
  `TauCeti.LabeledClosedWeb` with the zero-label erasure `TauCeti.LabeledClosedWeb.eraseZero`
  (ClosedWeb/Labeled.lean, ZeroErasure.lean), consumed in §0.1.
- `TauCeti.MonoidalIdeal` and `TauCeti.MonoidalQuotient`
  (TauCeti/CategoryTheory/Monoidal/Envelope/Quotient/Basic.lean): monoidal ideals of a
  preadditive monoidal category and the quotient, as specified in TemperleyLieb §7.2.
- `TauCeti.PivotalCategory` (TauCeti/CategoryTheory/Monoidal/Pivotal/Basic.lean) and
  `TauCeti.SphericalCategory` (…/Pivotal/Spherical.lean): pivotal and spherical structures, with
  the traces `TauCeti.leftTrace` and `TauCeti.rightTrace` (…/Pivotal/Trace.lean).
- `TauCeti.TemperleyLieb` (TauCeti/Algebra/TemperleyLieb/Basic.lean): the Temperley–Lieb
  algebra, used in the N = 2 acceptance check.
- For Layer 3:
  - `TauCeti.FGComoduleCat` (TauCeti/Algebra/Coalgebra/Comodule/Finite/Basic.lean), with its
    monoidal structure over a bialgebra (…/Comodule/Finite/Monoidal.lean): polynomial
    representations (§3.2)
  - `TauCeti.ConvolutionDual` (TauCeti/Algebra/HopfAlgebra/FiniteDual/Basic.lean): the q-Schur
    algebra S_q(n, r) = O_q(n, r)* (§3.3), built the way `TauCeti.SchurAlgebra`
    (TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean) builds the classical Schur
    algebra
  - `TauCeti.MatrixMonoid.CoordinateRing` and `TauCeti.MatrixMonoid.bialgebra`
    (TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/Bialgebra.lean): the classical limit of O_q(n),
    used in §3.1's check
  - `TauCeti.TypeAHeckeAlgebra` and `TauCeti.TypeAHeckeAlgebra.basisTw`
    (TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean, Basis.lean): Brundan's Hecke algebra H_r,
    with τᵢ = −T (§3.4)
- `TauCeti.BalancedCategory` and `TauCeti.RibbonCategory`
  (TauCeti/CategoryTheory/Monoidal/Braided/Balanced/Basic.lean and …/Braided/Ribbon.lean): balanced
  and ribbon categories, for §6.2.
- For Layer 6, Tau Ceti's braid, Hecke, Jimbo and HOMFLYPT libraries, as specified in
  TypeAHeckeAlgebras §§1.1 and 2.4 and GeometricTopology §4.6:
  - `TauCeti.BraidGroup` and `TauCeti.BraidGroup.lift`
    (TauCeti/GroupTheory/SpecificGroups/Braid/Basic.lean)
  - `TauCeti.MarkovBraid` (TauCeti/KnotTheory/Markov/Basic.lean)
  - `TauCeti.TypeAHeckeAlgebra`, `TauCeti.TypeAHeckeAlgebra.T` and
    `TauCeti.TypeAHeckeAlgebra.jimbo` (TauCeti/Algebra/TypeAHeckeAlgebra/Finite.lean,
    Jimbo/Basic.lean)
  - `TauCeti.KnotTheory.jimboGenerator`, `TauCeti.KnotTheory.jimboUnit`,
    `TauCeti.KnotTheory.jimboEnhancement`, `TauCeti.KnotTheory.jimboWeight`,
    `TauCeti.KnotTheory.jimboWeightedTrace` and `TauCeti.MarkovBraid.jimboTrace`
    (TauCeti/KnotTheory/Jimbo/)
  - `TauCeti.MarkovBraid.homfly`, `TauCeti.KnotTheory.homflySpecialization`,
    `TauCeti.MarkovBraid.homflySpecialization_homfly` and
    `TauCeti.KnotTheory.homflySpecialization_homflyUnknot` (TauCeti/KnotTheory/Homfly/): the
    native HOMFLYPT polynomial and its sl(N) specializations, with unknot value [N]
  - `TauCeti.MarkovBraid.jimboTrace_eq_mul_heckeTrace` and
    `TauCeti.MarkovBraid.jimboReducedTrace_eq_heckeTrace` (TauCeti/KnotTheory/Hecke/Homfly.lean):
    the comparisons of the Jimbo trace with the Ocneanu braid invariant

### From other roadmaps

| Supplier section | Contract consumed |
| --- | --- |
| [Foams §0.7](../Foams/README.md#07-the-gln-labelling-instances) | Zero-label erasure of closed graph webs, implemented as `TauCeti.LabeledClosedWeb.eraseZero` (§0.1). Erasure on expressions and its compatibility with closure are owned here |
| [Foams §0.9](../Foams/README.md#09-web-presentations-and-reduction-coefficients) | Signed boundary words, the raw expressions WebExpr s t, their structural quotient WebDiagram s t and closures Cl(S, T). Implemented in Tau Ceti as `TauCeti.WebExpr` and `TauCeti.WebDiagramCat` (*From Tau Ceti*) |
| [SpidersAndWebs §§0.1–0.3](../SpidersAndWebs/README.md#01-monoidal-linearization-reusable-infrastructure) | The monoidal structure on `CategoryTheory.Free 𝕜 C`, the generated tensor ideal `tensorIdealSpan` with its universal property, and the base change and upward presentations of §0.3 (§§1.1–1.2, 3.5, 4.3, 5.2) |
| [SpidersAndWebs §0.4](../SpidersAndWebs/README.md#04-hopf-modules-over-a-commutative-ring-reusable-infrastructure) | `FGPHopfModuleCat` 𝕜 H, monoidal, rigid and pivotal, with base change (§2.1) |
| [SpidersAndWebs §1.1](../SpidersAndWebs/README.md#11-quantum-binomials-in-δ) | The quantum binomials in δ, whose images in A are the binomials of *Conventions* |
| [SpidersAndWebs §1.2](../SpidersAndWebs/README.md#12-the-integral-quantum-exterior-algebra) | The integral quantum exterior algebra Λ_A as a U_A(GL_N)-module algebra, its basis, Λ^k_A ≅ V_A(ε₁ + ⋯ + ε_k), and the maps M_(k,l), M′_(k,l), p_k with their linearity and coassociativity, over every A-algebra (§§2.1, 3.2, 3.6, 3.9, 4.1, 6.2) |
| [SpidersAndWebs §1.3](../SpidersAndWebs/README.md#13-the-fundamental-representation-categories) | FundRep_𝕜(GL_N) and FundRep_𝕜(SL_N); preservation of weights by U_𝕜-linear maps over every A-algebra, for both data; over a field, FundRep_𝕜(GL_N) as a full pivotal subcategory of Rep_q(GL_N) inside Tilt_q(GL_N) (§§2.1, 3.6, 4.1, 4.4–4.5, 6.2) |
| [SpidersAndWebs §§2.1–2.4](../SpidersAndWebs/README.md#21-the-free-spider-and-the-spider) | The SL_N spider Sp_𝕜(SL_N) over ℤ[δ]-algebras, its tag webs, its upward part, its ladders and the functor TL(𝕜, −δ) ⥤ Sp_𝕜(SL₂) (§§4.2–4.4); the rungs of §2.3 (§6.2(9)) |
| [SpidersAndWebs §§3.1–3.3](../SpidersAndWebs/README.md#31-the-functor-γ_n) | The functor Γ^sl, pivotal for g, with tags sent to the dualities of the pairings p_k; the double ladder basis of every Hom module over every ℤ[δ]-algebra; Γ^sl an equivalence over every A-algebra (§§4.2–4.4, 6.2) |
| [SpidersAndWebs §§5.1–5.4](../SpidersAndWebs/README.md#51-the-n-bounded-quotient) | U̇^n(gl_m), its action on Λ_q(ℚ(q)^n ⊗ ℚ(q)^m), the identification of its weight spaces with tensor products of the Λ^k (§5.2), and the ladder functor Ψ^n_m, bijective on Hom spaces between weights of equal total (§5.1) |
| [SpidersAndWebs §5.5](../SpidersAndWebs/README.md#55-the-braiding) | The braiding of Sp_R(SL_N) over every A[s]-algebra R with s^N = q, in particular over B = A[s]/(s^N − q), and its comparison with QuantumGroupsAtRootsOfUnity's braiding for L = N (§6.2(9)) |
| [SpidersAndWebs §6.1](../SpidersAndWebs/README.md#61-the-gl_n-spider) | The upward gl_N web category Web_𝕜(GL_N), presented by merges and splits with bigon removal, square switch and associativity, labels > N zero (§5.2) |
| [SpidersAndWebs §6.2](../SpidersAndWebs/README.md#62-super-webs-and-the-presentation-theorem) | The super web category N-Web_gr over ℚ(q), its pivotal extension with downward edges and its presentation theorem as braided monoidal categories (§6.2(10)) |
| [QuantumEnvelopingAlgebras §0.3](../QuantumEnvelopingAlgebras/README.md#03-laurent-gaussian-binomials-and-the-quantum-lucas-theorem) | Gaussian binomials in A with signed upper arguments. Implemented in Tau Ceti as `TauCeti.signedLaurentQuantumBinomial` (*From Tau Ceti*) |
| [QuantumEnvelopingAlgebras §§1.1–1.2](../QuantumEnvelopingAlgebras/README.md#layer-1-the-generic-drinfeldjimbo-algebra-and-its-hopf-structure-qea1) | U_q(gl_N) and U_q(sl_N) over ℚ(q), with the universal property `lift` and the Hopf structure, for the map ι (§4.1) and the change of conventions (§3.6) |
| [QuantumEnvelopingAlgebras §§3.1–3.2](../QuantumEnvelopingAlgebras/README.md#layer-3-the-full-y-integral-form-and-the-finite-type-pbw-basis-qea3) | The integral form U_A, divided powers, toral binomials and base change (§§3.6, 4.1) |
| [QuantumEnvelopingAlgebras §4.1](../QuantumEnvelopingAlgebras/README.md#41-the-lattices-v_aλ) | The Weyl lattices V_A(λ) = U_A · v_λ, generated by the highest weight vector over U_A^−, and their base changes (§3.7) |
| [QuantumEnvelopingAlgebras §5.3](../QuantumEnvelopingAlgebras/README.md#53-the-modified-algebra-and-its-frobenius-map) | U̇_A = ⊕_λ U_A 1_λ, generated as an A-algebra by the Eᵢ^(n)1_λ, Fᵢ^(n)1_λ (§5.1) |
| [PivotalSpherical §2.1](../PivotalSpherical/README.md#21-scalar-traces-over-a-commutative-ring) | Scalar traces over a commutative ring, used only for objects with scalar endomorphisms; traces on arbitrary words are computed directly (§2.2) |
| [QuantumGroupsAtRootsOfUnity §§1.1, 1.3–1.5, 3.2, 4.2 and 4.3](../QuantumGroupsAtRootsOfUnity/README.md#11-the-category-rep_qg) | The category Rep_q(G) of finite-dimensional weight modules; Weyl modules with their universal property, End Δ(λ) = k and the Weyl character; Hom(Δ(λ), ∇(μ)) = δ_(λμ)k and Ext¹(M, N) = 0 for M Weyl-filtered and N dual-Weyl-filtered, over every field and every q (§3.7); complete reducibility over ℚ(q), and the dimension-count lemma, giving Weyl filtrations of Δ(ν) ⊗ V and Δ(ν) ⊗ Λ^k V (§§3.6, 3.9) |
| [QuantumGroupsAtRootsOfUnity §§2.1–2.3](../QuantumGroupsAtRootsOfUnity/README.md#22-the-braiding) | The quasi-R-matrix with entries in A, the braiding c = τ ∘ D ∘ Θ of Rep_q(GL_N) and its ribbon twist, acting on Δ(λ) by q^((λ, λ+2ρ)), for the trace form and s = q (§6.2) |
| [QuantumGroupsAtRootsOfUnity §§8.1, 8.2 and 8.4](../QuantumGroupsAtRootsOfUnity/README.md#81-classification) | Indecomposable tilting modules and the decomposition of tilting modules, closure under summands and tensor products, and Tilt_q(G) = Rep_q(G) for ℓ = ∞, at G = GL_N (§§4.5, 5.2) |
| [TypeAHeckeAlgebras §§1.1 and 2.4](../TypeAHeckeAlgebras/README.md#11-the-finite-and-infinite-hecke-algebras) | The Hecke algebra and the finite-colour Jimbo convention, implemented in Tau Ceti with the Jimbo trace and its comparison with the Ocneanu braid invariant (*From Tau Ceti*); the identification of the normalized functionals on the Hecke tower is §2.4's statement (§§6.3–6.4); the finite Hecke algebra with its basis `TauCeti.TypeAHeckeAlgebra.basisTw`, acting on tensor space (§3.4) |
| [GeometricTopology §4.6](../GeometricTopology/README.md#46-the-homfly-and-kauffman-polynomials) | The HOMFLYPT polynomial, normalized by P(unknot) = 1; the factor [N] relating it to P_1 (§6.4). Distinct from Tau Ceti's native `TauCeti.MarkovBraid.homfly`, whose specialization has unknot value [N] |
| [RepresentationTheory/SchurWeyl §7.2](../RepresentationTheory/SchurWeyl/README.md#72-littlewoodrichardson-evacuation-and-rsk) | RSK for nonnegative integer matrices, a bijection onto pairs of semistandard tableaux of equal shape with contents the row and column sums (§§3.6, 3.8) |
| [TemperleyLieb §3.1](../TemperleyLieb/README.md#31-the-category) | The Temperley–Lieb category and algebra, with the planar-matching basis of rank catalan n (§§4.3–4.4) |
| [TemperleyLieb §§4.1–4.2](../TemperleyLieb/README.md#41-the-algebras) | The Temperley–Lieb algebras and their presentation by generators eᵢ, compared with the category of §4.1 (§4.4) |
| [TemperleyLieb §§7.1, 7.2 and 8.1](../TemperleyLieb/README.md#71-the-envelope-reusable-infrastructure) | Descent of rigid and pivotal structures to tensor-ideal quotients, and monoidal linear Mat_ and Karoubi envelopes with their rigid structure (§§1.1, 4.5, 5.2) |

## References

- [CKM] S. Cautis, J. Kamnitzer, S. Morrison, *Webs and quantum skew Howe duality*,
  Math. Ann. 360 (2014) 351–390; [arXiv:1210.6437v4](https://arxiv.org/abs/1210.6437v4).
  Cited: §2 relations (2.3)–(2.13); (3.1); Theorems 3.2.1, 3.3.1 and 4.4.1; Definition 5.1.1;
  Propositions 5.2.1 and 5.2.2; Lemma 6.1.1; Theorem 6.1.4; Corollary 6.2.3.
- [TVW] D. Tubbenhauer, P. Vaz, P. Wedrich, *Super q-Howe duality and web categories*,
  Algebr. Geom. Topol. 17 (2017); [arXiv:1504.05069v3](https://arxiv.org/abs/1504.05069v3).
  Cited: Definitions 2.1–2.7; Definition 2.17, (2-11), (2-13); Example 2.18; Lemmas 2.19–2.20;
  Proposition 2.22; Corollary 2.23; Definition 3.17; Proposition 3.19; Theorem 3.20;
  Remark 3.21.
- [QS] H. Queffelec, A. Sartori, *Mixed quantum skew Howe duality and link invariants of type A*;
  [arXiv:1504.01225v2](https://arxiv.org/abs/1504.01225v2). Cited: Definitions 5.1 and 6.5;
  (6.4)–(6.5), (6.15c)–(6.15d).
- [MOY] H. Murakami, T. Ohtsuki, S. Yamada, *Homfly polynomial via an invariant of colored plane
  graphs*, Enseign. Math. (2) 44 (1998) 325–360. Cited: §5, via TVW Lemmas 2.19–2.20.
- [Elias] B. Elias, *Light ladders and clasp conjectures*;
  [arXiv:1510.06840v1](https://arxiv.org/abs/1510.06840v1). Cited: Definition 2.5;
  relations (2.2d), (2.2g) and (2.2h); Theorem 2.58.
- [Lus] G. Lusztig, *Introduction to Quantum Groups*, Birkhäuser (1993), §5.2.3 (Layer 6).
- [Brundan] J. Brundan, *The q-Schur category and polynomial tilting modules for quantum GL_n*,
  Pacific J. Math. 336 (2025) 63–112, [doi:10.2140/pjm.2025.336.63](https://doi.org/10.2140/pjm.2025.336.63).
  All Brundan references use the published version, except the appendix of the arXiv version
  cited in the proof of Theorem 6.3. Cited: (1-1), (1-3), (1-5); the coproduct and the natural
  module (pp. 68–69); §2, (2-2) and Lemma 2.1;
  §3, (3-1), (3-2), (3-5)–(3-15), (3-18), (3-19), (3-21)–(3-25) and Lemmas 3.4, 3.6 and 3.9; §4,
  (4-1), (4-2), (4-8)–(4-13), (4-15) and Lemmas 4.2–4.6; Theorem 4.7, its proof (pp. 85–87) and
  footnote 2 (p. 85); Theorem 5.1, Remark 5.2,
  (5-1), (5-4), the merge (5-5) and the split in the display after it (p. 90), Lemma 5.10,
  Theorem 5.4 and Remark 5.5; Theorems 6.1 and 6.3; Definition 7.1, Lemmas 7.3 and 7.4, (7-5)
  and Theorem 7.5; Theorem 8.1, Theorem 8.3 with the dimension count in its proof
  (p. 109), and Corollary 8.4; Theorems 1–4.
- [Brundan06] J. Brundan, *Dual canonical bases and Kazhdan–Lusztig polynomials*, J. Algebra 306
  (2006) 17–46. Cited: §6, the normally ordered basis of O_q(n), via Brundan §3, and Theorem 16.
- [Manin] Yu. I. Manin, *Quantum groups and noncommutative geometry*, Université de Montréal
  (1988). The algebra O_q(n), via Brundan §3.
- [DJ86] R. Dipper, G. James, *Representations of Hecke algebras of general linear groups*,
  Proc. London Math. Soc. (3) 52 (1986) 20–52. Cited: (4-10), via Brundan §4.
- [Donkin] S. Donkin, *The q-Schur Algebra*, London Math. Soc. Lecture Note Ser. 253, Cambridge
  University Press (1998). Cited: 4.2(11), the q-Schur form of the truncation of §3.7.
- [BS] J. Brundan, C. Stroppel, *Semi-infinite highest weight categories*, Mem. Amer. Math. Soc.
  (2024), no. 1459. Cited: Corollary 5.6, via the proof of Brundan Theorem 8.1.
- [Baumann] P. Baumann, *The q-Weyl group of a q-Schur algebra*, preprint,
  [irma.math.unistra.fr/~baumann/qWeylqSchur2.pdf](https://irma.math.unistra.fr/~baumann/qWeylqSchur2.pdf).
  Cited: §§1.2–1.3 and Theorem 4, as a dictionary of conventions for Jimbo's theorem, which §3.6
  proves by a dimension count.
- [Stacks] The Stacks Project, Lemma 10.102.2, [tag 00MT](https://stacks.math.columbia.edu/tag/00MT)
  (§3.7).
- [LTV] A. Lacabanne, D. Tubbenhauer, P. Vaz, *Annular webs and Levi subalgebras*,
  J. Comb. Algebra 7 (2023) 283–326, [doi:10.4171/JCA/76](https://doi.org/10.4171/JCA/76).
  Cited: Definition 3B.1; §6G(i).
- [AST] H. H. Andersen, C. Stroppel, D. Tubbenhauer, *Cellular structures using U_q-tilting
  modules*, Pacific J. Math. 292 (2018). Cited: Theorem 3.1, via LTV §6G(i).
- [WW] L. Wang, Z. Wojciechowski, *No braiding for quantum sl2 reps - A short proof*;
  [arXiv:2610.29748v4](https://arxiv.org/abs/2610.29748v4). Cited: Theorem 2.5.

## Contributors

This roadmap started from an autoformalization working group at IPAM: Leon Goertz, Iordanis
Romaidis and Paul Wedrich.
