# Roadmap: serial, biserial, Brauer graph and gentle algebras

**Summary.** Classify the finitely generated indecomposable modules over two-sided Artinian serial rings, prove representation-finiteness and compute every almost-split sequence. Each such ring has the same valued Auslander–Reiten translation quiver as an elementary Nakayama algebra over any chosen field. The matching preserves minimal syzygies, cosyzygies and homological dimensions. Count linear and cyclic projective length sequences by Dyck paths and necklaces. Translation preserves composition length wherever defined. Among Artin algebras, preservation of simplicity by either direction of translation already characterises Nakayama algebras.

Give quiver presentations of elementary Nakayama algebras and basic biserial algebras. Classify special-biserial modules by strings, bands and exceptional projective-injectives, compute their homomorphisms and prove tameness. Compute the infinite radical in each band tube. Transfer almost-split sequences from the full socle quotient of a self-injective algebra. For Brauer graph algebras, relate brick finiteness to the Cartan matrix and distinguish it from finite representation type. Tree modules and functorial filtrations provide reusable constructions. Brauer graphs connect symmetric special biserial algebras to cyclic-defect blocks, while trivial extensions connect them to gentle algebras. Homotopy strings and bands give the derived classification and derived tameness of gentle algebras. Dihedral group algebras and explicit algebras of dihedral type supply further examples.

Quiver representations supply admissible presentations, and Artin-algebra theory supplies projective covers and Morita equivalence. Modular block theory supplies defect groups for the cyclic-defect application. Homological algebra supplies the homotopy and derived categories for the gentle classification.

The opening layers build the serial-ring theory and special-biserial presentations. They lead to the word, filtration and map constructions, the structure theorem for biserial algebras and explicit tame families. The remaining layers treat Brauer graphs and trees, gentle extensions and cuts, clannish algebras, the group-algebra examples and the derived theory of gentle algebras. The ordinary special-biserial module classification is over arbitrary fields for elementary algebras, and the serial-ring results extend beyond algebras over fields. The biserial structure theorem and classical tameness theorems assume an algebraically closed field.

## Conventions

- Rings are associative and unital. Modules are left modules. Right modules are modules over the opposite ring. Finite-dimensional algebras and finite-dimensional modules are the default, with the Artinian-ring generalization in Layer 1 and parameter rings in Layers 3 and 9 explicitly distinguished.
- The base field is 𝕜. Write J = rad A. A finite-dimensional 𝕜-algebra is **elementary** if A/J ≅ 𝕜ⁿ as a 𝕜-algebra. **Basic** means A/J is a product of division algebras; these notions differ over nonclosed fields.
- Quivers have finitely many vertices and arrows, including possible loops and parallel arrows. Path products use the native later-factor-first convention: if a : i → j and b : j → l, then ba traverses a and then b. Thus Pᵢ = Aeᵢ has a basis of surviving paths starting at i.
- An ideal I of 𝕜Q is **admissible** when Rᴺ ⊆ I ⊆ R² for some N, where R is the arrow ideal. Ideals used for algebra quotients are two-sided. The adjective special biserial, string or gentle is first a property of a presentation; the corresponding elementary algebra has such a presentation. Its extension to other algebras means Morita equivalence to one with such a presentation.
- A module is **uniserial** when its submodules are totally ordered; zero is allowed. A Nakayama algebra is also called a **generalised uniserial algebra**. For Artinian rings we use the equivalent two-sided serial condition: the left and right regular modules are finite direct sums of uniserial modules.
- “Tame” includes representation-finite. Unless a field is explicitly specified otherwise, a tameness assertion assumes 𝕜 algebraically closed. No domesticity or polynomial-growth assertion is implicit.
- Ordinary string/band classification over arbitrary 𝕜 uses indecomposable finite-dimensional 𝕜[t,t⁻¹]-modules, equivalently 𝕜[t]/(fʳ), with f monic irreducible, f(0) ≠ 0 and r ≥ 1. Only over an algebraically closed field may these be replaced by Jordan blocks Jᵣ(λ), λ ≠ 0.
- For gentle algebras, cochain differentials have degree +1. Perfect complexes form Kᵇ(proj A). The entire bounded derived category is Dᵇ(mod A) ≃ K⁻,ᵇ(proj A), and may contain complexes whose minimal projective resolutions are unbounded to the left.
- The zero algebra and disconnected algebras are handled by finite products. A connected algebra in a classification statement is nonzero. Semisimple components are retained explicitly; in particular 𝕜 is not the Brauer graph algebra of a single edge with both multiplicities one—that graph gives 𝕜[x]/(x²).

## Layer 0: presentation, module and family interfaces

### 0.1 Elementary presentations and finite modules

Reuse the native path algebra, its path basis and its equivalence between quiver representations and modules. For an elementary finite-dimensional algebra A over any field, construct a surjection 𝕜Q → A with admissible kernel. Its vertices correspond bijectively to simple modules, and its arrows represent bases of eⱼ(J/J²)eᵢ. Prove the converse: an admissible quotient of a finite path algebra is elementary. The new generality is the explicit split semisimple quotient; algebraic closure is not needed to split that quotient or to choose the arrow lifts.

Reuse the module Jacobson radical, simple modules, projective covers, injective envelopes, finite length and the native representation-finite predicate. Build the uniserial-submodule API: submodules and quotients remain uniserial; a nonzero finite-length uniserial module has simple top and socle; its submodules are precisely its radical powers. Prove invariance of the serial and intrinsic biserial conditions under Morita equivalence, using the lattice equivalence on subobjects and preservation of simple objects and projectives.

`Suggested.lean` gives `IsElementary`, `exists_elementary_presentation` and `IsUniserial`; its proved `example` checks closure under submodules.

Sources: [CB25, §§1.4–1.5, §1.11] for presentations and uniserial modules; [EG71, §§1–2] for the ring setting. The elementary-field presentation is the usual split presentation argument with the split hypothesis supplied directly.

### 0.2 Tame families, with a usable comparison

For algebraically closed 𝕜, define A to be tame if, for every positive integer d, finitely many A–𝕜[t]-bimodules free of rank d on the right, together with finitely many exceptional modules, contain all d-dimensional indecomposables among their specializations at t = λ. Construct the specialization functor and its comparison with matrices. After choosing a right basis, a family is an algebra map A → Mat_d(𝕜[t]); specialization evaluates every matrix entry. A change of basis is simultaneous conjugation by GL_d(𝕜).

Show that an algebra map A → Mat_d(𝕜) defines an indecomposable module exactly when d > 0 and its commutant has no idempotents other than 0 and 1. This identifies `IsTame` in `Suggested.lean` with the bimodule-family definition; `MatrixRepresentationIndecomposable` and `MatrixRepresentationIso` express the commutant criterion and change of basis. Prove invariance under algebra isomorphism and Morita equivalence, passage to quotient algebras, and the implication representation-finite ⇒ tame. In the Morita argument, account for the finitely many dimension vectors that can occur at fixed total dimension; dimension need not be preserved by the equivalence.

Rational families over 𝕜[t,f(t)⁻¹] may be used in constructions. Supply the conversion to the preceding definition, allowing finite exceptional parameter values. Counting parameters or giving a set-theoretic parametrization alone is not the target.

Source: [CB95], the standard tame definition; [BDF09, §1] for the parallel rational-family construction for complexes.

*Needs:* QuiverRepresentations Layer 3 and its native admissible-ideal API; ArtinAlgebras Layers 0, 1.5 and 7.1; native module categories, polynomial rings and matrix algebras. The family comparison and invariance results are owned here.

## Layer 1: Nakayama algebras and Artinian serial rings

### 1.1 Intrinsic classification without a base field

Let R be a left and right Artinian ring whose indecomposable projective modules on both sides are uniserial. Choose one indecomposable projective Pᵢ covering each simple left module, and put cᵢ = length(Pᵢ). Prove that

    (i, l) ↦ Pᵢ / (rad R)ˡPᵢ,     1 ≤ l ≤ cᵢ,

is a bijection onto the isomorphism classes of nonzero finitely generated indecomposable left R-modules. The inverse records the top and the composition length. Establish existence of projective covers and finite decomposition for this Artinian-ring setting directly from semiperfectness; an Artin-algebra duality over a commutative coefficient ring is not an extra hypothesis.

Consequently R is representation-finite, with exactly Σᵢ cᵢ indecomposable classes. Include Eisenbud–Griffith's stronger theorem: every left R-module, without a finite-generation assumption, is a direct sum of finite-length uniserial modules. State the right-module version separately. The finite classification does not depend on the decomposition theorem for arbitrary modules.

The prototypes use `IsLeftSerial`, `IsNakayama` and `radicalPower`; the theorem targets are `exists_projective_radical_quotient`, `isRepresentationFinite_of_isNakayama` and `exists_uniserial_internalSum`.

Sources: [EG71, Theorem 1.2], together with uniqueness of the radical submodules and projective covers; [CB25, §1.11, theorem on p.52] for the finite-dimensional arbitrary-field specialization. [GR92] provides the broader representation-theoretic context.

### 1.2 Quivers and relations over arbitrary fields

For a finite quiver Q and admissible I, prove that 𝕜Q/I is Nakayama if and only if every vertex has at most one incoming and at most one outgoing arrow (`isNakayama_quotient_iff`). A connected such Q is a line with consistent orientation, an oriented cycle, or the one-vertex quiver without arrows. The cycle with one vertex is the one-loop quiver.

Construct the monomial presentation from the projective lengths. For a line 1 → ⋯ → n, the permitted Kupisch data satisfy cₙ = 1, 2 ≤ cᵢ ≤ n−i+1 for i < n, and cᵢ₊₁ ≥ cᵢ−1. For a cycle on n vertices, all cᵢ ≥ 2 and cᵢ₊₁ ≥ cᵢ−1, with indices modulo n. Kill the unique path of length cᵢ starting at i whenever such a path exists. Prove that these relations have the specified projective lengths and recover every connected elementary Nakayama algebra. The cyclic data are identified under cyclic relabelling; on a line use the source-to-sink ordering. The original admissible presentation is monomial as well: factor a shortest nonzero term from a relation, and use nilpotence to invert the remaining scalar-plus-radical factor.

Thus elementary Nakayama algebras are classified up to isomorphism by these data, and split Nakayama algebras up to Morita equivalence. Ordinary quiver and integer length data are not asserted to classify arbitrary nonsplit or mixed-characteristic serial rings.

**Counting linear Kupisch series.** Fix n = m+1 vertices in source-to-sink order. Identify the permitted series on this line (`LinearKupisch m`) with Dyck paths of semilength m by sending

    (c₁,…,cₙ₋₁,1) ↦ (cₙ₋₁−2,…,c₁−2).

Read U as north and D as east. The right side is the area sequence, with aⱼ the height above the diagonal just before the j-th north step. For m > 0 its first entry is zero since cₙ₋₁ = 2. The Kupisch inequalities give 0 ≤ aⱼ₊₁ ≤ aⱼ+1. Conversely aⱼ ≤ j−1 for one-based rows, so reversing the sequence, adding two to each entry and appending 1 recovers all the length bounds. Prove that the two operations are inverse. Compose with the area-sequence bijection of MacdonaldParkingFunctions §1.1 to obtain `exists_linearKupisch_equiv_dyckWord`.

Deduce `card_linearKupisch`. There are Cₘ = binom(2m,m)/(m+1) such series, hence Cₙ₋₁ isomorphism classes of elementary Nakayama algebras over a fixed field with this line quiver.

**Counting cyclic Kupisch series.** For n ≥ 1 and h ≥ 2 let `CyclicKupisch n h` consist of the permitted cyclic data of length n and minimum h modulo rotation. Put uᵢ = 1+cᵢ₊₁−cᵢ with cyclic indices. These are nonnegative and sum to n. Conversely integrate the differences uᵢ−1 around the cycle and shift the minimum to h. Prove that this is inverse on rotation classes. Without fixing h the count is infinite.

Encode each uᵢ by U followed by uᵢ copies of D. Cutting at any U recovers the run lengths up to rotation. Prove `cyclicKupisch_necklaces`, the bijection with binary necklaces having n beads of each kind. Include repeated words and distinguish reflections unless they are rotations. A rotation of order d fixes precisely repetitions of d equal blocks, possible only for d dividing n. Count the choices for the first block and apply Burnside's lemma to obtain `card_cyclicKupisch`.

    2n · #CyclicKupisch(n,h) = ∑_{d ∣ n} φ(d) binom(2n/d,n/d).

*Needs:* §§0.1 and 1.1, MacdonaldParkingFunctions §1.1, Mathlib Dyck words, Catalan numbers, cycles, totients and Burnside's lemma.

**Checks.** The singleton (1) gives the empty path. For n = 3 the series (2,2,1) and (3,2,1) give UDUD and UUDD respectively. At any fixed h the cyclic counts for n = 1,…,5 are 1, 2, 4, 10, 26. The constant series gives the necklace (UD)ⁿ.

Sources: [CB25, §1.11, Proposition (1), pp.51–53]; [F06, Theorem 4 and its following Kupisch-series discussion]. The arbitrary-field extension of the latter uses only elementary vertex simples and the path argument above.

[MRS20, Proposition 2.8] reads the Kupisch series as counts of lattice points on and between the path and the diagonal. Our area entries count full cells in each row. For the cyclic count see [MRS20, Proposition 2.9 and Corollary 2.10]. Section 1.4 verifies both conventions on the quiver.

### 1.3 Structural comparisons and checks

Prove that a connected, nonsemisimple elementary Nakayama algebra is self-injective exactly when its quiver is a cycle and all cᵢ are equal. For a cycle with n vertices and common length L ≥ 2, prove symmetry exactly when L ≡ 1 modulo n. Identify the symmetric case L = mn+1 with the Brauer star having n edges and central multiplicity m in Layer 7. Treat the semisimple algebra 𝕜 separately.

For a finite-dimensional algebra A with A/rad A separable over 𝕜, include the scalar-extension criterion: A is serial if and only if K ⊗ A is serial for an algebraically closed extension K of 𝕜. This is a separate theorem with a separability hypothesis, not a way to restrict the intrinsic Artinian-ring classification.

Checks: lengths (3,2,1) give six indecomposables for the line with three vertices; cyclic lengths (3,2) give five. The rings ℤ/p³ and D[t]/(t³), for a division ring D and central t, each have three finite indecomposable classes. Over ℝ, taking D = ℍ exhibits a serial finite-dimensional algebra that is not elementary.

Sources: [F06, Corollary 5] for self-injectivity; the symmetry criterion follows by computing the socles of the projectives and the cyclic trace form; [EG71, Theorem 4.1] for scalar extension.

*Needs:* Layer 0.1; semiperfect projective covers and radical nilpotence; finite-length decomposition. Layer 7 consumes the star comparison; the proof of Layer 1 does not depend on Brauer graphs.

### 1.4 Almost-split sequences over Artinian serial rings

Let R be left and right Artinian, J = rad R and mod R the category of finitely generated left modules. Use composition length ℓ. For an almost-split sequence 0 → Y → E → X → 0 in mod R write τX ≅ Y and τ⁻¹Y ≅ X. Uniqueness at either end makes these inverse partial maps on isomorphism classes. For an Artin algebra identify them with D Tr and Tr D on their respective domains.

**The sequences.** Assume first that R is serial. For each indecomposable U of length at least two put X = U/soc U and let q be the quotient map. Construct `serialMesh` and prove `isAlmostSplit_serialMesh` for

    0 → rad U → U ⊕ rad X → X → 0
         u ↦ (u,q(u))    (v,w) ↦ q(v) − w.

Here q(rad U) = rad X. The kernel is the displayed copy of rad U. For ℓ(U) = 2 omit the zero summand. The sequence cannot split since neither middle summand has length ℓ(X) and the nonzero summands are indecomposable.

A map into X with proper image lands in rad X. A nonsplit epimorphism V → X from an indecomposable induces an isomorphism on tops and d = ℓ(V) ≥ ℓ(U). Lift the composite P → V → X from the projective cover through q. The lift kills JᵈP = ker(P → V) and therefore descends to V. Apply finite decomposition to obtain right almost-split factorisation for every source. The kernel has local endomorphism ring by finite length and indecomposability, so the sequence is almost split.

Write M(i,r) = Pᵢ/JʳPᵢ as in §1.1 and Sᵢ = M(i,1). For cᵢ > 1 define σ(i) by `S_{σ(i)}` ≅ JPᵢ/J²Pᵢ. For 1 ≤ r < cᵢ take U = M(i,r+1). Prove

    τ M(i,r) ≅ rad U ≅ M(σ(i),r),     τ⁻¹ M(σ(i),r) ≅ M(i,r).

This accounts for every nonprojective indecomposable end term. For a noninjective indecomposable Y choose a nonsplit monomorphism in mod R and decompose its target. Some component is monic since the kernels in Y form a chain, and its image is proper. In that summand take the submodule U of length ℓ(Y)+1 containing the image. Then Y ≅ rad U. Deduce exhaustiveness at both ends, uniqueness up to isomorphism and preservation of length in both directions. Include the minimal right almost-split map rad P → P at each indecomposable projective P and the minimal left almost-split map I → I/soc I at each indecomposable injective I, allowing zero domains or codomains.

**The valued quiver.** Compute Irr(V,W) = rad(V,W)/rad²(V,W) in mod R, taking all intermediate modules in mod R. The arrows are exactly rad U → U and U → U/soc U for ℓ(U) ≥ 2 and U indecomposable. Prove that each has valuation (1,1) over the residue division rings of target and source, in that order. Indeed the incoming row and outgoing column give the two multiplicities, each one since the nonzero middle summands have distinct lengths. At the boundary, composition with the radical inclusion identifies maps into rad P modulo the radical with Irr(–,P) by monicity and factorisation. Use the socle quotient dually. Thus both dimensions are finite without any finiteness over ℤ. Use the ℤ-linear valuation matrix and verify the valued translation quiver axioms.

Construct the elementary model and its matching of vertices. Uniqueness at the starting simple of the length-two sequences makes σ injective on its domain. The projective cover of JPᵢ gives `c_{σ(i)}` ≥ cᵢ−1. Thus the finite graph i → σ(i) consists of oriented lines, cycles and isolated vertices with exactly the length constraints of §1.2. Over any field 𝕜 construct the elementary Nakayama algebra A with this graph and these projective lengths by §1.2. Include the empty graph and take products over components. Matching (i,r) gives an isomorphism of valued Auslander–Reiten translation quivers preserving lengths and the projective and injective vertices. This comparison forgets the residue division rings and the bimodule structures on irreducible maps.

**The upper boundary for a line.** On a line component with n = m+1 vertices place M(i,r) at (x,y) = (n−i−r+1,n−i). Radical inclusions go north, socle quotients go east and τ sends (x,y) to (x−1,y−1) wherever defined. The simples lie on the diagonal. Write c(i) = cᵢ. In row y the vertices fill the interval b(y) ≤ x ≤ y, where b(y) = y+1−c(n−y) is the x-coordinate of the projective.

Prove that the upper boundary of this Auslander–Reiten quiver is exactly the path of §1.2. Start at (0,0). For y = 1,…,m move east along row y−1 to x = b(y) and then north into the projective in row y. Finish east to (m,m). The bounds b(y−1) ≤ b(y) ≤ y−1 ensure that every step follows an arrow. The height just before that north step is y−1−b(y) = c(n−y)−2. Recover the whole quiver by taking the lattice points on and between this path and the diagonal, with all north and east unit arrows between them. Compare [MRS20, §2.1.1, Figures 3–4].

**Periodic boundary.** On an oriented cycle lift c(i) periodically to integer indices. Use the same coordinates for all integer rows and identify (x,y) with (x+n,y+n). Prove that the diagonal and the periodic upper path enclose exactly the lifted vertices, with the same unit arrows and translation. The minimum height before a north step is h−2. After entering row y with i = n−y, the east run has length b(y+1)−b(y) = uᵢ₋₁. Thus this traversal reads the runs of §1.2 in decreasing index order. Specify this reversal when comparing the necklace and the periodic Dyck path of [MRS20, §2.1.2]. Include the one-loop case.

**Characterisation.** For any left and right Artinian R prove the following equivalent (`isNakayama_tfae`).

1. R is serial on both sides.
2. Every nonprojective simple ends an almost-split sequence with simple first term.
3. Every noninjective simple starts an almost-split sequence with simple last term.
4. Every nonprojective indecomposable X ends an almost-split sequence with first term of length ℓ(X).
5. Every noninjective indecomposable Y starts an almost-split sequence with last term of length ℓ(Y).
6. Every nonsplit short exact sequence with simple end terms in mod R is almost split.

For Artin algebras deduce the equivalent tests that τ preserves simplicity, τ⁻¹ preserves simplicity, τ preserves length, or τ⁻¹ preserves length, each on its domain of indecomposables. Each test suffices by itself. For general R the existence clauses in 2–5 are part of the assertions.

The sequences above give 1 ⇒ 4 ⇒ 2 and 1 ⇒ 5 ⇒ 3. Given a nonsplit extension of S by T with S,T simple, use 2 to factor its projection through the almost-split sequence ending in S. The map between the length-two middle terms is onto since its image surjects onto S, hence is invertible. Under 3 factor the inclusion of T instead. The comparison is monic since T is essential in the middle term. Either argument proves 6.

From 6 prove the two-sided Ext¹ criterion of [EG71, Criterion 4.2]. For a fixed simple at either end there is at most one possible opposite simple up to isomorphism, by uniqueness. For a fixed pair with Ext¹(S,T) ≠ 0, comparison over S identifies any two nonzero classes by pushout along an automorphism of T. Comparison under T does the same by pullback along an automorphism of S. Thus Ext¹(S,T) has dimension one over each endpoint division ring.

To deduce 1 without a base-field duality, choose primitive idempotents eᵢ with Pᵢ = Reᵢ covering the simples Sᵢ once each. Put Dᵢ = eᵢ(R/J)eᵢ and Bⱼᵢ = eⱼ(J/J²)eᵢ. Applying Hom(–,Sⱼ) to the projective cover and taking the eⱼ-component identifies Ext¹(Sᵢ,Sⱼ) with `Hom_{Dⱼ}(Bⱼᵢ,Dⱼ)`. Identify End(Sᵢ) with Dᵢᵒᵖ. The endpoint actions come from postcomposition and precomposition by right multiplications.

Each nonzero Bⱼᵢ has left Dⱼ-dimension one by the dimension of this dual. For a left basis vector b choose φ with φ(b) = 1. The dimension over End(Sᵢ) shows that the functionals x ↦ φ(xa), a ∈ Dᵢ, exhaust the dual. Evaluating at b gives bDᵢ = Bⱼᵢ. With at most one nonzero block per row and column, the first radical layer of each indecomposable projective on either side is zero or simple. Iterate using projective covers of successive radical powers to obtain uniseriality on both sides.

*Needs:* §§0.1 and 1.1–1.2, ArtinAlgebras §§0.3, 0.6, 3.1, 3.3, 4.1–4.3 and 5.1–5.3. Tau Ceti finite-length endomorphism rings, socles, almost-split minimality and residue multiplicities.

**Checks.** For ℤ/p³ℤ with p prime, ℍ[t]/(t³) and ℝ[t]/(t³) with central t, obtain 1 ⇄ 2 ⇄ 3 indexed by length. Translation fixes 1 and 2 and is undefined at 3. For the last two rings the simple endomorphism rings are ℍᵒᵖ and ℝ respectively. For 𝕜(1 → 2 ← 3) the two length-two projectives give nonsplit extensions starting at S₂ with different simple quotients, contradicting 6.

[EG71, Theorem 1.2 and Criterion 4.2] supplies the serial decomposition and states the Ext¹ criterion. See [CB25, §2.5, p. 67] for the finite-dimensional arrow description. [Kl24, Theorem 2.10, proof of Corollary 2.11 and proof of Proposition 4.7] gives the simple-orbit criterion, the length-two comparison and the translate formula for finite-dimensional algebras, using right modules. Apply it to the opposite algebra for our convention. The arguments above establish the ring-level sequences, the elementary comparison and the sufficiency of each direction separately.

### 1.5 Hom and homological dimensions from the Kupisch series

Keep the two-sided Artinian serial ring, labels and partial successor σ of §1.4. The composition factors of M(i,r), from top to socle, are `S_{σᵗ(i)}` for t = 0,…,r−1 in that order. Use only defined iterates. For X = M(i,r) and Y = M(j,s) filter Hom(X,Y) by the additive subgroups Fₜ of maps landing in JᵗY. For 0 ≤ t < s prove

    Fₜ/Fₜ₊₁ ≅ Hom(Sᵢ,JᵗY/Jᵗ⁺¹Y)     if s−t ≤ r,
    Fₜ/Fₜ₊₁ = 0                      otherwise.

Indeed a map hitting the layer surjects onto JᵗY by uniseriality. In the first case lift a map of tops from Pᵢ and descend since Jʳ kills JᵗY (`serial_hom_lift` applied to the radical tail). Over an elementary algebra the Hom dimension counts t with max(0,s−r) ≤ t < s and σᵗ(j) = i. Give the corresponding basis by mapping a top generator to the indicated path position. For general R the t = 0 map on End(X) surjects onto End(Sᵢ) with nilpotent kernel. Deduce that X is a brick iff its top does not recur below the first layer, hence always on a line and precisely for r ≤ n on an n-cycle.

**Injectives and coKupisch series.** For each j put dⱼ = max{r ∣ 1 ≤ r ≤ cᵢ and σʳ⁻¹(i) = j for some i}. Show that the unique longest indecomposable ending in Sⱼ is its injective envelope Iⱼ. A shorter one is the unique submodule of its length in Iⱼ. Use injectivity of σ on its domain and the noninjective enlargement in §1.4. Check injectivity in all modules by Baer's criterion, since every left ideal is finitely generated. Identify the dⱼ with the coKupisch series, recover the opposite series with the orientation reversed and prove that the two length multisets agree by counting modules of each length by top and by socle.

**Resolution steps.** Take j = σʳ⁻¹(i). Compute the kernel of the cover and the cokernel of the envelope, retaining their inclusion and quotient maps.

    Ω M(i,r) ≅ JʳPᵢ ≅ M(σʳ(i),cᵢ−r)                    for r < cᵢ,
    Ω⁻¹ M(i,r) ≅ Iⱼ/J^(dⱼ−r)Iⱼ ≅ M(a,dⱼ−r)              for r < dⱼ,

where Sₐ is the top of Iⱼ. At equality the corresponding step gives zero. Justify the formulas by length, top and the essential socle. Iterate to the first projective or injective, counting steps starting at zero. A repeated pair before termination proves infinite dimension in that direction and gives the eventual period. Return finite direct sums componentwise and take the maximum for dimensions.

Prove that the matching constructed in §1.4 intertwines both steps on isomorphism classes (`IsCoverKernel`, `IsEnvelopeQuotient`). Complete `exists_elementary_valued_quiver` by deducing equality of projective and injective dimensions of matched modules and equality of global dimensions. Use the supremum over simples for semiprimary rings, with ⊥ for the zero ring. This comparison does not identify Hom groups over different rings.

*Needs:* §§0.1, 1.1–1.2 and 1.4, ArtinAlgebras §7.2, Tau Ceti projective covers, injective envelopes and the semiprimary global dimension formula.

**Checks.** For the two-cycle with (c₁,c₂) = (3,2), obtain (d₁,d₂) = (3,2), ΩS₁ ≅ P₂, ΩS₂ ≅ S₁ and global dimension two. For ℤ/p³ℤ and 𝕜[t]/(t³) the nonprojective lengths 1 and 2 alternate under both steps.

See [MRS20, §2, equation (2.6)] for the coKupisch series in the quiver setting. The filtration, step formulas and ring comparisons follow from the arguments above.

## Layer 2: special biserial, string and gentle presentations

### 2.1 Definitions and intrinsic biseriality

For a bound quiver (Q,I), require at most two incoming and two outgoing arrows at each vertex. For each arrow a, require at most one arrow b with ba ∉ I and at most one arrow c with ac ∉ I. These are the **special biserial** conditions. A **string algebra** has such a presentation with I generated by paths. A **gentle algebra** has I generated by paths of length two and, in addition, at most one b with ba ∈ I and at most one c with ac ∈ I, among composable arrows.

Define intrinsic biseriality over a ring by requiring, for every finitely generated indecomposable projective on either side, rad P = U+V for uniserial U,V with U∩V zero or simple. Permit U or V to be zero. Prove that every elementary special biserial algebra is biserial, over arbitrary 𝕜, by constructing the two branches of each projective and then passing to the opposite algebra. Prove the inclusions gentle ⇒ string ⇒ special biserial, and elementary Nakayama ⇒ string.

The presentation prototypes are `HasTwoBranches`, `HasUniqueContinuation`, `IsSpecialBiserialPresentation`, `IsMonomialIdeal`, `IsStringPresentation`, `IsQuadraticMonomial` and `IsGentlePresentation`. Intrinsic biseriality uses `HasBiserialRadical`, `IsLeftBiserial` and `IsBiserial`; the implication targets are `isBiserial_of_special` and `isStringPresentation_of_isGentle`.

Sources: [WW85, §1], [BR87, §3, pp.156–157], [VFCB98, introduction], [S18, Definitions 1.2, 1.4 and 3.1, Theorem 1.5].

### 2.2 The binomial-socle reduction

Normalize a special-biserial presentation into zero-path relations and binomial relations p−λq with λ ∈ 𝕜× and distinct paths p,q with common endpoints. Identify the binomial relations with the nonuniserial indecomposable projective-injective modules. Let L be the two-sided ideal spanned by the corresponding nonzero socle paths; equivalently kill both branches in each normalized binomial relation. Prove that A/L is a string algebra.

The required module-level statement is precise: every indecomposable A-module is either one of those nonuniserial projective-injectives or is annihilated by L. Inflation from A/L is fully faithful and preserves indecomposability and isomorphism classes. This gives the additional finite list in the special-biserial classification; it must not be lost by simply labelling all modules “strings or bands.” Establish the normalization and reduction over arbitrary fields, retaining the nonzero binomial coefficients.

Sources: [WW85, §1 and the classification argument] and [ABL11, §1, pp.2–3]. The latter identifies the binomial socle ideal and the string quotient. The field-general proof uses arrow/path bases and splitting of a projective-injective summand, not extraction of roots in 𝕜.

*Needs:* Layers 0.1 and 1.2 for conventions and basic checks; finite path bases, projective modules and injectivity. No tame theorem is an input.

## Layer 3: words and the functorial filtration method

### 3.1 Strings, bands and their modules

Use finite lists of arrows and formal inverses in traversal order, with specified initial and final vertices. A string has matching endpoints, no adjacent cancellation, and no subword, or inverse subword, equal to a zero path. Include a length-zero string at each vertex. Identify a string with its reversal with inverted letters. Construct M(w) on one basis vector at each position of the word; arrow maps are the indicated identity maps between adjacent positions and zero elsewhere. Its total dimension is length(w)+1.

A band is a nonempty cyclic word all of whose powers are strings, and which is not a proper power. Identify bands under cyclic rotation and inverse reversal. Construct an A–𝕜[t,t⁻¹]-bimodule free on the positions of one period, with one gluing map carrying t. For a finite-dimensional module V over the parameter ring, define M(b,V) by tensor product. Rotating b preserves V, while inversion replaces the action of t by its inverse. In the polynomial parametrization, inversion replaces f by its normalized reciprocal f*(t) = f(0)⁻¹tᵈf(t⁻¹), d = degree(f), and preserves r. The dimension is length(b)·r·degree(f).

Specify the constructor maps, prove all defining algebra relations, and show that the constructions descend to the stated equivalence relations. Sources: [BR87, §3, pp.157–161]; [CB18, §§1–2, Theorem 1.1].

### 3.2 Relations and filtration subquotients

Use native submodules of V⊕V for linear relations C and the existing `Submodule.relComp` for composition; supply inverse relations, action on subspaces and their compatibility. Put C′ = ⋃ₙ Cⁿ0, and let C″ consist of the vectors admitting an infinite backward C-chain. In finite dimension C″ = ⋂ₙ CⁿV. Set

    C♯ = C″ ∩ (C⁻¹)″,
    C♭ = (C″ ∩ (C⁻¹)′) + (C′ ∩ (C⁻¹)″).

Prove that C induces an automorphism of C♯/C♭ and that a finite-dimensional such quotient has a C-compatible lift: C♯ = C♭ ⊕ U with C restricted to U the graph of an automorphism. This is a splitting statement; the choice of U is not claimed natural.

In the following filtration formulas, words are written as composed linear relations, with the later factor first; translate from the traversal lists of 3.1 explicitly. For words with a fixed head and sign, construct the ordered subfunctors C⁻ ⊆ C⁺ of the vertex-space functor. For finite C, use C⁺M = Cx⁻¹0 when Cx⁻¹ is an allowed extension, and CM otherwise; use C⁻M = CyM when Cy is an allowed extension, and C0 otherwise. One-sided infinite words use compatible sequences, with eventually-zero sequences defining C⁻. These infinite words are needed for periodic filtration functors even when M is finite-dimensional.

For two words B,D with common head and opposite signs, define

    F⁺ = B⁺ ∩ D⁺,
    F⁻ = (B⁺ ∩ D⁻) + (B⁻ ∩ D⁺),
    F = F⁺/F⁻.

Construct their actions on module homomorphisms and prove direct-sum compatibility. In the periodic case the monodromy makes F a functor to 𝕜[t,t⁻¹]-modules. Prove the shift and inversion comparisons, including inversion of the parameter action.

Sources: [CB18, Definitions 4.1 and 4.3, Lemmas 4.2–4.6, §§6–7]; historical method [R75, pp.22–23], [CB88] and [CB89].

### 3.3 Reconstruction, not just invariant extraction

Compute the filtration functors on the constructed string and band modules: the matching functor recovers the multiplicity space or band parameter, and nonmatching word classes give zero. Prove a covering/separation statement for the ordered subquotients of each vertex space. Lift bases in the nonperiodic case and split the monodromy relation in the periodic case to construct a map from a sum of string/band modules to M. Prove it is an isomorphism by its effect on all the filtration subquotients. This yields existence and uniqueness of the decomposition. Distinguish the natural extraction functors from the noncanonical choices used to construct the isomorphism.

Sources: [CB18, §§8–10, especially Theorems 9.1–9.2 and Lemma 10.2], restricted to finite-dimensional modules. Infinite-dimensional module classification is not a goal of this layer.

*Needs:* Layers 0.1 and 2.1; linear relations, subquotients, finite-dimensional splitting, and the elementary-divisor classification over 𝕜[t]. Layer 3 owns the word carriers and filtration constructions.

<a id="layer-4-special-biserial-modules-and-their-homomorphisms"></a>

## Layer 4: Tree modules and the representation theory of special biserial algebras

A string records a line of basis vectors joined by labelled arrows. Allowing a branching tree over a monomial algebra gives a larger class of modules whose maps still have a basis indexed by common subtrees. For elementary special biserial algebras we describe every almost-split sequence over an arbitrary field. The description includes the extra middle summands that disappear on passage to the string quotient. The same maps compute stable morphisms and first extensions, detect bricks and rigidity, and determine irreducible maps and mesh relations. Minimal presentations give an independent computation of the translate. Band modules form homogeneous tubes. Over an algebraically closed field there are infinitely many bricks up to isomorphism exactly when some band module is a brick.

### 4.1 Classification of indecomposables

For every elementary string algebra over arbitrary 𝕜, prove that the string modules and M(b,𝕜[t]/(fʳ)) above form a complete irredundant list of finite-dimensional indecomposables, subject exactly to the word and parameter equivalences in Layer 3.1. No string module is isomorphic to a band module. Return a bijection with the skeleton of the native category of finite indecomposable modules, not just a surjective list of presentations.

For an elementary special biserial algebra, apply Layer 2.2 and add the finite list of nonuniserial indecomposable projective-injectives. Prove that this additional list does not overlap the inflated string/band list.

For its string quotient and each d ∈ ℕ, prove finiteness of the set of strings of length less than d and of the set of primitive band words of length at most d, modulo the word equivalences of Layer 3.1. After choosing an oriented representative b of a band class, its d-dimensional band modules are parametrized by pairs (f,r), with f monic irreducible, f(0) ≠ 0, r ≥ 1 and length(b)·r·degree(f) = d, subject to the parameter identifications of Layer 3.1. The finite word sets are the input to the family construction in Layer 6.1; the polynomial parameters are not asserted to form a finite set.

As a representation-type criterion, prove that a finite-dimensional string algebra is representation-finite exactly when it has no band; derive the corresponding criterion for the string quotient of a special biserial algebra. The finite-word proof must show that arbitrarily long strings force a repeatable band, using the finite-state restrictions imposed by the admissible monomial relations.

For the Kronecker quiver, recover the usual regular modules and their parameters. Over ℝ, the parameter f=t²+1 gives an indecomposable band with a real two-dimensional parameter space; it cannot be replaced by a scalar λ ∈ ℝ. Check inverse-band equivalence on this example.

Sources: [WW85], [BR87, §3, theorem on p.161 for the string quotient], [CB18, Theorems 1.1–1.4] in the finite-dimensional specialization; [SW83, Theorem 1] for the primitive-walk representation-finiteness criterion. The generic field is arbitrary throughout this layer.

### 4.2 Krause's description of homomorphisms

For string and band modules X,Y over the string quotient A/L, use their path or cycle windings F : S → Q and G : T → Q from Layer 3. A winding is a quiver map injective on the arrows entering, and separately leaving, each vertex; a cyclic winding is primitive. Define overlap triples a=(U,σ,τ), with quiver maps σ : U → S and τ : U → T, where the underlying graph of U is a nonempty finite line or a cycle, and the common composite Fσ=Gτ is a winding. Quotient triples by isomorphisms commuting with σ and τ. Admissibility requires that every arrow entering σ(u) in S lifts to an arrow entering u, and every arrow leaving τ(u) in T lifts to an arrow leaving u. Include one-vertex overlaps and distinguish repeated occurrences of a quiver vertex.

Construct a finite enumeration of the admissible triples and choose a vertex in each. Let V,W be the coefficient spaces there, with V=𝕜 or W=𝕜 on a string side. For a noncyclic triple put Hₐ=Hom𝕜(V,W); for a cyclic triple take the subspace hT_X=T_Yh, where T_X,T_Y are the monodromies transported around the same cycle. Construct inverse linear maps giving

    Hom_A(X,Y) ≅ ⨁ₐ Hₐ.

Extraction takes the matrix block at the chosen vertex; reconstruction propagates it by the arrow isomorphisms and extends by zero. Prove these operations are inverse and compare different base vertices. This covers string–string, string–band, band–string and band–band maps. Bases of the Hₐ give a basis of Hom; for strings these are the graph maps through a common factor string and substring. Compute composition by multiplying the reconstructed vertex matrices and extracting the resulting coefficients, thereby obtaining endomorphism algebras as well as dimensions.

Develop this description over arbitrary 𝕜 by retaining invertible parameter operators. In a cyclic overlap, after transporting rotation and inversion of the band data, Hₐ is Hom over 𝕜[t,t⁻¹]. For parameters 𝕜[t]/(fʳ) and 𝕜[t]/(gˢ), its dimension is degree(f)·min(r,s) if f=g, and zero otherwise. Noncyclic overlap summands remain present. Over an algebraically closed field the cyclic term specializes to the familiar intertwiners of Jordan blocks. The arbitrary-field statement is a deduction from the same propagation proof and the PID calculation; Krause states his theorem over an algebraically closed field.

Inflation preserves these Hom spaces for the original special biserial A. Complete the description for the exceptional projective-injectives using Hom_A(Aeᵢ,M) ≅ eᵢM and Hom_A(M,D(eⱼA)) ≅ D(eⱼM), with an explicit injective identification P ≅ D(eⱼA) for each exceptional P. These evaluation and duality maps, together with the overlap maps, describe all morphisms between the indecomposables of 4.1. Extend to finite direct sums by block matrices.

Checks: for 𝕜[x]/(xᴺ), recover Hom dimension min(r,s) between the modules of lengths r,s≤N. For Kronecker regular modules with arrow maps (id,T), recover exactly the intertwiner space; over ℝ, parameters (t²+1)² and (t²+1)³ give Hom dimension four.

Sources: [Kr91, admissible triples and lemma on pp.189–190, Theorem and proof on pp.191–193, enumeration on p.193]; [CB89M] for the preceding tree-module description. The exceptional-projective formulas follow from evaluation and finite-dimensional duality.

*Needs:* Layers 2.2 and 3; native indecomposable-module skeletons, finite-state word combinatorics, linear maps and finite direct sums. Layer 4.2 owns admissible overlap triples and their Hom-space comparison, reusing the word constructors of Layer 3. Tameness follows in Layer 6 and is not assumed here.

### 4.3 Tree modules over zero-relation algebras

In §§4.3–4.4 let C = 𝕜Q/I be a finite admissible monomial presentation over any field. Allow arbitrary valencies in Q. A tree winding is a quiver map F from a nonempty finite oriented tree S to Q, injective separately on arrows entering each vertex and on arrows leaving it. Take the underlying undirected graph with edge multiplicities retained. Require that no directed path of S maps into I. Give the equivalent test using the forbidden path generators. Isomorphisms are quiver isomorphisms over Q.

At i take the free space on the vertices x with F(x) = i. An arrow α acts on eₓ by eᵧ if x → y lifts α, and by zero otherwise. Prove the path lifting formula, annihilation by I, the dimension vector formula and compatibility with change of tree representative. Use the representation–module equivalence for 𝕜Q. Prove the descent here. Since I acts by zero, the action map factors uniquely through C = 𝕜Q/I, giving the left C-module M(F). A linear map commutes with the induced actions exactly when it commutes with the original actions, by surjectivity of the quotient map. The path test is necessary as well as sufficient. Here “tree module” means a module isomorphic to such a push-down. A basis with tree-shaped coefficient quiver alone need not satisfy the two local injectivity conditions.

Identify successor-closed subtrees with the corresponding coordinate submodules and predecessor-closed subtrees with coordinate quotients. More generally split a closed forest into the direct sum on its components. Prove that line windings give exactly the words of §3.1 up to reversal, including the point. Over a string algebra any trivalent vertex would give either three arrows on one side or two allowed continuations or predecessors of one arrow. Deduce that every tree winding there is a line.

For the coordinate construction and the tree–tree Hom calculation below, give the same formulas over a commutative ring with finite free vertex modules and monomial relations. Work directly with representations for this version. No splitting or field hypothesis enters the coefficient equations.

*Needs:* §§0.1, 2.1, 3.1 and 4.2 for the presentation, valency, lines and windings. QuiverRepresentations §§1.1 and 3.2 supply the path-algebra equivalence and admissible presentations, respectively.

Sources: [Kr91, pp. 187–188]. The base-ring version follows by the indicated coordinate calculation.

### 4.4 Common subtrees and graph maps

For F on S and G on T form the fibre product quiver. Pair vertices over the same vertex and arrows over the same arrow. Take connected components after forgetting orientation. Retain a component U precisely when, at every (x,y) in U, each arrow entering x in S has a matching arrow entering y in T and each arrow leaving y in T has a matching arrow leaving x in S.

Prove that both projections of a component are embeddings of subtrees. Indeed they are locally injective on incident edges, so a reduced walk projects to a reduced walk in either tree. Prove that the retained components give precisely the isomorphism classes of admissible triples of §4.2 with tree domain. The lifting conditions force the image to contain every adjacent matched edge. Thus enumeration needs neither a choice of abstract tree shapes nor a quotient by a group of symmetries.

For each retained U take the quotient onto its first projection, identify the two copies via U, and include the second projection. Denote the resulting map by gᵤ. Construct the linear equivalence from the free module on retained components to Hom(M(F), M(G)) taking the basis to these maps. State the coordinate step as `TreeOverlap.componentCoordinates`, taking the setoid to be connectivity of matched pairs and the excluded pairs to be the local failures of lifting. Its inverse reads one matrix entry per component. Prove independence of that choice. Commuting with an arrow equates entries along matched edges and kills unmatched boundary entries. Check the converse entry by entry, including isolated pairs and repeated labels. Compare the equivalence on lines with the actual factor-string to substring maps of §4.2, including oppositely traversed overlaps.

Compute gᵥ ∘ gᵤ by intersecting the two projected subtrees in the middle tree. Empty intersection gives zero. Otherwise the intersection is connected and transports to one admissible component between the outside trees. Prove this by composing the partial bijections and applying the coefficient equations. Identify the diagonal with the identity. Deduce over a field that the proper self-overlaps span a nilpotent ideal with quotient 𝕜. In a nonzero product track one surviving vertex. A repetition gives a partial tree isomorphism fixing that vertex, hence the identity on its domain by unique lifting. An admissible partial identity on a connected tree is total, impossible for a product of proper maps. Thus |S₀| factors suffice. Deduce absolute indecomposability and show that an isomorphism between two such modules forces an isomorphism of windings by expanding the inverse composites.

For a tree and a primitive cyclic winding over the same monomial presentation, in either order, use the band construction of §3.1 with the same path test. Each matched component embeds on the tree side and is a line since it immerses in the cycle. Allow repeated positions on the cycle side. Prove the §4.2 block formula with one unrestricted linear map per admissible component by propagation along this line. Do not impose a monodromy equation on an open overlap.

*Needs:* §§3.1, 4.2–4.3, finite trees, finite sums and matrix multiplication.

Sources: [CB89M, pp. 259–263] for tree maps and [Kr91, pp. 189–193] for admissible triples and block propagation. The product and nilpotence arguments above are deductions.

### 4.5 Endomorphism rings and bricks

Call a nonzero module a brick when its endomorphism ring is a division ring. For a tree winding over a field prove that this is equivalent to having only the diagonal admissible self-overlap, by §4.4. Apply this to strings. For a primitive oriented band b put Xᵣ = M(b,𝕜[t]/(fʳ)) as in §3.1, with r ≥ 1 and f monic irreducible with f(0) ≠ 0. For Xᵣ prove that its endomorphism residue field is K = 𝕜[t]/(f). Use the band filtration functor of Layer 3 to recover the parameter maps and reflect isomorphisms on the chosen band family. The open self-overlaps factor through strings and lie in the radical. Prove that the full-period coefficient modulo f induces the stated residue isomorphism. Deduce that Xᵣ is a brick exactly when r = 1 and there is no admissible open self-overlap. Check the exceptional P = Aeᵢ by testing eᵢ(rad A)eᵢ = 0.

*Needs:* §§2.2, 3.1–3.3, 4.1–4.4 and ArtinAlgebras §§0.1–0.6.

The brick criteria follow from the overlap decomposition and the endomorphism radical.

### 4.6 Minimal presentations, syzygies and the transpose

From here on let A be elementary special biserial. Work over A itself, and apply the same construction separately to B = A/L from §2.2. For each string and band X, read the top from the positions with no incoming edge and the socle from those with no outgoing edge. Include an isolated position in both. At each top position over i take one copy of Aeᵢ per coefficient basis vector. Map its generator to that vector and each surviving path to the result of following the labelled arrows, including the band operator. For injective envelopes dualize over the opposite presentation, recording the dual coefficient maps. Prove the cover and envelope properties by the induced isomorphisms on tops and socles. Give the identity covers and envelopes of the exceptional projective-injectives.

**Kernel rule.** Use a path basis identifying proportional socle paths only once within each projective. Group its images by target position. Retain all killed vectors. At a meeting of two arms with invertible coefficient maps U,V take the vectors (u,−V⁻¹Uu) in the two copies. Prove completeness by following the paths from their top positions. Compute arrow actions on this basis, including the binomial scalars on the remaining tails. Read off the resulting summands by §4.1 and the reconstruction of §3.3 after splitting any exceptional summands using §2.2. Give the syzygy ΩX with its inclusion and dually the cosyzygy with its quotient. Compare the covers over A and B on inflated modules by quotienting the projective cover by L times that cover.

Take the cover of ΩX and compose with its inclusion to get d₁ in a minimal presentation P₁ → P₀ → X → 0. Compute the right module Tr X as the cokernel of Hom_A(d₁,A). Compute D Tr X from these matrices, returning zero on projectives. Lift morphisms to projective presentations and prove independence of the lift modulo maps through injectives.

**Iteration.** Prove that the first n with ΩⁿX projective is the projective dimension for nonzero X, with infinity if none exists. For an orbit contained in a finite list of indecomposable types closed under syzygy summands, compute the multiplicity transition matrix. Draw an edge U → V whenever V occurs in ΩU. Include projective types as sinks and count edges, so a nonzero projective first syzygy gives length one. A reachable cycle gives infinite projective dimension, otherwise compute the longest path from X. Distinguish repetition of a summand from repetition of the entire multiplicity vector. Prove that equality of two nonzero vectors along the orbit gives eventual periodicity, with least period given by the first return on the cycle.

For B reduce the iteration to a finite list from the second syzygy onwards. Prove from the arm description that the first syzygy of a string is a sum of uniserial path tails and two-arm strings generated at a meeting. For a band only meetings occur. At the next step the kernel over each such cyclic module is a sum of principal left ideals generated by nonzero paths, by taking the minimal paths killing its generator. Prove closure for these ideals by the same prefix rule. For A keep the actual binomial identifications in the iteration. No finiteness of arbitrary A-orbits is assumed.

*Needs:* §§0.1, 2.2, 3.1–3.3, 4.1 and ArtinAlgebras §§4.1–4.2.

The path and iteration rules are deductions from these presentations and minimal covers.

### 4.7 Almost-split sequences over string algebras

Write B = A/L as in §2.2. Work in finite-dimensional left modules over the given field. For each indecomposable nonprojective X construct a short exact sequence ending at X, prove that it is almost split in the category of all finite-dimensional B-modules, and identify its first term with τX. Compare the kernel of the incoming row with D Tr X computed over B in §4.6 by uniqueness of the almost-split sequence and the translate theorem. Return both maps and all summand multiplicities. Use duality over the opposite presentation to return the sequence starting at each noninjective indecomposable.

**Strings.** Read w in traversal order. First identify each Beᵢ with the two maximal surviving paths going out of i joined at their common start, traversing the first backwards. Allow one or both arms to be empty. Use the dual test for injectives. For a nontrivial word compute the incoming maps at its right end as follows.

- If wα is a string for a direct arrow α, append α and then as many inverse letters as possible, obtaining wαv. Use the projection M(wαv) → M(w) killing all new positions.
- Otherwise write w = uβ⁻¹d with d the maximal terminal direct run, possibly empty. Use the inclusion M(u) → M(w). If there is no such β, omit this summand. A length-zero u contributes a simple module.

Apply the same rule to the inverse word for the left end and transport back. At a length-zero word take one extension per outgoing arrow, each with its maximal inverse tail, counted once. Prove uniqueness of each specified continuation, termination, and invariance under reversal. These are the incoming hook and cohook operations expressed by their letters and maps.

Let p be the row of these maps. For projectives recover the radical inclusion. Otherwise prove p is onto and compute the kernel word directly. Keep each basis position killed by p and take a difference of the two preimages at each doubly covered position. Read the arrows on these vectors, changing signs along the line to normalize coefficients. Prove that the result is one nonempty line by checking two extensions, one extension and one deletion, two deletions, and a single surviving branch. This gives the first map as the inclusion of these vectors, including the single-branch case where applying two independent word operations could lose the kernel.

Prove the row minimal right almost split. Establish the end factorization lemma for §4.2 maps into w. A proper target substring missing an end lies in the retained piece at a deletion there or embeds there into the old positions of an extension. In the full-target case lift along a boundary arrow of the source outside the overlap, continuing along the inverse tail until the source stops or turns. Prove the lift commutes with the boundary arrows. Treat a band source by transporting its coefficient functional on the lifted segment. For a string endomorphism the full identity is excluded using locality and the proper-overlap ideal. Verify minimality by excluding a factorization of either component through the other, using the two end positions and the maximal tails. Together with indecomposable decomposition this proves the universal property. Identify the sequence by §4.3 of ArtinAlgebras.

**Nakayama comparison.** On the lines and cycles of §1.2 every string is direct up to reversal and there are no bands. Identify a surviving path of r−1 arrows starting at i with M(i,r). For r < cᵢ the right extension adds exactly one arrow and gives q from U = M(i,r+1). For r > 1 deletion at the other end gives the inclusion of rad M(i,r). Identify the kernel vectors with the path basis of rad U. Multiplying the shorter summand by −1 identifies both maps with §1.4. Check the point word, the projective boundary r = cᵢ and paths winding more than once around a cycle, keeping repeated positions distinct.

**Bands.** Fix an oriented primitive b. Put R = 𝕜[t,t⁻¹], Vᵣ = R/(fʳ) for monic irreducible f with f(0) ≠ 0, V₀ = 0 and Xᵣ = M(b,Vᵣ). Write π for reduction by one exponent and j for multiplication by f into the next exponent. For every r ≥ 1 apply M(b,–) to

    0 → Vᵣ → Vᵣ₋₁ ⊕ Vᵣ₊₁ → Vᵣ → 0

with column (π,j) and row (j,−π). Prove exactness, nonsplitting and the almost-split property of the resulting sequence. In particular τXᵣ ≅ Xᵣ. Show compatibility up to isomorphism with rotation and reciprocal parameters.

For the proof use the PID calculation for cyclic overlaps. Maps from a shorter primary block factor through j, maps from a longer one through π, and nonunits at equal length through multiplication by f. Lift every open overlap through the surjection on coefficient spaces at one position and propagate. Use the residue-field computation of §4.5 to detect units and nonsplitting. Deduce minimality from the indecomposable kernel and nonsplitting. This covers r = 1 and inseparable f as well.

*Needs:* §§1.2, 1.4, 2.2, 3.1–3.3, 4.1–4.2 and 4.5–4.6, ArtinAlgebras §§3.3 and 4.1–4.3, finite-dimensional duality and the elementary divisor theorem.

Sources: [BR87, pp. 162–166 for filtration functors and bands, pp. 166–173 for the canonical string sequences]. The incoming rule uses traversal order and the dual of the starting-sequence description.

### 4.8 Almost-split sequences over special biserial algebras

For each exceptional projective-injective P of §2.2 put S = soc P, U = rad P and H = U/S. Prove LP = S, LU = 0 and P/S ≅ Beᵢ for P = Aeᵢ. U is indecomposable by its simple essential socle. Identify P/S and U as strings by separating the two paths of the binomial relation at the socle and at the top respectively. Give H as the direct sum on the two open branches, omitting both endpoints. In the path bases retain the scalar in p = λq when identifying the common endpoint. U is injective over B by identifying it with the elements of P annihilated by L.

**Transfer.** Inflate each sequence of §4.7 unchanged. Prove its right almost-split property on inflated sources by full faithfulness and on exceptional sources by projectivity. Minimality follows by full faithfulness. Dually use injectivity. Prove that the indecomposable projectives of B are exactly the unchanged projectives of A killed by L and the modules P/S above. Thus inflation misses exactly the sequences ending at those P/S.

**Additional sequences.** With i and h the inclusions U → P and H → P/S and q and π the quotients U → H and P → P/S, prove that

    0 → U → P ⊕ H → P/S → 0

with column (i,q) and row (π,−h) is almost split. Identify the kernel by the pullback. A map to P/S with proper image lands in H. For an epimorphism from an indecomposable, lift π through it by projectivity of P. A lift killing S induces a section of the epimorphism. Otherwise the lift is monic by essentiality and splits by injectivity, so the source is P up to isomorphism. Show nonsplitting by reducing a putative section modulo H and using that any proper submodule of P lies in U. The indecomposable kernel now gives minimality. Prove τ(P/S) ≅ U and identify the dual sequence.

Conclude that these two lists exhaust the almost-split sequences up to isomorphism. Give the boundary maps rad P → P and P → P/soc P for projective and injective endpoints, respectively, with the corresponding formulas for all other indecomposable projectives and injectives. Bound the number of indecomposable middle summands by three, counted with multiplicity. Compare each first term with D Tr computed over A in §4.6. In particular identify D Tr_A(P/S) with rad P even though Tr_B(P/S) vanishes.

*Needs:* §§2.2, 4.1, 4.6–4.7 and ArtinAlgebras §§3.3 and 4.1–4.3.

This is a deduction from the socle reduction and the indicated lifting argument. No symmetry or self-injectivity of A is assumed.

### 4.9 Irreducible maps, mesh relations and band tubes

For each indecomposable X compute F_X = End(X)/rad End(X). Use 𝕜 on strings and exceptional projective-injectives, and the residue field of §4.5 on bands. For every ordered pair X,Y compute `TauCeti.irreducibleMorphismSpace`, written Irr(X,Y) = rad(X,Y)/rad²(X,Y) as an (F_Y,F_X)-bimodule. The square uses all intermediate modules. Use the rows ending at Y and columns starting at X from §§4.7–4.8, including the radical inclusion at a projective and the socle quotient at an injective.

Prove the row components from copies of X give a right F_X-basis and the column components into copies of Y a left F_Y-basis. Compute the change of coordinates by factoring through the row and reducing the components modulo the radical. Show independence of the factorization. Give the valuation in the order (dimension over F_Y, dimension over F_X) and recover the ground-field dimensions by the residue degrees.

**Mesh relations.** For every sequence with first term τY, write its column as (uᵢ) and row as (vᵢ), indexing copies separately. Compute the relation ∑ᵢ vᵢuᵢ = 0 as actual maps and its class in rad²/rad³. Record its tensor representative with each term balanced over the intermediate residue ring, and prove invariance under changes of middle decomposition with the end terms fixed. Use the difference vectors of §4.7 for strings. At P/S use πi − hq = 0 and expand hq over the open branches, retaining the scalar of the binomial relation. For the band row obtain jπ − πj = 0, including the zero shorter term at the mouth.

**Homogeneous tubes.** For each primitive oriented b and irreducible f as in §4.7 prove that the vertices Xᵣ for r ≥ 1 form one whole connected component. Its only arrows are between consecutive indices in both directions, represented by j and π. Each has valuation (1,1) and ground-field dimension degree(f). Identify both residue actions with multiplication in K. Translation fixes each vertex. Prove that the components agree exactly under the rotation and reciprocal identifications of §3.1. Use both almost-split maps to exclude incident arrows from any other family. Distinguish these mesh relations from the full Hom spaces, which may contain open overlaps.

**Infinite radical in a band tube.** Fix b,f and the modules Xᵣ of §4.7. Form rad∞ = `⋂_{q≥1} radᑫ` in the ambient module category using `TauCeti.jacobsonRadicalIdeal`. Let O(r,s) be the span of the noncyclic overlap summands in §4.2. For all r,s ≥ 1 prove

    rad∞(Xᵣ,Xₛ) = rad^(r+s−1)(Xᵣ,Xₛ) = O(r,s),
    Hom(Xᵣ,Xₛ)/O(r,s) ≅ Hom_{𝕜[t]}(𝕜[t]/(fʳ),𝕜[t]/(fˢ)).

To prove O(r,s) ⊆ rad∞, factor an open overlap through the finite string on its lifted line, using a sum of rank-one coefficient maps. A map between distinct components belongs to every radical power. Prove this by repeatedly factoring through the incoming row, including the radical inclusion at a projective. Each intermediate vertex stays in the target component, so the remaining map is still radical.

Conversely project to the full-period coefficient. Verify functoriality via the band filtration functor on the string quotient. It kills maps through strings and other band families, using coprimality for a different primary polynomial. A product leaving the quotient through an exceptional projective also gives zero. At its first such step the image lies in the radical of that projective, a string by §4.8. Compose up to the next inflated object before applying the filtration functor.

Expand a radical product through indecomposables. Inside this tube a coefficient from exponent a to b′ is multiplication by a polynomial divisible by f^max(0,b′−a). A radical step at equal exponents requires a factor f by §4.5. Prove that a product with nonzero full-period coefficient has at most r+s−2 steps. If U and D are the total sizes of the upward and downward jumps and E counts equal steps, then U+E ≤ s−1 and D = U+r−s. The auxiliary lemma `primary_radical_bound` proves the polynomial divisibility estimate once the stepwise bounds have been established. Show sharpness by projecting to exponent one and then multiplying successively by f up to exponent s, using the identity for an empty product.

Identify the quotient by composition of intertwiners, retaining the primary modules even for inseparable f. Deduce that the tube is generalised standard, meaning rad∞ vanishes between all its vertices, iff its mouth X₁ is a brick. Use that the admissible open self-overlaps of b are independent of r,s. For a Kronecker band the infinite radical inside the tube vanishes. For the radical-square-zero algebra on loops a,b the band a b⁻¹ has a point overlap from top to socle. Exhibit a nonzero endomorphism in every radical power.

*Needs:* §§3.1–3.3, 4.1–4.2, 4.5 and 4.7–4.8, ArtinAlgebras §§0.6 and 5.1–5.3. Use its irreducible-morphism space and valuation convention.

The explicit tensors follow by decomposing the zero composites. For the tube description see [BR87, pp. 165–166]. The radical bound and the identification of the quotient are deductions from the overlap and factorisation results above.

### 4.10 Stable morphisms and first extensions

For indecomposables X,Y of §4.1 over A, form the composition map from the sum over vertices i of Hom(Aeᵢ,Y) ⊗𝕜 Hom(X,Aeᵢ) to Hom(X,Y). Prove that its image is the projectively trivial ideal at (X,Y). Use D(eᵢA) in place of Aeᵢ for the injectively trivial ideal. Compute both matrices in §4.2 coordinates, including the exceptional projective-injectives. Give bases and reduction maps for the quotients Hom̲ and Hom̅ by these respective images using pivot columns and complementary coordinates. Prove that composition descends. Linear combinations of graph maps must be tested together.

Write D for finite-dimensional duality. Use the natural identifications D Ext¹_A(X,Y) ≅ Hom̅_A(Y,τX) ≅ Hom̲_A(τ⁻Y,X), with zero translates at the boundaries. Return dimensions, dual bases after fixing the duality isomorphism, and representatives of extension classes. For an independent model write the arrow matrices on Y ⊕ X in upper triangular form with off-diagonal blocks zα from X at the tail to Y at the head. Impose the off-diagonal part of each defining relation, retaining its path coefficients. Divide by the image of vertex maps h under h ↦ (Yα h_tail − h_head Xα)α. Prove the linear comparison with Yoneda Ext¹ by choosing vertex splittings, tracking their changes and checking Baer addition. Compare coordinates with the duality model by evaluating the duality pairing on the constructed classes.

**Inflation.** For B = A/L and B-modules X,Y, prove that Ext¹_B(X,Y) → Ext¹_A(X,Y) is injective. For a middle term E the action of L induces a B-map (L/L²) ⊗_B X → Y, sending ℓ ⊗ x to ℓ times any lift of x. Prove linearity in the extension and exactness at Ext¹_A of the sequence

    0 → Ext¹_B(X,Y) → Ext¹_A(X,Y) → Hom_B((L/L²) ⊗_B X,Y).

Compute the last image by evaluating the extra zero paths on the off-diagonal blocks. It measures the change in dimension. Make no surjectivity assumption. Check the extra sequence in §4.8 by taking X = P/S and Y = rad P.

**Gentle extension bases.** For gentle presentations over an algebraically closed field, identify a basis of Ext¹(X,Y) when each endpoint is a string or a quasi-simple band. Give the sequence 0 → Y → E → X → 0 for each class. Enumerate occurrences up to simultaneous reversal and period translation, retaining distinct positions within one period.

- For strings include every admissible join from X to Y by one arrow, orienting each word to make the join. The middle term is the joined string. For overlaps take a common segment which is a coordinate submodule in X and a coordinate quotient in Y. Each adjacent exterior arrow points into the segment in X and out of it in Y. Require at least one exterior letter on each side across the two words, and both recombinations to be strings. Include point overlaps. Exchange the right tails to obtain the two middle strings. On the common positions use a diagonal and a signed difference, and off them the corresponding inclusions and projections.
- For a band use its doubly infinite periodic word at the cut. In the mixed case splice one full traversal into the string at the overlap, keeping every turn already present in the string. In the two-band case join the two cut periods. Follow [CPS, Theorems B–D] for short and multi-period overlaps in both orientations. Compute the scalar by transporting the gluing maps and the sign of the difference map around the resulting cycle. If the cycle is d repeated m times with total scalar c, compute the module on primitive d using the companion operator of tᵐ−c. Prove this by grouping positions modulo one period. Decompose by primary factors with multiplicities, including inseparable powers.
- For isomorphic quasi-simple bands use the finite admissible overlaps together with the r = 1 sequence of §4.7 in place of the full periodic match. Verify exactness, independence and spanning in the off-diagonal model. For the basis proof reduce the equations of each quadratic zero relation to paired entries or forced zeros. Track changes of splitting along the matched segments. Show the surviving coordinates are precisely the joins, exchanges and full-cycle class above. Compare each resulting middle term with §4.1.

*Needs:* §§2.1–2.2, 3.1, 4.1–4.2 and 4.7–4.8, ArtinAlgebras §§3.1 and 4.1–4.2.

The matrix and inflation descriptions are deductions above. The gentle specialization uses [CPS, Definition 3.1 and Theorems A–E] with the primary decomposition of §3.1 for repeated periods.

### 4.11 Rigidity

For a finite direct sum M of the classified indecomposables, prove that M is rigid exactly when Ext¹_A(Y,X) vanishes for every ordered pair of summands X,Y, including equal summands. Projective Y contributes zero. For nonprojective Y compute Hom_A(X,τY) by §4.2 and test whether every basis map factors through an injective by §4.10. Include the exceptional translate rad P of §4.8. Deduce from the nonsplit self-extension in §4.7 that no indecomposable band is rigid.

*Needs:* §§4.1–4.2, 4.7–4.8 and 4.10, together with ArtinAlgebras §4.2.

Apply additivity of Ext¹ and the stable duality formula of ArtinAlgebras §4.2.

### 4.12 Brick finiteness

Over an algebraically closed field prove that an elementary special biserial A has only finitely many bricks up to isomorphism exactly when no band module is a brick. Prove first that a brick band gives infinitely many pairwise nonisomorphic bricks by varying its nonzero parameter. Conversely prove the long-string argument of [STV, Lemma 5.2 and proof of Theorem 5.1] on B = A/L. Find a repeated turn cutting out a primitive band, and show that in the absence of brick bands a proper self-map of the band yields a proper self-overlap of the long string. Bound the remaining words by finiteness of the alphabet and the lengths of surviving directed paths. Add the finite exceptional list over A.

**Arbitrary fields.** Deduce the same criterion for elementary A over any field 𝕜. By §4.5 the existence of a brick on a primitive band depends only on the absence of admissible open self-overlaps. Take exponent one and vary the monic irreducible f with f(0) ≠ 0. Given a finite list, a factor of 1 + t ∏ f lies outside it, and inversion identifies at most two parameters for a fixed band. Conversely, pass to the algebraic closure for the string quotient. The forbidden paths and admissible overlaps are unchanged, so the absence of brick bands persists and the algebraically closed case bounds the brick strings. Distinct string words up to reversal stay distinct and their brick test is unchanged by §4.5. Restore the finite exceptional list over A.

*Needs:* §§2.2, 3.1, 4.1–4.2 and 4.5.

Sources: [STV, Lemma 5.2 and proof of Theorem 5.1] for the word argument over an algebraically closed field. The arbitrary-field consequence follows from §4.5.

## Layer 5: Crawley-Boevey–Vila Freyer structure of biserial algebras

### 5.1 Bisected presentations

Let 𝕜 be algebraically closed and A basic finite-dimensional. A **bisection** consists of signs σ,τ : Q₁ → {+1,−1}, with σ distinguishing arrows of common source and τ distinguishing arrows of common target. A length-two path ax is good when σ(a)=τ(x), and bad otherwise; longer paths are good when all adjacent pairs are good.

A bisected presentation has two surjective maps p,q : 𝕜Q → A, with the same vertex idempotents, arrows mapping into rad A, and q(a)p(x)=0 for every bad ax. Choose Q to be the ordinary quiver, so both kernels are admissible. Prove that A is biserial if and only if it has such a presentation. The use of two lift systems is essential: demanding p=q would impose the special-biserial zero-product condition.

The prototypes are `Bisection`, `BisectedPresentation` and `isBiserial_iff_bisected`.

Source: [VFCB98, unnumbered main Theorem].

### 5.2 The presentation by relations

For each bad ax choose dₐₓ to be zero or a nonzero scalar multiple of a path parallel to a such that dₐₓx is good and the last arrow of the replacement path is different from a. Impose the coefficient compatibility: if dₐₓ=φb and dᵦᵧ=ψa are one-arrow replacements, then φψ≠1. Prove that every admissible ideal containing the relations (a−dₐₓ)x gives a biserial algebra, and that every basic biserial algebra admits a presentation of this form. These displayed relations need not generate the whole admissible ideal; additional relations and a nilpotence bound remain part of the presentation.

For the forward implication, construct the bisected presentation of Layer 5.1 explicitly. Take p to be the quotient map and set q(a)=p(a−dₐₓ) for the unique bad predecessor x of a, or q(a)=p(a) if there is none. Modulo J², replacements of length at least two disappear. The remaining arrow changes are triangular with diagonal one, or two-arrow blocks with determinant 1−φψ. Thus q induces an invertible map on J/J²; together with its unchanged vertex idempotents and radical nilpotence this proves surjectivity and admissibility of its kernel. The prescribed relations give q(a)p(x)=0, so Layer 5.1 proves biseriality even when I has additional relations.

Show how the zero replacement data recover the special-biserial condition. Keep this theorem as a classification of presentations, not a canonical, redundancy-free parametrization of isomorphism classes of all biserial algebras.

Source: [VFCB98, Corollary 3].

*Needs:* Layers 0.1 and 2.1; ordinary quivers, radicals and the intrinsic two-sided biserial predicate. The proof does not depend on string/band classification or tameness.

## Layer 6: tameness from strings, bands and socle quotients

### 6.1 From bands to tame families

Over algebraically closed 𝕜, turn the constructors of Layer 4 into the families of Layer 0.2. At fixed total dimension there are finitely many relevant string words, primitive band words and band sizes. Strings and the extra projective-injectives give finite exceptions; the band parameter λ varies in 𝕜×. Construct the polynomial/rational matrices, verify the relations identically in the parameter and account for the excluded value zero. Conclude that special biserial, string and gentle algebras are tame (`isTame_of_special`). This construction is an input to Layer 6.2.

Source: [WW85], with the explicit family construction obtained by specializing the band constructors in [BR87, §3, pp.160–161] and [CB18, §1].

### 6.2 Socle quotients of self-injective algebras

For a finite-dimensional self-injective algebra A over any field, prove that every indecomposable nonprojective module is annihilated by soc A. Indeed, if soc A acts nontrivially on M, there is a map from an indecomposable projective P to M nonzero on soc P. The socle of P is simple and essential, so the map is injective; self-injectivity splits it, making an indecomposable M projective.

Over algebraically closed 𝕜, conclude that A is tame if and only if A/soc A is tame. One direction is passage to a quotient; the other inflates the quotient's tame families and adds the finitely many indecomposable projectives as exceptions. Thus self-injective algebras with isomorphic socle quotients have the same tameness status.

For an elementary self-injective special biserial presentation, write soc A = ⨁ᵢ soc(Aeᵢ). Layer 2.2 kills precisely the summands belonging to nonuniserial projectives in forming A/L. At each remaining vertex i, the uniserial projective has a unique longest nonzero path starting at i. Indeed there is at most one first arrow and each arrow has at most one nonzero continuation. This path spans soc(Aeᵢ) and survives in A/L. Kill these paths in the string presentation of A/L to obtain A/soc A. Delete an arrow killed by a path of length one. A simple projective-injective contributes its length-zero path eᵢ, so delete that isolated vertex as well. The remaining monomial ideal is admissible and the bounds on arrows and continuations still hold. This gives a string presentation, allowing the empty quiver for the zero algebra. For the Morita convention of Layer 0, carry out the path construction on the elementary representative.

For example, in 𝕜[x]/(x³) the binomial ideal L is zero and the full socle quotient kills x². For 𝕜[x]/(x²) it deletes the loop, and for 𝕜 it deletes the vertex. Layer 10 uses the full socle quotient for explicit module families.

Source: [ES20, introduction, §2 and the proof of Proposition 6.2(v)] for the socle-quotient comparison and its application. The argument above uses projective-injective modules and tame families directly.

*Needs:* Layers 0.1–0.2, 2.2 and 4; simple essential socles of indecomposable projective-injectives, quotient inflation and polynomial families. No deformation-transfer or tame–wild theorem is an input.

### 6.3 Almost-split sequences through the full socle quotient

Let A be any finite-dimensional self-injective algebra over a field and put B = A/soc A. Prove that every almost-split sequence over B inflates to one over A. First prove `isAlmostSplit_map_of_projective_injective`. For an additive fully faithful functor between finite module categories carrying the given sequence to a short exact sequence, assume every indecomposable in the target outside the essential image is projective-injective. Full faithfulness handles maps within the image and reflects nonsplitting. For every other indecomposable lift maps from it across the epimorphism and extend maps to it across the monomorphism. Use §6.2 to apply this to inflation.

For each nonsimple indecomposable projective P put S = soc P and U = rad P. Prove (soc A)P = S and identify the nonzero indecomposable projectives of B with the P/S, by reducing a decomposition of the regular module. Adjoin exactly the sequences

    0 → U → P ⊕ U/S → P/S → 0
         u ↦ (u,u+S)    (v,w) ↦ (v+S) − w.

Prove `isAlmostSplit_projectiveInjectiveMesh` for any nonsimple indecomposable projective-injective, by the lifting argument of §4.8 using its simple essential socle. Identify the complex with `serialMesh P` through the image of U in P/S. Deduce exhaustiveness and uniqueness since all nonprojective indecomposables come from B. A simple projective disappears, and U/S is zero for length two. No uniseriality or bound on the number of summands of U/S is required.

*Needs:* §§1.4, 4.8 and 6.2, ArtinAlgebras §§0.3, 3.3 and 4.3.

**Checks.** For 𝕜[x]/(x³) inflation gives the sequence ending at length one and the extra sequence ends at length two. For a semisimple algebra both lists are empty. This transfer is a deduction from §6.2 and projective-injective factorisation.

## Layer 7: Brauer graph and Brauer tree algebras

### 7.1 Combinatorial data and relations

Represent a Brauer graph by a finite set of half-edges, a fixed-point-free involution pairing the two halves of each edge, and a permutation whose cycles give the vertices and their cyclic orderings. Assign a positive integer multiplicity to every vertex. There are no isolated vertices. This encoding distinguishes the two incidences of a loop and allows multiple edges.

Construct Q with one vertex for each graph edge and one successor arrow for each nontruncated half-edge. A graph vertex is truncated when its valency and multiplicity are both one. For each nontruncated incidence at edge e, let Cₕ be its successor cycle starting at e. Impose:

1. Cₕᵐ⁽ᵛ⁾ = Cₕ′ᵐ⁽ᵛ′⁾ when the two incidences of e are both nontruncated;
2. each powered cycle followed by its first successor arrow is zero;
3. every length-two path which is not part of an allowed successor cycle is zero, allowing the repeated loop at a valency-one vertex of multiplicity greater than one.

For the connected graph consisting of a single edge with both endpoints truncated, set the algebra to 𝕜[x]/(x²). Prove finite dimensionality, construct a path basis, identify the projectives and their two branches, and construct a nondegenerate associative symmetric bilinear form. Thus every Brauer graph algebra is elementary symmetric special biserial over any field.

Sources: [S18, §§2.1–2.6, Theorems 2.6 and 2.8]; [S15, §2.2].

### 7.2 Reconstruction and finite type

Over algebraically closed 𝕜, prove that every connected nonsemisimple basic symmetric special biserial algebra is isomorphic to a Brauer graph algebra, reconstructing multiplicities and cyclic orders from its projective paths. Extend to products by adjoining semisimple 𝕜-factors explicitly. This is a characterization of the algebra class; a marked graph reconstruction is separate from any uniqueness claim about all presentations.

A Brauer tree is a connected Brauer graph whose underlying graph is a tree and with at most one vertex of multiplicity greater than one. Prove that a connected Brauer graph algebra is representation-finite exactly when its graph is a Brauer tree. In the forward implication construct a band from a graph cycle or from a path between two distinct vertices of multiplicity greater than one. In the reverse implication rule out bands, and use Layer 4. Recover the Nakayama Brauer stars of Layer 1.3 and the multiplicity-one Brauer lines supplied by [ZigzagPreprojective Layers 1–2](../../ZigzagPreprojective/README.md#layer-1-strict-ordinary-and-skew-zigzag-algebras).

Sources: [S15, Theorem 1.1]; [S18, Theorem 1.8 and Corollary 2.9]; [SW83] for the underlying finite-type criterion. Tameness of all Brauer graph algebras follows from Layer 6.1.

*Needs:* Layers 2, 4 and 6.1; finite permutations, symmetric bilinear forms and path quotients. The construction in 7.1 is independent of algebraic closure. ZigzagPreprojective Layers 1–2 supply the strict type-A zigzag algebras, bases and symmetric traces for the Brauer-line comparison.

### 7.3 Cartan matrices and brick finiteness

Let G be a connected Brauer graph with at least one edge. Work over any field. Write N for the integer matrix whose entry Nᵥₑ counts the half-edges of e at v, including two for a loop. Identify the integral Cartan matrix C, with entry [Pⱼ ∶ Sᵢ] in row i and column j, by proving

    C = Nᵀ diag(mᵥ) N.

Use the proper positive-length prefixes of the powered successor cycle at each incidence. Relative to the full cycle count this removes one return per incidence, including the trivial contribution removed at a truncated end. Restore the idempotent and the common socle exactly once per edge. Check C = (2) for the exceptional single edge. Compare with `TauCeti.cartanMatrix` and with `weightedIncidenceGram`.

Prove that the following are equivalent.

1. The Brauer graph algebra has only finitely many bricks up to isomorphism.
2. G is a tree or has exactly one cycle and that cycle has odd length.
3. C is nonsingular over ℚ.

A loop counts as a cycle of length one and parallel edges give a cycle of length two. For products apply the criterion componentwise. Apply the auxiliary matrix lemma `incidenceGram_ker` to the positive weights to obtain ker C = ker N over ℚ. A row dependence of N places opposite values at the ends of each edge. Its space has dimension one for a connected bipartite graph and zero otherwise. Counting edges proves 2 ⇔ 3.

**Band argument.** Use §4.12. Read the alternating maximal direct and inverse runs of a band as passages around graph vertices. Each turn is at a graph edge, alternating top and socle positions. If an edge occurs in both parities, the top projection followed by a nonzero map into the socle gives a nonunit endomorphism. Otherwise the turns form an even closed walk with no immediate reversal. Prove this with the two incidences at a turn, since a run starting and ending at the same edge already repeats that edge in opposite parities. A tree has no such walk. On a graph with one odd cycle it must wind around that cycle an even number of times, again repeating an edge in opposite parities.

Conversely construct a brick band from an even simple cycle, or, in the absence of an even cycle, from two odd cycles joined by a shortest path, possibly of length zero. Indeed two distinct simple cycles meeting in more than one vertex contain three internally disjoint paths with the same two endpoints, two of which have the same parity and give an even cycle. In the first case traverse the cycle once. In the second traverse each cycle once and the connector in both directions. Alternate top and socle at the successive edges and use the shortest positive successor arc from each top incidence to its neighbouring socle incidence. Check admissibility in the string quotient and primitivity, using an edge traversed once. Distinct turn parities have disjoint labels.

Verify the open-overlap test of §4.5 in both orientations. On a simple even cycle each successor arrow occurs at most once. For two odd cycles sharing a vertex, pair their four incidences there so the two directed arcs are disjoint or one lies strictly inside the other. In the latter case neither common segment is simultaneously a quotient occurrence and a submodule occurrence in the required order. For a nonempty connector, the two passages agree up to reversal along its interior. At each end the arcs at the fork have a common start or a common finish and one extends farther. Check that the lifting conditions allow at most one direction for a map between the two passages there. Choose the traversal of each odd cycle independently so these directions disagree at the two ends of the matched segment. Include a connector of one edge and cycles of length one. This produces a band with no admissible open self-overlap. Take exponent one and use the field-independent word criterion.

**Trees.** For a Brauer tree with e edges and exceptional multiplicity m (take m = 1 if all weights are one), delete any row of N and prove the resulting determinant is ±1 by leaf removal. With these minors known, apply Cauchy–Binet to obtain det C = me+1. The auxiliary statement `incidenceGram_det_tree` covers this second step and takes the minor identities as hypotheses.

*Needs:* §§2.2, 4.1–4.2, 4.5, 4.12 and 7.1–7.2, QuiverRepresentations §3.3, Tau Ceti Cartan multiplicities and Mathlib determinants and matrix rank.

**Checks.** A tree with two multiplicities greater than one is brick-finite and representation-infinite. A single loop of weight one has C = (4) and the same two finiteness properties. Two parallel edges of weights one at both ends give a singular matrix and a brick band. In the cyclic-defect application det C = |D| can vanish in the coefficient field.

Use [STV, Lemmas 6.2 and 6.4 and the proof of Theorem 6.1] for the band argument over an algebraically closed field. The passage to any field follows from §§4.5 and 4.12. The Cartan comparison follows from the path basis and the incidence calculation.

## Layer 8: gentle algebras, trivial extensions and cuts

For A finite-dimensional use the native `TrivSqZeroExt` construction for T(A) = A ⋉ D(A), with multiplication (a,f)(b,g) = (ab, ag+fb) and D(A)=Hom𝕜(A,𝕜). Construct its symmetric form. For a gentle presentation, form the graph Γ_A from maximal nonzero paths of positive length. Prove that each quiver vertex has at most two occurrences among these paths. At a vertex with one occurrence add one formal trivial path; at an isolated vertex add two distinct formal trivial paths. Every quiver vertex now occurs exactly twice, counted with multiplicity. Occurrences, rather than distinct quiver vertices, determine the incidences. Ordering occurrences along each path defines the cyclic orders after adjoining the return arrow.

Prove over algebraically closed 𝕜 that T(A) is the Brauer graph algebra of Γ_A with multiplicity identically one. Specify the algebra isomorphism on old arrows, return arrows and dual path functionals. More generally, over the same algebraically closed field and for elementary finite-dimensional A, prove A gentle if and only if T(A) is special biserial.

An admissible cut of a multiplicity-one Brauer graph algebra chooses one arrow from each nontruncated successor cycle, counted up to cyclic rotation. Quotient by the chosen arrows. Prove the result A_cut is gentle and T(A_cut) ≅ B. Include the exceptional single-edge algebra explicitly: cutting its loop gives 𝕜. Conversely, every gentle A is obtained this way from T(A). Different cuts may give different gentle algebras; the theorem does not assert uniqueness of the cut.

The multiplicity-one hypothesis is part of the cut theorem. Brauer graph algebras with higher multiplicities are not silently included in this correspondence.

Sources: [S15, Theorems 1.2–1.3]; [S18, Theorems 3.3, 3.7 and 3.13]; [PS91] for the trivial-extension criterion.

*Needs:* Layers 2.1 and 7.1; dual bimodules, trivial extensions and explicit path bases. Mathlib supplies `TrivSqZeroExt`; this layer supplies the dual-bimodule instance, symmetric form and specialized graph comparison.

## Layer 9: clannish algebras

### 9.1 Presentation and four types of word

Use classical clannish presentations over an arbitrary field, including the field with two elements. A finite quiver has a specified set of special loops ε, relations ε²=ε, and zero-path relations of length at least two. Zero paths do not start or end in a special loop and do not contain two consecutive copies of the same special loop. There are at most two arrows in and out at a vertex. Each ordinary arrow has at most one allowed successor and predecessor. Require the algebra quotient to be finite-dimensional. When there are no special loops, this recovers string algebras.

The displayed ideal is not admissible in the original path algebra: ε²−ε has a linear term. Keep the special-loop presentation as its own carrier and construct any elementary basic representative separately. Do not treat ε as an ordinary radical arrow.

Define end-admissible words with formal special-loop letters, their inverses, and rotation/inversion symmetries. Divide them into asymmetric strings, symmetric strings, asymmetric bands and symmetric bands. Construct the associated bimodule M_w, free of finite rank on the parameter-ring side, and use the following parameter rings in the split classical case:

| Word type | Parameter algebra |
| --- | --- |
| Asymmetric string | 𝕜 |
| Symmetric string | 𝕜[z]/(z²−z) |
| Asymmetric band | 𝕜[t,t⁻¹] |
| Symmetric band | the free product over 𝕜 of two copies of 𝕜[z]/(z²−z) |

The last row is a genuine two-idempotent problem; it is not replaced by a single scalar Jordan parameter. Classify its finite-dimensional indecomposables as an input to the final family theorem, including exceptional parameter values and characteristic two.

### 9.2 Classification and tame families

For each word w and indecomposable finite-dimensional parameter module V, construct M_w ⊗ V. Prove these give all indecomposable modules and prove the precise uniqueness up to the word symmetries and their induced parameter-module equivalences. Extend the filtration extraction, splitting and reconstruction argument of Layer 3 to the symmetric cases over fields with at least three elements. Supply Hansper's direct word construction and reduction to bundles of semichains to obtain the arbitrary-field classification, including 𝔽₂, and compare the two lists where both constructions apply. For algebraically closed 𝕜, construct finitely many one-parameter families at every fixed total dimension and conclude tameness of finite-dimensional classical clannish algebras.

Sources: [CB88], [CB89]; [H21, §1.2.2, Theorems 5.50 and 6.10] for the arbitrary-field classification; [BTCB24, Main Theorem and §§2.8–2.11 of arXiv v3] for the parameter-ring/bimodule construction. To apply the latter source's nonsingular quadratic formulation to ε²=ε, choose μ∉{0,1} and replace ε by ε−μ. Its quadratic has nonzero constant term and distinct roots, including in characteristic two. The inverse translation must be included in the comparison. This shifted-loop proof does not cover 𝔽₂; use the direct construction there. A semilinear or nonsplit quadratic generalization is outside the committed scope.

*Needs:* Layers 0.2, 2.1 and 3; free products of the two split quadratic algebras and their module classification. Layer 9 owns the special-loop word carrier and symmetric parameter problems.

## Layer 10: cyclic defect and explicit dihedral algebras

Work over an algebraically closed field of characteristic p. Use the existing block and defect-group objects for a block B of the group algebra 𝕜G of a finite group G.

1. **Cyclic defect.** If B has a nontrivial cyclic defect group D, construct its Brauer tree and prove its basic algebra is the associated Brauer tree algebra. The number e of edges is the number of simple B-modules and the exceptional multiplicity is (|D|−1)/e. Recover the projective radical branches and the representation-finiteness of B. Apply §7.3 and transport composition multiplicities under Morita equivalence to obtain the integral Cartan determinant |D|. A defect-zero block is a matrix algebra and is handled separately. Sources: [D66, Theorem 1] for the character/tree data; [J69] for module structure, with [Ku68] treating projectives in the cyclic-Sylow setting; [Zim, §3.1, Theorem 3.2] for the synthesis.

   *Needs:* §§7.1–7.3, ModularCharactersAndBlocks Layers 4, 6 and 7.

2. **Concrete group algebras.** For a cyclic group C of order pʳ, prove 𝕜C ≅ 𝕜[x]/(x^(pʳ)), with x=g−1, and recover all indecomposables from Layer 1. In characteristic two, for a dihedral group D of order 2ʳ, r≥3, put q=2ʳ⁻² and prove

       𝕜D ≅ 𝕜⟨x,y⟩/(x², y², (xy)ᑫ−(yx)ᑫ).

   Here x=s−1 and y=t−1 for two generating reflections. Prove surjectivity and dimension 4q=2ʳ; the alternating words of lengths 1,…,2q−1, together with 1 and one common length-2q word, give a basis. This explicit algebra is symmetric special biserial. Its exceptional nonuniserial projective is the regular module; the remaining indecomposables come from the string quotient killing its socle. For the Klein four group the same presentation with q=1 gives two commuting square-zero generators. Layer 6.1 supplies tame families for 𝕜D in both cases. Source: [R75], with the displayed presentation verified directly from the group relations.

3. **Explicit algebras of dihedral type.** Construct the bound-quiver algebras Λ(r,s,b), Γ(r,s,t) and Ω(m₁,m₂,m₃) from the quivers and relations in [ES20, Examples 8.2–8.4], reversing the order of written path products to match our convention. The weights r,s,t,mᵢ are positive integers and the border parameter b lies in 𝕜. For Λ with r=1, first eliminate the loop α by substituting (βηγ)ˢ in traversal order. The two zero relations containing α then follow from βγ=0 and the other cycle relation. Use the resulting admissible presentation.

   Prove symmetry of the three presentations by the coefficient trace on the common socle cycle at each vertex. For the undeformed algebras Λ(r,s,0), Γ(r,s,t) and Ω(m₁,m₂,m₃), verify the special-biserial conditions after any loop elimination. In Λ(r,s,b) the border-loop square is b times the socle cycle at vertex 2. Prove that killing the full socle in Λ(r,s,b) gives the same monomial presentation as in Λ(r,s,0): kill the weighted cycles from the binomial relations and make the border-loop square zero. In Γ and Ω compute the full socle quotient by killing the two weighted cycles at each vertex and retaining the zero-path relations. See [ES20, Propositions 5.2(i)–(ii) and 6.2(ii), (iii), (v)] for the path bases, symmetrizing form and socle calculation.

   Apply Layers 4 and 6 to the string quotients, inflate their strings and bands, and add the indecomposable projectives to construct the tame families. Retain b in the algebra and its projectives. For the Layer 5 check in Λ, use the same bisection as for Λ(r,s,0). When b≠0, the border-loop square has the only nonzero bad-path replacement. Replace the second η in traversal order by b times the path obtained from (ηγβ)ˢ by deleting its first η.

   Apply §6.3 to compute every almost-split sequence of the three families from their full socle quotients. In Λ(r,s,b) the inflated sequences come from the same quotient for every b. Construct the extra sequences with the actual projectives and maps for that b. For Λ(1,1,b), check that the loop elimination leaves three arrows on two vertices. The algebra has dimension ten, and the full socle quotient has dimension eight for every b.

   The symmetry proofs, full socle quotients and tame-family constructions above apply to all three displayed families of algebras. Given a 𝕜-linear Morita equivalence from any one of these presentations or the corresponding dihedral group algebra in item 2 to a block, transport the explicit families using Layer 0.2.

   *Needs:* §§0.2, 5.2, 6.1–6.3 and Layer 4.

**Block-theoretic context.** In characteristic two, a block with dihedral defect group or Klein four defect group has tame infinite representation type by [AKO, Part IV, §5.2, Theorem 5.12, opening assertion and (b)]. The theorem compares the block with the algebra of its own defect group. For dihedral defect and at least two simples, [ES20, §8, condition (4), Theorems 8.1 and 8.5] identify the basic algebra with a presentation in item 3, using Erdmann's recognition and classification [E90]. The strict-dihedral recognition uses tameness and has two or three simples. For a single simple with dihedral or Klein four defect, the Morita equivalence to the defect-group algebra is recorded in [M22, Theorem 2.1(1A) and the following discussion of Klein four defect]. These results explain how the examples arise. The construction in item 3 takes the explicit algebra or given Morita equivalence as input.

*Needs:* Layers 0.2, 1 and 4–7 for classification and families, and ModularCharactersAndBlocks Layers 4, 6 and 7 for the cyclic-defect target. The group-algebra and bound-quiver constructions use the displayed presentations.

## Layer 11: homotopy words and derived tameness of gentle algebras

### 11.1 Perfect complexes and homotopy words

Construct homotopy strings from nonzero paths of positive length and their formal inverses. Consecutive direct letters have zero composite; for consecutive inverse letters, the underlying paths composed in reversed traversal order also have zero composite. At a change of direction the meeting terminal or initial arrows are distinct. Include a trivial word at each vertex. Attach an integer degree to one position and propagate degrees: a direct path p : i → j lowers the position degree by one, so right multiplication by p gives the degree-+1 differential Pⱼ → Pᵢ on left projectives. An inverse letter raises it. Construct the differential matrices, prove d²=0, and prove minimality by radical containment.

A homotopy band is a primitive cyclic homotopy word whose degree returns to its starting value, together with a finite-dimensional indecomposable invertible parameter operator. Construct the band complex by gluing one period with this operator. Define word equivalence including inverse reversal, cyclic reindexing, their induced degree changes and inversion of the parameter action. Keep global cohomological shift as part of the datum.

For a gentle algebra over algebraically closed 𝕜, prove every indecomposable of Kᵇ(proj A) is a homotopy-string or homotopy-band complex, with exactly these identifications and no overlap between the two kinds. Give the constructors as actual cochain complexes and the classification in the native homotopy category. Sources: [BM03]; [BD17, Definitions 6.5 and 6.8 and Theorem 6.11]. The field assumption here matches the cited derived-classification sources.

### 11.2 The whole bounded derived category

Construct the equivalence Dᵇ(mod A) ≃ K⁻,ᵇ(proj A) and minimal projective representatives for finite-dimensional A. Extend homotopy strings to one-sided and two-sided infinite words which have finitely many positions in each degree and define complexes bounded above. Characterize bounded cohomology: the infinite tails must eventually follow the periodic sequences determined by cycles of zero relations, with the orientation/degree rule of 11.1. Construct these complexes and prove their isomorphism criteria.

Prove the full Dᵇ classification by adjoining precisely these nonperfect infinite-string complexes to the finite strings and bands. An implementation may instead use the equivalent finite truncation plus periodic-tail data, but must construct the comparison, not discard nonperfect objects. In finite global dimension the infinite-tail part is empty.

Mandatory check: A=𝕜[x]/(x²) is gentle, and its simple module has the minimal resolution ⋯ → A → A → A → 𝕜 → 0 with every projective differential multiplication by x. The simple lies in Dᵇ(mod A) and is not perfect. Sources: [BD17, Theorems 6.12 and 6.20]; [BM03] for the bounded-derived classification.

### 11.3 Derived tameness

Use the rational-family definition of derived tameness via bounded minimal projective complexes [BDF09, Definition 1.1]. Fix representatives P₁,…,Pₙ of indecomposable projectives. A rank vector is a finitely supported function (degree, i) ↦ multiplicity of Pᵢ. A rational family is a bounded minimal complex of finitely generated projective modules over A ⊗ 𝕜[t,f(t)⁻¹]; its differentials have image in J times the next term. Specialization tensors with 𝕜[t,f(t)⁻¹]/(t−λ)ʳ, for f(λ)≠0 and r≥1.

Construct a parametrizing set with finitely many families of each rank vector, covering all indecomposable bounded minimal projective complexes apart from finitely many classes per rank vector. At a fixed rank vector, there are finitely many homotopy-string words and primitive homotopy-band patterns. The strings are the finite exceptions; band matrices supply the rational families. Prove that every finite-dimensional gentle algebra over an algebraically closed field is derived tame. No finite-global-dimension assumption is added. The full Dᵇ classification in 11.2 is a separate deliverable, so this family convention does not identify Dᵇ with its perfect subcategory.

Sources: [PS91] for the original derived-tame result, [BM03] for the explicit classification, [BDF09, Definition 1.1 and Theorem 2.7] for this precise family convention.

*Needs:* Layers 0.1, 2.1 and the linear-relation/matrix-problem method of Layer 3; native cochain complexes, homotopy and derived categories, projective resolutions, and the comparison K⁻,ᵇ(proj A) ≃ Dᵇ(mod A). Layer 11 owns homotopy words and the rational-family predicates; it does not depend on surface models or a general derived tame–wild dichotomy.

## Worked comparisons and acceptance examples

| Example | Required conclusion or distinction |
| --- | --- |
| 𝕜(1 → 2 → 3) | Nakayama and gentle; Kupisch series (3,2,1); six indecomposables |
| 𝕜(1 → 2 ← 3) | Gentle and representation-finite, but not Nakayama: the two-sided condition fails |
| 𝕜[x]/(x³) | Symmetric Nakayama and a one-edge Brauer tree algebra with multiplicities (2,1); not gentle |
| 𝕜[x]/(x²) | Gentle, symmetric Nakayama and the exceptional one-edge Brauer graph algebra; the simple is nonperfect |
| ℍ[t]/(t³) over ℝ; ℤ/p³ | Serial and representation-finite without elementary-algebra or base-field hypotheses |
| Kronecker quiver | Gentle and representation-infinite; bands over arbitrary fields require irreducible polynomials |
| 𝕜⟨x,y⟩/(x²,y²,xy−yx) | Special biserial with a nonuniserial projective-injective; the string quotient is radical-square-zero on two loops |
| A Brauer graph whose underlying graph is a tree, with two vertices of multiplicity greater than one | Representation-infinite; exhibit a band |
| A graph loop or two parallel graph edges | Half-edge occurrences and cyclic ordering survive in the quiver; no simple-graph encoding |
| T(𝕜(1 → 2 → 3)) | Multiplicity-one Brauer star with three edges; dimension 12 |
| Two special idempotent loops in the parameter problem | Symmetric-band parameter modules must be treated; this parameter algebra itself is infinite-dimensional |
| A loop ε at 1 and an arrow 1 → 2, with ε²=ε | A five-dimensional clannish algebra; splitting ε and e₁−ε gives the quiver 1₊ → 2 ← 1₋, including over 𝔽₂ |
| 𝕜D₈ in characteristic two | Dimension eight, a special-biserial presentation, and a genuine band family |

**Branching and direction.** On the outward star 0 → 1, 0 → 2, 0 → 3 take the full tree X and its restriction Y to vertices 0,1,2, extended by zero. The common fork gives Hom(X,Y) ≅ 𝕜 by projection. Hom(Y,X) = 0 since the third outgoing arrow fails to lift. On the full tree the identity overlap has valency three.

**Repeated labels.** For the two Kronecker arrows a,b from 1 to 2, take the line labelled a b⁻¹. There are two independent maps to the simple at 1, indexed by its two occurrences. The sequence ending at that simple has two isomorphic middle summands, each this line module. Its kernel has dimension vector (3,2).

**Boundary and parameter checks.** For 1 → 2 obtain 0 → S₂ → P₁ → S₁ → 0. For the real Kronecker band with f = t²+1 and r = 1 obtain 0 → X₁ → X₂ → X₁ → 0 with dimension vectors (2,2), (4,4), (2,2). For an arrowless quiver there are no almost-split sequences.

**Sharp bound.** Take 1 → 2 → 4 and 1 → 3 → 4 with the two composites equal. Then P₁ has dimension vector (1,1,1,1) and socle S₄. The extra sequence has first term of dimension vector (0,1,1,1), middle term P₁ ⊕ S₂ ⊕ S₃ and last term of dimension vector (1,1,1,0). Killing the common composite makes the last term projective. This explains why the third summand cannot be recovered by inflating a quotient sequence.

**Inflation and rigidity.** In the diamond above X = P₁/S₄ is projective over B. Thus Ext¹_B(X,rad P₁) vanishes, while the additional sequence gives a nonzero class over A detected by the common path. For the oriented two-cycle with radical square zero each simple is rigid and τ exchanges the simples. For the oriented two-cycle with all length-three paths zero, let X and Y be the length-two quotients of P₁ and P₂ respectively. Then τX ≅ Y. The map from X onto the socle of Y spans Hom(X,Y) and factors through the injective P₂. Thus the quotient in §4.10 vanishes and X is rigid.

**Syzygies and valuations.** For 𝕜[x]/(xᴺ) with 1 ≤ r < N, the cyclic module of length r has syzygy of length N−r, hence period two unless 2r = N, when the period is one. In the real Kronecker example the arrows joining X₁ and X₂ have valuation (1,1) and real dimension two in each direction. The two isomorphic summands for the Kronecker simple instead give valuation (2,2) over the ground field.

**Gentle extensions.** The one-arrow sequence above is the join class. For 1 → 2 ← 3 take the full interval as X and S₂ as Y. The point overlap at 2 gives the middle term P₁ ⊕ P₃, with the two inclusions of S₂ taken with opposite signs. At a repeated period in characteristic p check that tᵖ−1 = (t−1)ᵖ gives a single primary block of length p.

## Scope and ownership

Layer 1 owns the Kupisch and coKupisch computations, the two path counts, the almost-split sequences and valued quiver of a two-sided Artinian serial ring, the homological comparison with the elementary model and the characterisations by simple modules and lengths. It proves existence directly in mod R. The Artin-algebra translate theorem identifies the endpoints with the usual translates when it applies.

Layer 4 owns the winding-tree and graph-map constructions over monomial presentations and the explicit computations for elementary special biserial algebras. The gentle extension bases use algebraically closed fields. For brick finiteness §4.12 deduces the arbitrary-field criterion from the algebraically closed case. The component description and infinite radical calculation are confined to band tubes. Generalised windings beyond trees and primitive cycles, arbitrary coefficient-tree representations without the winding conditions, global component classification and almost-split theory for general monomial algebras are outside scope.

This is a sub-roadmap of RepresentationTheory. It owns the serial/biserial predicates, finite-dimensional tame-family interface, word and filtration constructions, the special-biserial classification and homomorphism description, the clannish classification, Brauer graph constructors, the socle-quotient criterion for self-injective algebras, and the gentle derived classification. A string/band classification of all biserial algebras is not asserted.

The general theories of projective covers, Krull–Schmidt decomposition, Auslander–Reiten duality, Morita equivalence, quiver representations, blocks and defect groups remain with their existing owners. No blanket reimplementation of those theories is intended. The defect-group representation-type theorem and recognition of dihedral-defect blocks are background. General biserial tameness, deformation-transfer theorems and the tame–wild dichotomy are outside this roadmap, as are global classifications of Auslander–Reiten components, derived-equivalence classification of Brauer trees or graphs, surface models, skew-gentle and semilinear clannish algebras, and infinite-dimensional string-module classification. Classical clannish algebras themselves are included; “clannish” is not silently replaced by “gentle.”

Existing special cases are comparison targets: [StablePeriodicCurved §8.2](../../StablePeriodicCurved/README.md) already specifies truncated-polynomial modules and stable morphisms; [ZigzagPreprojective Layers 1–2](../../ZigzagPreprojective/README.md#layer-1-strict-ordinary-and-skew-zigzag-algebras) supply the type-A zigzag/Brauer-line family. [ModularCharactersAndBlocks](../ModularCharactersAndBlocks/README.md) explicitly leaves cyclic-defect structure and Brauer trees outside its scope; Layer 10 supplies that extension.

## Exact supplier contracts

| Supplier | Supplied object or result | Consumer |
| --- | --- | --- |
| Mathlib `RingTheory.Jacobson.Radical` | `Module.jacobson`, `Ring.jacobson`; functoriality of the module radical | Layers 0, 1, 2 and 5 |
| Mathlib `RingTheory.Length` | `Module.length`, finite length and additivity | Layer 1 |
| Mathlib `Cycle`, `MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group` and `Nat.totient` | Rotation classes and Burnside's formula | §1.2 counts balanced necklaces, including shorter periods |
| Tau Ceti `Algebra.Module.ProjectiveCover.Basic` and `Algebra.Module.Injective.Envelope.Basic` | `TauCeti.IsProjectiveCover` and `TauCeti.IsInjectiveEnvelope` for actual linear maps | §1.5 matches kernels and cokernels on isomorphism classes |
| [ArtinAlgebras §7.2](../ArtinAlgebras/README.md#72-global-dimension) and Tau Ceti `RingTheory.GlobalDimension.Semiprimary` | `TauCeti.globalDimension_eq_projectiveDimension_quotient_jacobson` | §1.5 passes from simple modules to global dimension |
| Tau Ceti `CategoryTheory.Preadditive.Radical.Basic` | `TauCeti.jacobsonRadicalIdeal` and its powers | §4.9 computes their intersection on band tubes |
| [QuiverRepresentations §3.3](../QuiverRepresentations/README.md#33-cartan-and-euler-matrices) and Tau Ceti `RepresentationTheory.GrothendieckGroup.Cartan.Basic` | `TauCeti.cartanMatrix_apply` uses projective columns. The row convention gives its transpose | §7.3 identifies both with the same symmetric matrix |
| [MacdonaldParkingFunctions §1.1](../../MacdonaldParkingFunctions/README.md#11-dyck-paths-attacks-and-touch-compositions) and Mathlib `Combinatorics.Enumerative.DyckWord` | The area-sequence bijection of §1.1 is realised by `TauCeti.DyckArea.equivDyckWord`. The resulting count `TauCeti.DyckArea.card_eq_catalan` uses Mathlib’s `DyckWord.card_dyckWord_semilength_eq_catalan` | §1.2 converts projective lengths to areas. §1.4 identifies the path on the quiver |
| Mathlib module categories and polynomial modules | `ModuleCat`, `FGModuleCat`, `CategoryTheory.Indecomposable`, submodules, quotient modules, PID elementary divisors | Layers 0, 1, 3 and 4 |
| Tau Ceti `RingTheory.SimpleModule.Socle` and `Algebra.Category.ModuleCat.Indecomposable` | `TauCeti.socle` and `TauCeti.indecomposable_iff_isLocalRing_end` for finite-length modules | Socle quotient and locality in §1.4, using full faithfulness of the inclusion of finitely generated modules |
| Tau Ceti `CategoryTheory.AlmostSplit.Minimal` and `CategoryTheory.AlmostSplit.Valuation` | `ShortExact.isAlmostSplit_iff_isRightAlmostSplit` for a local kernel endomorphism ring and the two residue multiplicity formulas `irreducibleMorphismValuation_snd_eq_natCard` and `irreducibleMorphismValuation_fst_eq_natCard` | §1.4 uses the abelian category mod R and computes the boundary maps separately |
| Tau Ceti `CategoryTheory.Preadditive.Radical.IrreducibleMorphismQuiver.Valued` | `TauCeti.IrreducibleMorphismQuiver.valuationMatrix` on the indecomposable skeleton and `TauCeti.IsValuedTranslationQuiver` | §1.4 constructs the partial translation from the sequences and proves finiteness over both residue rings |
| [QuiverRepresentations §§1.1 and 3.2](../QuiverRepresentations/README.md) | Representations and modules over the path algebra, admissible ideals and bound quiver algebras | Winding push-downs and common subtrees in §§4.3–4.4 |
| [ArtinAlgebras §§0.1–0.6, 3.1, 3.3 and 4.1–4.3](../ArtinAlgebras/README.md) | Decomposition uniqueness, radicals, Yoneda extensions and uniqueness of almost-split sequences. For Artin algebras, covers, transpose, stable duality, source and sink maps | §1.4 and §§4.5–4.8 and 4.10–4.11 |
| [ArtinAlgebras §§5.1–5.3](../ArtinAlgebras/README.md) | Irreducible bimodules, ordered valuations and valued translation quivers, with the Artin-algebra mesh theorem | §1.4 uses the general definitions and compares the Artin specialisation. §4.9 computes meshes and tubes |
| Tau Ceti `RepresentationTheory.Quiver.Representation.Basic`; Mathlib linear maps and finite direct sums | `TauCeti.QuiverRep` is the functor category `CategoryTheory.Paths Q ⥤ ModuleCat 𝕜`; morphisms are natural transformations with vertex linear maps | Layer 4.2 constructs the admissible-overlap decomposition and the comparison with native module morphisms |
| Mathlib `Algebra.Module.PID` | `Module.equiv_directSum_of_isTorsion`, decomposition of a finite torsion PID module into prime-power cyclic modules | Layer 3 specializes to 𝕜[t] with invertible t; uniqueness and the reciprocal-polynomial comparison are proved here |
| Tau Ceti `LinearAlgebra.Submodule.Relation` | `Submodule.relComp`, `mem_relComp`, associativity and `LinearMap.graph_relComp_graph` | Layer 3.2 extends the relation API to the filtration and splitting constructions |
| Tau Ceti `Algebra.Module.ProjectiveCover.Existence` | `TauCeti.exists_isProjectiveCover` over a semiprimary ring, without a finite-generation assumption | Layer 1 uses the Artinian instance and then proves the finite uniserial classification |
| Tau Ceti `Algebra.Category.ModuleCat.RepresentationFinite` | `TauCeti.IsRepresentationFinite`: finiteness of the skeleton of finite indecomposable modules | Layers 1 and 4 |
| Tau Ceti `RepresentationTheory.Quiver.PathAlgebra.Basic` | `TauCeti.pathAlgebra`, `pathAlgebraBasis`, `PathAlgebra.ofPath`, `ofArrow`, `vertexIdempotent` and universal maps | All presentation constructors |
| Tau Ceti `RepresentationTheory.Quiver.AdmissibleIdeal.Basic` | `TauCeti.IsAdmissibleIdeal`, finite-dimensional quotient and preservation of arrows/vertices | Layers 0–2 and 5 |
| Tau Ceti `RingTheory.Semisimple.BasicAlgebra` | `TauCeti.IsBasic`, with quotient a product of division rings | Layer 5; distinguished from the elementary predicate |
| [QuiverRepresentations Layer 3](../QuiverRepresentations/README.md) | Admissible presentations, simple modules and Ext-quiver identification; native implementation `IsBasic.exists_surjective_pathAlgebra_isAdmissibleIdeal_ker` assumes algebraic closure | Layer 0 extends the presentation theorem to elementary algebras over arbitrary fields |
| [ArtinAlgebras Layers 0, 1.5 and 7.1](../ArtinAlgebras/README.md) and native semiperfect-ring APIs | Krull–Schmidt, projective covers and Morita theory; the Artinian serial-ring specialization is proved without an Artin-algebra duality assumption | Layers 0–1, 4–6 |
| [ModularCharactersAndBlocks Layers 4, 6 and 7](../ModularCharactersAndBlocks/README.md) | Block algebras, defect groups/Brauer pairs and Brauer correspondence | Layer 10 uses these for the cyclic-defect structure theorem |
| Mathlib `Algebra.TrivSqZeroExt.Basic` | `TrivSqZeroExt`, the trivial square-zero extension of a bimodule, its inclusions and universal maps | Layer 8 specializes it to the dual bimodule |
| Mathlib homological algebra | `CochainComplex`, `HomotopyCategory`, `DerivedCategory`, projective resolutions and localization | Layer 11 constructs finite-generation/boundedness restrictions and their comparison as needed |

Use existing native constructions wherever their types give these contracts. The specialized predicates and constructors listed as targets above are not assumed as inputs.

## References

- **[CPS]** İ. Çanakçı, D. Pauksztello and S. Schroll, [On extensions for gentle algebras](https://arxiv.org/pdf/1707.06934), Canad. J. Math. 73 (2021), 249–292, Definition 3.1 and Theorems A–E. For Theorem D use the companion operator in §4.10 before splitting into primary summands.
- **[STV]** S. Schroll, H. Treffinger and Y. Valdivieso, [On band modules and τ-tilting finiteness](https://arxiv.org/pdf/1911.09021), Math. Z. 299 (2021), 2405–2417. Lemma 5.2 and the long-string argument in the proof of Theorem 5.1, Lemmas 6.2 and 6.4 and the proof of Theorem 6.1, preprint pp. 9–11.
- **[GR92]** P. Gabriel and A. V. Roiter, *Representations of Finite-Dimensional Algebras*, Encyclopaedia of Mathematical Sciences 73, Springer, 1992; paperback 1997. [Publisher](https://link.springer.com/book/9783540537328). General background; Layer 1's ring-level theorem uses the explicit primary locator [EG71].
- **[EG71]** D. Eisenbud and P. Griffith, *Serial Rings*, J. Algebra 17 (1971), 389–400. Theorems 1.2 and 4.1 and Criterion 4.2, p. 397. [Author PDF](https://eisenbud.github.io/papers/pdfs/1971-001.pdf).
- **[MRS20]** R. Marczinzik, M. Rubey and C. Stump, [A combinatorial classification of 2-regular simple modules for Nakayama algebras](https://doi.org/10.1016/j.jpaa.2020.106520), *Journal of Pure and Applied Algebra* 225 (2021), no. 3, 106520. Locators refer to [arXiv:1811.05846v2](https://arxiv.org/pdf/1811.05846v2) (2020). Proposition 2.4 and equation (2.6), pp. 4–5, and §§2.1.1–2.1.2, pp. 6–9, especially Propositions 2.8–2.9 and Corollary 2.10.
- **[Kl24]** C. Klapproth, [When does the Auslander–Reiten translation operate linearly on the Grothendieck group? – Part I](https://doi.org/10.1016/j.jpaa.2023.107571), J. Pure Appl. Algebra 228 (2024), 107571. [arXiv:2203.06238v3](https://arxiv.org/pdf/2203.06238v3), p. 6, Theorem 2.10 and proof of Corollary 2.11, and pp. 12–13, Proposition 4.7 and proof. Theorem 2.10 cites Auslander–Reiten–Smalø, *Representation Theory of Artin Algebras*, Theorem IV.2.10. The translate formula in the proof of Proposition 4.7 cites their Proposition IV.2.6(c).
- **[CB25]** W. Crawley-Boevey, *Representations of Algebras*, lecture notes, final version July 2025. §1.11, pp.48–53, especially the Nakayama criterion and classification on pp.51–52, and §2.5, pp.66–67, for valuations and irreducible maps. [Author PDF](https://www.math.uni-bielefeld.de/~wcrawley/25RA/Representations_of_Algebras_final_version_2025-07.pdf).
- **[F06]** R. Farnsteiner, *Nakayama algebras: Kupisch series and Morita type*, 7 June 2006. Proposition 3, Theorem 4 and Corollary 5. [Bielefeld seminar notes](https://www.math.uni-bielefeld.de/~sek/select/Nakayama-alg1.pdf) and [BIREP archive copy](https://www.math.uni-bielefeld.de/birep/activities/topics/files/ss06-farnsteiner-nakayama-algebras.pdf).
- **[SW83]** A. Skowroński and J. Waschbüsch, *Representation-finite biserial algebras*, J. Reine Angew. Math. 345 (1983), 172–181. Theorem 1. [DOI](https://doi.org/10.1515/crll.1983.345.172).
- **[WW85]** B. Wald and J. Waschbüsch, *Tame biserial algebras*, J. Algebra 95 (1985), 480–500. [DOI](https://doi.org/10.1016/0021-8693(85)90119-X).
- **[BR87]** M. C. R. Butler and C. M. Ringel, *Auslander–Reiten sequences with few middle terms and applications to string algebras*, Comm. Algebra 15 (1987), 145–179. [DOI](https://doi.org/10.1080/00927878708823416). §3, pp.156–161 and canonical sequences, pp.162–173. [Bielefeld University Library deposit](https://pub.uni-bielefeld.de/record/1776051) and [German National Library scan](https://d-nb.info/1212177223/34).
- **[Kr91]** H. Krause, *Maps between tree and band modules*, J. Algebra 137 (1991), 186–194. Windings, pp.187–188. Admissible triples, pp.189–190; Theorem, p.191; proof and enumeration, pp.191–193. [DOI](https://doi.org/10.1016/0021-8693(91)90088-P). [Paderborn University Library record](https://digital.ub.uni-paderborn.de/hsx/content/titleinfo/42730) and [repository PDF](https://digital.ub.uni-paderborn.de/hsx/download/pdf/42730).
- **[CB89M]** W. Crawley-Boevey, *Maps between representations of zero-relation algebras*, J. Algebra 126 (1989), 259–263. [DOI](https://doi.org/10.1016/0021-8693(89)90304-9).
- **[ABL11]** I. Assem, J. C. Bustamante and P. Le Meur, *Special biserial algebras with no outer derivations*, Colloq. Math. 125 (2011), 83–98. §1, pp.2–3 of the [author preprint, arXiv:1107.5099v1](https://arxiv.org/abs/1107.5099v1), for the binomial-socle reduction. [DOI](https://doi.org/10.4064/cm125-1-6).
- **[R75]** C. M. Ringel, *The indecomposable representations of the dihedral 2-groups*, Math. Ann. 214 (1975), 19–34. [DOI](https://doi.org/10.1007/BF01428252).
- **[CB88]** W. Crawley-Boevey, *Functorial filtrations and the problem of an idempotent and a square-zero matrix*, J. London Math. Soc. (2) 38 (1988), 385–402. [Author publication index](https://www.math.uni-bielefeld.de/~wcrawley/).
- **[CB89]** W. Crawley-Boevey, *Functorial filtrations II: clans and the Gel'fand problem*, J. London Math. Soc. (2) 40 (1989), 9–30. [Author publication index](https://www.math.uni-bielefeld.de/~wcrawley/).
- **[CB18]** W. Crawley-Boevey, *Classification of modules for infinite-dimensional string algebras*, Trans. Amer. Math. Soc. 370 (2018), 3289–3313. Theorems 1.1–1.4, §§4 and 6–10. [Author version](https://www.math.uni-bielefeld.de/~wcrawley/string-revised.pdf).
- **[VFCB98]** R. Vila-Freyer and W. Crawley-Boevey, *The structure of biserial algebras*, J. London Math. Soc. (2) 57 (1998), 41–54. Main Theorem and Corollary 3. [DOI](https://doi.org/10.1112/S0024610798005821).
- **[CB95]** W. Crawley-Boevey, *Tameness of biserial algebras*, Arch. Math. 65 (1995), 399–407. [DOI](https://doi.org/10.1007/BF01198070).
- **[S15]** S. Schroll, *Trivial extensions of gentle algebras and Brauer graph algebras*, J. Algebra 444 (2015), 183–200. Theorems 1.1–1.3. [arXiv:1405.6419v3](https://arxiv.org/abs/1405.6419v3).
- **[S18]** S. Schroll, *Brauer graph algebras*, in *Homological Methods, Representation Theory, and Cluster Algebras*, Springer, 2018. Locators use [arXiv:1612.00061v3](https://arxiv.org/abs/1612.00061v3), especially §§1–3.
- **[PS91]** Z. Pogorzały and A. Skowroński, *Self-injective biserial standard algebras*, J. Algebra 138 (1991), 491–504. Trivial extensions and derived tameness; see also [S18, Theorem 3.3] and [BDF09, Theorem 2.7].
- **[H21]** U. Hansper, *Classification of the indecomposable finite dimensional modules of clannish algebras*, doctoral thesis, Bielefeld, December 2021; institutional deposit 2022. §1.2.2 and Theorems 5.50 and 6.10; arbitrary fields. [Institutional DOI](https://doi.org/10.4119/unibi/2962952), [Bielefeld repository PDF](https://pub.uni-bielefeld.de/download/2962952/2962953/Thesis_UH_15042022.pdf).
- **[BTCB24]** R. Bennett-Tennenhaus and W. Crawley-Boevey, *Semilinear clannish algebras*, Proc. London Math. Soc. 129 (2024), e12637. [DOI](https://doi.org/10.1112/plms.12637). Locators here use [arXiv:2204.12138v3](https://arxiv.org/abs/2204.12138v3), Main Theorem and §§2.8–2.11.
- **[D66]** E. C. Dade, *Blocks with cyclic defect groups*, Ann. of Math. 84 (1966), 20–48. Theorem 1. [DOI](https://doi.org/10.2307/1970529).
- **[J69]** G. J. Janusz, *Indecomposable modules for finite groups*, Ann. of Math. 89 (1969), 209–241. [Publisher](https://annals.math.princeton.edu/1969/89-2/p01).
- **[Ku68]** H. Kupisch, *Projektive Moduln endlicher Gruppen mit zyklischer p-Sylow-Gruppe*, J. Algebra 10 (1968), 1–7.
- **[Zim]** A. Zimmermann, *Structure of blocks with cyclic defect group and Green correspondence*, lecture notes, §3.1, Theorem 3.2. [Author PDF](https://www.lamfa.u-picardie.fr/alex/anale1.pdf).
- **[AKO]** M. Aschbacher, R. Kessar and B. Oliver, *Fusion Systems in Algebra and Topology*, Cambridge University Press, 2011. Part IV, §5.2, Theorem 5.12. [Book DOI](https://doi.org/10.1017/CBO9781139003841) and [Oliver's manuscript, printed p.280](https://www.math.univ-paris13.fr/~bobol/ako.pdf#page=280).
- **[M22]** N. Macgregor, *Morita equivalence classes of tame blocks of finite groups*, J. Algebra 608 (2022), 719–754. [DOI](https://doi.org/10.1016/j.jalgebra.2022.06.014). Theorem 2.1 and the paragraph on Klein four defect. [Author preprint](https://arxiv.org/abs/2106.13056).
- **[E90]** K. Erdmann, *Blocks of Tame Representation Type and Related Algebras*, Lecture Notes in Mathematics 1428, Springer, 1990. Introduction, chapters V–VI and the dihedral-type tables. [Book DOI](https://doi.org/10.1007/BFb0084003). See also Erdmann, *Algebras and dihedral defect groups*, Theorem 1.4, [article DOI](https://doi.org/10.1112/plms/s3-54.1.88), and *On the local structure of tame blocks*, §1.1(a), [Numdam](https://www.numdam.org/item/AST_1990__181-182__173_0/).
- **[ES20]** K. Erdmann and A. Skowroński, *Algebras of generalized dihedral type*, Nagoya Math. J. 240 (2020), 181–236. Introduction, §2, Propositions 5.2(i)–(ii) and 6.2(ii), (iii), (v), Theorem 8.1 with condition (4), Examples 8.2–8.4 and Theorem 8.5. [DOI](https://doi.org/10.1017/nmj.2019.1).
- **[BM03]** V. Bekkert and H. A. Merklen, *Indecomposables in derived categories of gentle algebras*, Algebr. Represent. Theory 6 (2003), 285–302. [DOI](https://doi.org/10.1023/A:1025142023594).
- **[BD17]** I. Burban and Yu. Drozd, *On the derived categories of gentle and skew-gentle algebras: homological algebra and matrix problems*, [arXiv:1706.08358v1](https://arxiv.org/abs/1706.08358v1), 2017. Theorems 6.11, 6.12 and 6.20.
- **[BDF09]** V. Bekkert, Yu. Drozd and V. Futorny, *Derived tame local and two-point algebras*, J. Algebra 322 (2009), 2433–2448. Definition 1.1 and Theorem 2.7. [Author version](https://imath.kiev.ua/~drozd/two-point.pdf).
