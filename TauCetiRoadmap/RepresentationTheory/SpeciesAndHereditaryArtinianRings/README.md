# Roadmap: Species and hereditary artinian rings

**Summary.** Build representations of division-ring species, their tensor rings,
and reflection functors. For a finite modulated quiver with compatible left and
right bimodule duals and a symmetrizable valuation, prove the Gabriel–Dlab–Ringel
theorem: finite representation type is equivalent to the underlying valued
graph being a disjoint union of finite Dynkin diagrams, and dimension vectors
classify the indecomposables by positive roots. Then prove the
Dowbor–Ringel–Simson theorem for hereditary rings artinian on both sides: finite
representation type is detected by their associated finite Coxeter diagrams,
and indecomposable dimension vectors form the associated branch systems. This
second statement includes noncrystallographic types. Construct a finite-order
quantum-chain realization of every I₂(m), m ≥ 4, with Schofield's type I₂(5)
and its dual dimension sequence as a required comparison check.

[Quiver representations](../QuiverRepresentations/README.md) supplies the
ordinary-quiver specialization and the model for representation categories and
reflection functors. [Root systems](../RootSystems/README.md) supplies finite
crystallographic root data and finite Coxeter classification.
[Artin algebras](../ArtinAlgebras/README.md) supplies the compatible module-category,
radical and Morita interfaces; its hypotheses involving a commutative artinian
base ring are not imposed on arbitrary artinian rings here.
[Semisimple algebras](../SemisimpleAlgebras/README.md) supplies the decomposition
of semisimple quotients into matrix rings over division rings.

The layers construct bimodules and species, their representation categories and
tensor rings, reflection functors, the modulated-quiver finite-type theorem,
dimension sequences and branch systems, the general artinian-ring theorem,
and the concrete realizations. Real–complex and real–quaternion triangular
rings distinguish finite Dynkin type from infinite type. Schofield's example
distinguishes changing duals from a fixed Cartan matrix.

## Conventions

- Rings are unital, division rings are nonzero, and modules are **left** modules.
  Right actions use modules over the opposite ring. An artinian ring in the
  general classification is artinian on both sides; a hereditary ring has
  projective submodules of projectives on both sides. Prove and use the standard
  sidedness equivalences under the stated artinian hypotheses.
- A finite species has a finite vertex set, division rings Dᵢ, and bimodules
  Mⱼᵢ with left Dⱼ-action and right Dᵢ-action for arrows i → j. Parallel arrows
  are combined by direct sum. All nonzero arrow bimodules are finite dimensional
  on both sides. Basic definitions allow cycles; the tensor-ring/artinian bridge
  and the ordered Lean prototype use acyclic species.
- A representation has finite-dimensional left Dᵢ-spaces Vᵢ and maps
  Mⱼᵢ ⊗[Dᵢ] Vᵢ → Vⱼ, linear over Dⱼ. Its dimension vector is
  (dim[Dᵢ] Vᵢ)ᵢ. Tensor products over division rings are balanced tensor products,
  not tensor products that require the scalar ring to be commutative.
- Distinguish three notions. A **division-ring species** has the preceding
  data. A **modulation** additionally has isomorphic left and right duals as
  bimodules and a symmetrizable relative valuation. A **𝕜-species** has division
  𝕜-algebras and arrow bimodules finite dimensional over a common central field
  𝕜, acting centrally on every bimodule. Construct the passage from 𝕜-species to
  modulations; do not make a common field part of the general definition.
- For an (E,D)-bimodule M put Mᴸ = Hom[E] (M,E) and
  Mᴿ = Hom[Dᵒᵖ] (M,D). Both have left D-action and right E-action, with the
  actions (dφe)(m) = φ(md)e on Mᴸ and (dψe)(m) = dψ(em) on Mᴿ.
  Iterated duals alternate
  the two rings. **Finite dualization** means every iterated left and right dual
  is finite dimensional on both sides. It is not assumed for every artinian ring;
  in the necessity direction it must be proved from finite representation type.
- Finite representation type means finitely many isomorphism classes of
  finite-dimensional indecomposable representations, or of finitely generated
  indecomposable modules. Establish their equivalence for acyclic species via
  the tensor-ring equivalence. Use the existing ring predicate
  `TauCeti.IsRepresentationFinite` and the categorical skeleton convention.
- For a loopless species, the matrix convention for an edge i → j is
  Cⱼᵢ = −dim[Dⱼ] Mⱼᵢ and Cᵢⱼ = −dim[Dᵢᵒᵖ] Mⱼᵢ, with Cᵢᵢ = 2.
  Contributions from parallel edges add. In a 𝕜-species the symmetrizer has
  dᵢ = dim[𝕜] Dᵢ. Positive roots mean roots in the simple-root basis, not merely
  integral vectors on which a chosen quadratic form takes the value one.
- An edge of a DRS Coxeter diagram is labelled by the number of
  indecomposables of its rank-two bimodule problem when this number is finite;
  an infinite rank-two problem gets exponent ∞. Absent edges have exponent 2.
  Translate ∞ to `0` in the native `CoxeterMatrix` API. A dimension sequence
  retains more information than this exponent.

## Layer 1: bimodules, valuations and species

**Needs:** native modules over opposite rings, linear maps, finite-dimensional
division-ring linear algebra, and the balanced tensor supplier below.

1. Construct bimodule maps, equivalences, semilinear transport along division-ring
   isomorphisms, direct sums, left/right duals, and tensor–Hom adjunctions. Prove
   Mᴸᴿ ≅ M and Mᴿᴸ ≅ M under the respective finite-dimensional hypotheses.
   Do not replace these by Mᴸᴸ ≅ M or Mᴿᴿ ≅ M for arbitrary bimodules.
2. Bundle finite species and their representations. Construct relabellings,
   opposites, restrictions to vertex subsets, disconnected components, and
   crushing of parallel arrows. Record induced equivalences of representation
   categories and invariance of dimension vectors under relabelling.
3. Define relative valuations and their symmetrizers, Cartan matrices and
   simple reflections. Construct modulation duality data and the forgetful
   passage from 𝕜-species. For this passage prove finite-dimensional division
   𝕜-algebras admit a nondegenerate symmetric 𝕜-linear pairing, hence the two
   bimodule duals identify with the 𝕜-dual. This does not require 𝕜 to be perfect.
4. Prove the symmetrizer identity dᵢCᵢⱼ = dⱼCⱼᵢ. For 𝕜-species construct
   q(x) = ∑ᵢ dim[𝕜] (Dᵢ)xᵢ² − ∑ᵢ→ⱼ dim[𝕜] (Mⱼᵢ)xᵢxⱼ,
   and, for loopless species, prove that its polar form
   q(x+y) − q(x) − q(y) has matrix diag(dᵢ)C. Thus
   q(x) = ½ xᵗ diag(dᵢ)Cx, fixing the factor of two.

**Checks:** one vertex gives vector spaces over its division ring; all Dᵢ = 𝕜
and one copy of 𝕜 per arrow recovers ordinary quiver representations. Crushing
two parallel one-dimensional arrows produces the Kronecker bimodule, not an A₂
edge. Duality compatibility is additional structure in the general theory.

Sources: [Lemay, §§2–3, especially Definition 3.1, Lemma 3.5 and Proposition 3.6];
[DRS, §1]; [Oppermann, §5].

## Layer 2: representation categories and tensor rings

**Needs:** Layer 1, additive/abelian module categories and finite direct sums.

1. Construct the category of representations with commuting vertex maps;
   kernels and cokernels are computed vertexwise. Prove the finite-length and
   Krull–Schmidt properties. Define simples at vertices, indecomposables,
   isomorphism classes, and dimension-vector additivity on short exact sequences.
2. Set S = ∏ᵢ Dᵢ and M = ⊕ᵢ,ⱼ Mⱼᵢ. Construct the noncommutative tensor ring
   Tₛ(M) = S ⊕ M ⊕ (M ⊗[S] M) ⊕ ⋯, its grading, multiplication and universal
   property. A quotient of a free ring by the additive, scalar-action and
   vertex-idempotent relations is an equivalent construction; identify it with
   the pathwise tensor description. The prototype uses this presentation so its
   ring carrier does not presuppose the missing tensor-ring API.
3. Prove the equivalence between representations and Tₛ(M)-modules with
   finite-dimensional vertex spaces. For acyclic finite species prove that
   Tₛ(M) is hereditary and artinian on both sides, and that these are exactly
   its finitely generated modules. Construct projectives from paths starting
   at a vertex and the length-one projective resolution of a representation.
4. For 𝕜-species deduce the Euler identity
   dim[𝕜] Hom(V,W) − dim[𝕜] Ext¹(V,W)
   = ∑ᵢ dᵢ dim(V)ᵢ dim(W)ᵢ − ∑ᵢ→ⱼ dim[𝕜] (Mⱼᵢ) dim(V)ᵢ dim(W)ⱼ.
   Keep this numerical identity separate from the construction over arbitrary
   division rings, where no common scalar dimension is available.
5. Define the lower triangular ring T(D,E;M) with entries (d,0;m,e) and product
   (d,0;m,e)(d′,0;m′,e′) = (dd′,0;md′+em′,ee′).
   Identify its left modules with triples (X,Y,M ⊗[D] X → Y) and identify it
   with the tensor ring of the one-arrow species.

**Checks:** a zero bimodule gives D × E and two simple indecomposables; the
three indecomposables of T(𝕜,𝕜;𝕜) recover A₂. The equivalence must send the
source projective to (D,M,id), fixing the left-module orientation.

Sources: [Lemay, §§4 and 7, Proposition 7.3]; [Oppermann, Lemma 5.3].

## Layer 3: reflection functors

**Needs:** Layers 1–2 and kernels, cokernels and tensor–Hom adjunctions.

1. At a sink replace the vertex space by the kernel of the incoming-arrow
   map; at a source use the dual cokernel construction. Reverse incident
   arrows and use the appropriate dual bimodules. Construct these operations
   on morphisms and prove that they are inverse equivalences on the full
   subcategories without the relevant vertex-simple direct summand.
2. Prove preservation of indecomposability away from the killed simple and
   compute the dimension-vector transformation. For modulations identify it
   with the simple reflection in C. For general species retain the changed
   bimodules and the changed coefficients at every step.
3. Construct admissible reflection sequences and Coxeter functors; prove
   termination, reconstruction and uniqueness lemmas used in finite type.
   Over finite-type species every indecomposable is obtained from a vertex
   simple by inverse admissible reflections. Establish this conclusion rather
   than assuming that all indecomposables are preprojective.

**Checks:** reflection of a vertex simple is zero; source and sink operations
are inverse only after excluding that simple. Repeating reflections in the DRS
setting need not return the original species after two steps.

Sources: [DR76]; [DRS, §1]; [Oppermann, Construction 5.6 and §§5–6].

## Layer 4: Gabriel–Dlab–Ringel for modulated quivers

**Needs:** Layers 1–3 and the crystallographic root-system supplier.

1. For a finite modulation prove finite representation type if and only if
   every connected component of its valued graph has type Aₙ, Bₙ, Cₙ, Dₙ,
   E₆, E₇, E₈, F₄ or G₂. Include disconnected and empty species. In the
   necessity direction rule out oriented cycles and the non-finite valued
   graphs; the theorem is not conditional on an a priori finite-type graph.
2. In finite type prove that the dimension-vector map is a bijection from
   indecomposable isomorphism classes to positive roots of C. Construct the
   inverse by reflections and prove uniqueness and independence of choices.
   Derive the number of indecomposables componentwise.
3. For an acyclic 𝕜-species prove the equivalent criterion that the real
   extension of q is positive definite. Relate the Cartan/reflection data to
   the existing root-pairing interfaces. Recover the ordinary Gabriel theorem
   when all vertex division rings and arrow coefficients are 𝕜.

**Checks:** B₂/C₂ has four positive roots of two root lengths. A proposed
criterion using only q(x) = 1 must fail the real–complex check in Layer 7.

Sources: [DR76, Main Theorem]; [Lemay, Theorem 7.17(a)].

## Layer 5: dimension sequences and branch systems

**Needs:** Layers 1–3, integer recurrences and the finite Coxeter supplier.

1. Define dimension sequences by starting with (0,0) and replacing adjacent
   entries (a,b) by (a+1,1,b+1). Prove closure under cyclic rotation and
   reversal. Prove the equivalent recurrence characterization: start with
   v₀ = (−1,0), v₁ = (0,1), and put vᵢ₊₁ = aᵢvᵢ − vᵢ₋₁. For a sequence
   of length m, the intervening v₁,…,vₘ are nonnegative nonzero vectors,
   vₘ = (1,0), and vₘ₊₁ = (0,−1). Construct the rank-two branch system
   from these m vectors and prove distinctness and the adjacent-determinant
   identities. The recurrence characterization includes both terminal conditions.
2. Translate the DRS right-module convention explicitly: for our (E,D)-bimodule
   M, use the (Dᵒᵖ,Eᵒᵖ)-bimodule N with reversed actions. Its dimension list is
   aᵣ = dim[right] (Nᴸ⁽ʳ⁻¹⁾). Prove that the rank-two problem is finite if and
   only if it has finite dualization, a dimension sequence of length m, and
   a semilinear bimodule isomorphism Nᴸᵐ ≅ N. This is the complete dualization
   certificate, not a condition on only the first two dimensions. Prove that m
   is the number of indecomposables. When m is odd the isomorphism includes
   isomorphisms between the exchanged division rings.
3. Attach such sequences to the edges of a finite oriented graph. Reflect at
   sinks, rotating the affected sequences as in [DRS, §3]. Define the branch
   system as the nonnegative vectors that admissible reflections take to a
   simple coordinate vector. Specify the intermediate species/sequence data
   as part of admissibility, so this is not an orbit under one fixed matrix.
4. Prove that this branch system is finite exactly when the underlying
   Coxeter diagram is a disjoint union of finite Coxeter diagrams. For a
   connected diagram of rank n and Coxeter number h its cardinality is nh/2.
   Use the root-system supplier for the list, but own the connection between
   that list and the changing integer reflection data here.

**Checks:** (1,1,1), (1,2,1,2) and (1,3,1,3,1,3) give A₂, B₂/C₂ and G₂.
The sequence (1,2,2,1,3) gives the ordered vectors
(0,1), (1,1), (2,1), (3,1), (1,0), followed by (0,−1). Rotation changes the
chosen dimension coordinates and must not silently preserve that displayed list.

Sources: [DRS, Proposition 1, §2 and Theorem 1]; [Oppermann, Definition 6.1,
Lemma 6.2, Theorem 6.7 and §§7–9]; [Šaroch, Lemmas 1.3–1.4] for the
special right-dual sequences used in Layer 7.3.

## Layer 6: hereditary artinian rings

**Needs:** Layers 1–5, semisimple decomposition, projective covers and Morita
equivalence. The general artinian extensions in this layer are owned here.

1. For a ring A artinian on both sides construct its basic Morita-equivalent
   ring B, write B/rad B = ∏ᵢ Dᵢ, and decompose rad B/(rad B)² into the
   (Dⱼ,Dᵢ)-bimodules Mⱼᵢ. Prove independence of the species and its invariants
   from the choices, up to relabelling and semilinear equivalence. Transport
   simple multiplicities through the Morita equivalence to define dimension
   types for A. These are not ranks over A itself.
2. For hereditary A prove the reduction lemmas detecting infinite type from
   a rank-two restriction of infinite type, a cycle, or a non-finite Coxeter
   diagram. Prove finite dualization of the relevant bimodules when A has
   finite type. Construct the DRS diagram using the rank-two classification,
   including exponent ∞ when no finite certificate exists.
3. Prove the **Dowbor–Ringel–Simson theorem**: A is representation-finite if
   and only if the diagram is a disjoint union of Aₙ, Bₙ (= Cₙ as Coxeter
   diagrams), Dₙ, E₆, E₇, E₈, F₄, G₂, H₃, H₄ and I₂(p), with p = 5 or
   p ≥ 7 for the additional rank-two types. Equivalently, its native Coxeter
   group is finite. B₂ and G₂ already account for exponents 4 and 6.
4. In finite type identify B with the tensor ring of its species, and prove
   that dimension types give a bijection with the branch system. Supply the
   splitting/graded-ring argument under the finite-type diagram hypotheses;
   do not assume every hereditary artinian ring has a chosen coefficient
   subring or is already a tensor ring. Establish the tree case used in the
   converse before invoking the representation equivalence.
5. Prove the centrally finite corollary: if A/rad A is finite over its center,
   only the crystallographic Coxeter types occur. Keep this hypothesis on the
   corollary, so it does not exclude Schofield's example from the main theorem.

The H₃ and H₄ branch systems have 15 and 60 vectors; I₂(p) has p. The diagram
criterion does not by itself assert that every listed diagram is realizable by
a ring. In noncrystallographic types the integer branch vectors are not the
coordinates of the usual Euclidean roots under a fixed integral Cartan matrix.

Sources: [DRS, Theorems 2–3]; [Oppermann, Corollaries 5.4–5.5, Theorem 8.10
and Theorem 9.10]. The latter root correspondence concerns the associated
translation-quiver construction, not equality of the two coordinate systems.

## Layer 7: required realizations and example checks

**Needs:** Layers 1–6, native real/complex/quaternion algebras, and the
division-ring construction specified in item 3.

### 1. The real–complex triangular ring

Take T(ℝ,ℂ;ℂ), where ℂ has its natural left ℂ-action and right ℝ-action.
Equivalently this is the subring of 2 × 2 complex matrices (r,0;z,w), r real.
Compute C = ((2,−2),(−1,2)), symmetrizer (1,2), and
q(a,b) = a² + 2b² − 2ab. Prove that precisely four indecomposables occur:

| Dimension vector | Triple, written as a real-linear map X → Y | Endomorphism division ring |
| --- | --- | --- |
| (1,0) | ℝ → 0 | ℝ |
| (0,1) | 0 → ℂ | ℂ |
| (1,1) | ℝ ↪ ℂ | ℝ |
| (2,1) | ℂ regarded as a real space → ℂ, identity | ℂ |

Construct the four objects, prove completeness and pairwise nonisomorphism,
and connect them to the four positive roots. Their q-values are 1,2,1,2.
The subspace problem omits the source simple (ℝ → 0); the full module category
has four indecomposables, not three. See [DR78, §1].

### 2. The real–quaternion triangular ring

Take T(ℝ,ℍ;ℍ), with the same conventions. Compute
C = ((2,−4),(−1,2)), symmetrizer (1,4), and
q(a,b) = a² + 4b² − 4ab = (a−2b)². This is infinite type.

Give a direct family, as well as applying the finite-type criterion. For each
t ∈ ℝ put uₜ = i + tj and take Xₜ = ℝ², Yₜ = ℍ with arrow map
fₜ(s,r) = s + ruₜ. Its image Lₜ = ℝ + ℝuₜ is a complex subfield of ℍ
because uₜ² = −(1+t²). Left ℍ-linear endomorphisms of Yₜ are right
multiplications; those preserving Lₜ are exactly multiplication by Lₜ.
Prove End(Xₜ,Yₜ,fₜ) ≅ Lₜ, hence indecomposability. An isomorphism gives
Lₜq = Lₛ for some nonzero q; since 1 ∈ Lₜ, q ∈ Lₛ and consequently
Lₜ = Lₛ. Comparing imaginary coordinates gives t = s. Thus there are
infinitely many pairwise nonisomorphic indecomposables of vector (2,1).

This verifies the side of the quaternion action and rules out mistaking this
example for a finite G₂ case. Compare [DR78, §1, the objects C(1,h)]; translate
its right-quaternion convention using the opposite ring or conjugation.

### 3. Schofield's I₂(5) case and uniform dihedral realizations

Check the invariants of Schofield's example against [Sch87], [Oppermann,
Remark 6.8] and [Šaroch, §1]: there are two simple classes, five indecomposable
classes and a cyclic dual dimension sequence (1,2,2,1,3). Construct division
rings H ⊂ T for which N = ₕTₜ has this **right-dual** sequence, including a
semilinear period-five isomorphism, and construct the upper triangular ring
R = (H,T;0,T). Its opposite supplies our left-module version.

The side of dualization matters for the displayed coordinates. The left-dual
sequence of this N is (1,3,1,2,2), a rotation of the same cyclic sequence.
Layer 5's recurrence then gives (0,1), (1,1), (3,2), (2,1), (1,0).
These are the dimensions of the right R-modules, hence of the corresponding
left Rᵒᵖ-modules. The different list calculated for (1,2,2,1,3) in Layer 5
belongs to a different dual iterate. Prove these comparisons rather than
identifying the two coordinate lists.

Use the finite-order quantum-chain construction of [Ren26, Theorems 1.1 and
1.3, §§4–5 and Appendix A] for an element q of finite order ℓ ≥ 2.
Prove the construction uniformly and specialize to ℓ = 3 for the I₂(5) check.
Its prerequisites and outputs are targets here:

1. Over a field 𝕜 containing q, construct the Laurent algebras with generators
   t₁,…,tₙ, relations tᵢ₊₁tᵢ = qtᵢtᵢ₊₁ and commuting nonadjacent generators.
   Prove the monomial basis and both Ore conditions, construct their fraction
   division rings Tₙ, the compatible embeddings, and T = ⋃ₙ Tₙ.
2. For 0 ≤ r ≤ ℓ define Pᵣ(X) = ∏₀≤h<r (1−qʰX) and
   Γₙ,ᵣ = Pᵣ(t₂)⋯Pᵣ(tₙ₊₁). Prove the conjugations by Γₙ,ᵣ agree on overlaps,
   giving embeddings κᵣ of T; put Hᵣ = κᵣ(T), H = H₁ and t = t₁.
3. Prove the right bases T = ⊕₀≤i≤r tⁱHᵣ for 1 ≤ r < ℓ, the adjacent-subspace
   identities Hₚ + Hₚt = Hₚ₊₁ + tHₚ₊₁ for 1 ≤ p < ℓ, and Hℓ = T.
   The right-hand sum for p = ℓ−1 equals T and is not direct. Prove
   [T:Hᵣ]left = ℓ−r+1 and identify the iterated duals with the corresponding
   subspaces, retaining their scalar twists through the (ℓ+2)-nd dual.
4. Obtain the right-dual period (1,2,…,2,1,ℓ), with ℓ−1 occurrences of 2.
   Apply Layers 5–6 to obtain heredity, artinianity on both sides, exactly ℓ+2
   indecomposables and diagram I₂(ℓ+2). Choosing a primitive ℓ-th root of unity
   over ℚ supplies every ℓ ≥ 2. Check ℓ = 2 and ℓ = 3 explicitly, and also
   ℓ = 4, whose six-term sequence differs from the modulation sequence for G₂.
   The existence of the division-ring data must be proved, not inserted as a
   hypothesis of the realization theorem.

At ℓ = 3 this realizes the same dimension-sequence type as Schofield, and the
semisimple quotient cannot be finite over its center. Equality of these
invariants does not identify the two rings or establish a Morita equivalence.
The original construction uses extensions of simple artinian rings; [Sch85]
is its unequal-index precursor, and the extra dual conditions are essential
[DRS, §5, pp. 238–239].

For context, [Ren26, Theorem 1.3] gives I₂(m) for every m ≥ 4, using q of
order m−2 and sequence (1,2,…,2,1,m−2), with m−3 occurrences of 2.
[GT26, Theorem 1.1] gives another construction for m ≥ 5, with division rings
generated by two elements. The required construction above follows
the quantum Laurent route; the quantum Weyl route in [GT26] is a comparison
source. The pure-semisimplicity results in these papers are outside the scope
here.

## Scope and ownership

This sub-roadmap owns the species carriers and their representation/tensor-ring
bridge, reflections with changing duals, the two finite-type classification
theorems, dimension sequences, branch systems, the general-artinian reduction
and the three realization checks above. It supplies extensions of the ordinary
Gabriel theorem without widening the scope of its implementation PRs.

It reuses the ordinary-quiver, Artin-algebra and root-system interfaces rather
than replacing them. Artin-algebra duality over a commutative artinian base is
not a supplier for arbitrary artinian rings. General tame species, Hall
algebras, Kac-type classification beyond finite type, the pure-semisimplicity
conjecture and additional higher-rank realization constructions are outside
this roadmap.

`Suggested.lean` is an interface aid; this README is definitive. Its genuine
free-ring quotient tests the noncommutative tensor-ring carrier and the
𝕜-species positive-definiteness statement. The two concrete triangular rings,
the uniform dihedral existence theorem (two simple classes and m indecomposable
classes, including Schofield's five-class case),
and the dimension-sequence tests are also prototyped. The full modulation and
DRS statements additionally need the duality transport, branch-system and
basic-ring species constructions specified above; the file does not replace
those constructions by unspecified predicates.

## Exact supplier contracts

### From Mathlib and the balanced tensor library

- `Module`, `Module.Finite`, `Module.finrank`, `LinearMap`, `LinearEquiv`,
  `MulOpposite`, `ModuleCat`, `FGModuleCat`, `CategoryTheory.Skeleton`,
  `CategoryTheory.Indecomposable`, `IsArtinianRing` and `Module.Projective`
  provide the underlying vocabulary. Use `IsArtinianRing Aᵐᵒᵖ` explicitly for
  right artinianity; it is not supplied by the name `IsArtinianRing A` alone.
- Use two native module structures and `SMulCommClass` for commuting actions,
  as discussed in the [Zulip bimodules thread](https://leanprover-community.github.io/archive/stream/217875-Is-there-code-for-X%3F/topic/Bimodules.html).
  Bimodule homomorphisms are linear maps for one action with a compatibility
  law for the other; preserve the opposite-ring convention on right actions.
- `TauCeti/LinearAlgebra/TensorProduct/Balanced/Basic.lean` and `Actions.lean`
  provide `BalancedTensorProduct`, its universal property and outer actions.
  Taking ground ring ℤ gives tensor products for arbitrary ring bimodules;
  using this construction does not impose a common central field. Extend its
  adjunction and finite-dimensional dual APIs in Layer 1 as needed.
- `FreeRing`, `RingQuot`, direct sums and the existing balanced tensor product
  ground the noncommutative tensor ring. The ordinary `TensorAlgebra` interface
  over a commutative scalar ring is not itself Tₛ(M) for noncommutative S.
- Native `ℂ`, `Quaternion ℝ`, matrix rings and subrings supply the concrete
  examples. Their identifications with the species tensor rings are Layer 2/7
  targets, not assumed instances.

### From Ore extensions and prior quantum-chain work

- `Mathlib/Algebra/SkewPolynomial/Basic.lean`,
  `TauCeti/Algebra/OreExtension/SkewPolynomial.lean` and
  `Mathlib/RingTheory/OreLocalization/` provide skew-polynomial normal forms
  and noncommutative localization. Layer 7.3 owns the quantum Laurent bases,
  Ore proofs, division-ring embeddings, directed union and dual-periodicity
  comparison needed for its finite-order realizations.
- [Ren's Lean repository](https://github.com/oasisss6666/pure-semisimplicity-lean)
  is relevant prior work for quantum chains and iterated duals. Its documented
  main theorem concerns q = 1/2 and the infinite dimension sequence. It is not
  a supplier of the finite-order theorem. This roadmap specifies an independent
  development against the native interfaces; any code integration requires
  author coordination, a license check and a statement/axiom audit.

### From quiver representations and Artin algebras

- `TauCeti/Algebra/Category/ModuleCat/RepresentationFinite.lean` supplies
  `TauCeti.IsRepresentationFinite` for **any** ring, with an explicit module
  universe. Reuse it for tensor and triangular rings.
- [Quiver representations, §§3–5](../QuiverRepresentations/README.md) supplies
  the ordinary path-algebra equivalence, Morita framework, reflection-functor
  specialization and Gabriel theorem. Prove agreement when vertex rings equal
  𝕜. New bimodule-dependent constructions are targets of Layers 1–4 here.
- [Artin algebras, §§1–5](../ArtinAlgebras/README.md) supplies projective covers,
  radical/irreducible-morphism and valued-quiver interfaces in its stated
  generality. Generalize only the lemmas needed for artinian rings in Layer 6;
  do not infer a commutative Artin base or a duality from two-sided artinianity.
- [Semisimple algebras](../SemisimpleAlgebras/README.md) supplies
  Artin–Wedderburn decomposition. Layer 6 owns extraction of the radical
  bimodules and the choice-independent Morita/species comparison.

### From root systems

- [Root systems, §§3.3–3.5](../RootSystems/README.md) supplies the equivalence
  between finite Coxeter groups and positive-definite geometric form, component
  decomposition, and classification including H₃, H₄ and I₂(m).
- Native `CoxeterMatrix` and its group, and
  `TauCeti/LinearAlgebra/RootSystem/FiniteType/Classification.lean` with the
  `DynkinType` interface, supply the finite diagrams. Layer 4 owns the bridge
  from species valuations to the Cartan/root data; Layers 5–6 own the bridge
  from rank-two dual sequences to Coxeter exponents and branch systems.

## References

- **[DR76]** V. Dlab and C. M. Ringel, *Indecomposable representations of
  graphs and algebras*, Memoirs of the AMS **6**, no. 173 (1976), v+57 pp.,
  especially the Main Theorem.
  [DOI](https://doi.org/10.1090/memo/0173).
- **[Lemay]** J. Lemay, *Valued Graphs and the Representation Theory of Lie
  Algebras*, Axioms **1** (2012), 111–148.
  [Journal text](https://www.mdpi.com/2075-1680/1/2/111).
  Locators above use the journal numbering. In
  [arXiv:1109.2107v1](https://arxiv.org/abs/1109.2107v1), journal §§3,4,7 are
  §§2,3,6, and Theorem 7.17 is Theorem 6.17.
- **[DRS]** P. Dowbor, C. M. Ringel and D. Simson, *Hereditary artinian rings
  of finite representation type*, in *Representation Theory II*, LNM **832**
  (1980), 232–241. [Full text](https://noah.nrw/ubbihs/download/pdf/5112196).
- **[DR78]** V. Dlab and C. M. Ringel, *Real subspaces of a quaternion vector
  space*, Canadian Journal of Mathematics **30** (1978), 1228–1242,
  especially §1. [DOI](https://doi.org/10.4153/CJM-1978-102-6).
- **[Sch85]** A. H. Schofield, *Artin’s problem for skew field extensions*,
  Mathematical Proceedings of the Cambridge Philosophical Society **97**
  (1985), 1–6. [DOI](https://doi.org/10.1017/S0305004100062538).
- **[Sch87]** A. Schofield, *Hereditary artinian rings of finite representation
  type and extensions of simple artinian rings*, Mathematical Proceedings of
  the Cambridge Philosophical Society **102** (1987), 411–420.
  [DOI](https://doi.org/10.1017/S0305004100067463).
- **[Oppermann]** S. Oppermann, *Auslander-Reiten Theory of
  Representation-Directed Artinian Rings*, Diplomarbeit, Universität Stuttgart,
  October 2005, especially §§5–9. [Full text](https://opperman.folk.ntnu.no/artinian.pdf).
  Page references use the printed pagination.
- **[Šaroch]** J. Šaroch, *Pure semisimplicity conjecture and Artin problem
  for dimension sequences*, Journal of Pure and Applied Algebra **225** (2021),
  no. 11, 106745. [arXiv:1909.13864v3](https://arxiv.org/abs/1909.13864v3).
- **[Ren26]** J. Ren, *Counterexamples to the pure semisimplicity conjecture
  and Coxeter type I₂(m)*, [arXiv:2610.39883v2](https://arxiv.org/abs/2610.39883v2),
  12 November 2026. Finite-order results: Theorems 1.1 and 1.3, §§4–5,
  Appendix A. The author declares AI assistance in developing these results.
- **[GT26]** A. I. Generalov and A. Tursunbaev, *Division ring extensions and
  the realization of Coxeter diagrams I₂(n)*,
  [arXiv:2611.11619v1](https://arxiv.org/abs/2611.11619v1), 8 November 2026,
  especially Theorem 1.1 and §§2–4; also Zap. Nauchn. Sem. POMI **555** (2026),
  44–53. [Journal record](https://www.mathnet.ru/eng/znsl7744).
