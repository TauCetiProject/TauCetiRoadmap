# Roadmap: Explicit finite groups, conjugacy classes and centralizers

**Summary.** This roadmap supplies the explicit finite groups with few
conjugacy classes that HopfBraidingAndDoubles needs in order to count the
simple modules of finite-group Drinfeld doubles. For every group in its
catalogue it proves the group's order, its complete list of conjugacy
classes, the isomorphism type of every centralizer and the class number of
that centralizer, and hence the integer `κ(G)=Σ_[g] k(C_G(g))`, summed over
the conjugacy classes of `G`, which is the number of simple modules of the
Drinfeld double of the complex group algebra. The catalogue contains the
seven nonabelian simple groups with at most nine classes, `A₅`,
`PSL(2,7)`, `A₆`, `PSL(2,11)`, `PSL(2,8)`, `PSL(2,13)` and `A₇`; the
abelian and nonabelian nilpotent groups with at most nine classes; and
nonsimple models sorted by the number α of conjugacy classes outside the
socle. These models are Frobenius groups, inversion extensions, `PGL(2,7)`,
a twisted semilinear group `M(9)` of order 720, `SL₂(F₃)` and `GL₂(F₃)`.
The class lists of `PSL₂(F_q)` and, for odd `q`, of `PGL₂(F_q)` are proved
for every finite field and specialized to the catalogue. The roadmap also
proves three general results. A finite group with at most `K` classes has
order at most `K^(2^(K−1))` (Landau's bound). For every `K`, the finite
groups with at most `K` classes form finitely many isomorphism classes.
Whenever `G` has at least ten classes, `κ(G)≥51`.

The roadmap builds on FiniteGroupInvariants, for minimal normal subgroups
and socles; on CharacterTheory, for Frobenius kernels and complements and
for the conjugacy classes of `GL₂(F_q)`. It feeds HopfBraidingAndDoubles,
which consumes κ, the catalogue and the finiteness theorem, and
QuasiHopfAlgebrasAndTwists, which uses the order bound. Complete classifications of all groups with at most nine classes
are literature results cited in References; the roadmap does not state or
prove them.

Layer 0 proves the order bound and the finiteness theorem, the bound on κ,
and the class and
centralizer formulas for products, inversion extensions, fixed-point-free
semidirect products, and dihedral and generalized quaternion groups. Layer 1
treats the simple groups, Layer 2 the abelian and nilpotent groups, and
Layer 3 the nonsimple models by socle type.

**Authorship and sources.** **Jin-Cheng Guu (@jcguu95)** selected the scope
and authorized publication. The roadmap was written with the assistance of
sol 6.1, Muse Spark, Codex and Claude, using the papers and thesis cited in
References as mathematical sources.

## Conventions

- `G` is a finite group. Use Mathlib's `ConjClasses G`,
  `Subgroup.centralizer`, `Subgroup.center`, `Nat.card` and its finite-group
  API; do not introduce custom group or conjugacy-class carriers.
- `k(G)=Nat.card (ConjClasses G)` is the class number. For a class
  representative `g`, `C_G(g)` is its centralizer. Conjugate elements have
  isomorphic centralizers, so `κ(G)=Σ_[g] k(C_G(g))` does not depend on the
  representatives.
- `Cₙ`, also written `Zₙ`, is cyclic of order `n`. In `Dₙ`, `Qₙ` and
  `SDₙ` the subscript is the order of the group: dihedral, generalized
  quaternion and semidihedral. `V₄=C₂×C₂`, and `Dih(H)=H⋊C₂` with the
  involution acting by inversion. The dihedral group of order `2n` is
  Mathlib's `DihedralGroup n` and the generalized quaternion group of order
  `4n` is Mathlib's `QuaternionGroup n`; each displayed dihedral or
  quaternion presentation comes with its isomorphism to that model.
- Conjugation acts on the left, `T(u)=gug⁻¹`. Where a source uses
  `uᵍ=g⁻¹ug`, compare the two by inverting the complement generator.
- `S(G)` is the socle (FiniteGroupInvariants §0.7) and `β(G)` the number of
  distinct minimal normal subgroups (FiniteGroupInvariants §0.3). `α(G)` is
  the number of conjugacy classes outside `S(G)`, `γ(G)=k(G)−α(G)` the
  number inside, and `d(G)=k(G)−β(G)` the defect. The papers of Vera López
  write `r(G)` for the class number; here it is always `k(G)`.
- "Exhaustive classes" means a proof that the listed classes partition `G`.
  The sum of the class sizes is a check of such a proof, never a substitute.

## Layer 0: general class-number tools

### 0.1 The class-number order bound and finiteness

For every integer `K≥1` prove Landau's bound

`k(G)≤K ⇒ |G|≤B_K:=K^(2^(K−1))`.

Sort the `k=k(G)` centralizer orders of the class representatives as
`1≤d₁≤⋯≤d_k=|G|`. The class equation and the orbit–centralizer formula give
`Σ_i 1/d_i=1`. For `P_j=∏_(i<j)d_i` and `q_j=1−Σ_(i<j)1/d_i`, prove that
`P_j q_j` is a positive integer and `1/P_j≤q_j≤(k−j+1)/d_j`. Thus
`d_j≤(k−j+1)P_j`; induction gives `d_j≤k^(2^(j−1))`, and monotonicity in `k`
gives the displayed bound. Include `k=1`, the trivial group.

For every integer `K≥1`, prove that the isomorphism classes of finite groups
with `k(G)≤K` form a finite set: there is a finite family of pairwise
nonisomorphic finite groups, each of order at most `B_K`, such that every
such `G` is isomorphic to exactly one member. This follows from the order
bound and the finiteness of the group structures on `Fin n`. The theorem
includes the trivial group and is not an enumeration algorithm.

Source: [Landau03, printed pp. 674–676] writes the class equation as
`Σ_i 1/g_i=1` with `g₁=|G|`, bounds the denominators recursively on
p. 675 and concludes on p. 676 that only finitely many groups have a given
class number. The closed form `B_K` is the effective form of that
recursion; it is not printed there. This section is the only place the
bound is proved; QuasiHopfAlgebrasAndTwists §4.4 and HopfBraidingAndDoubles
§3.7 apply it.
*Needs:* Mathlib `sum_conjClasses_card_eq_card` in
`GroupTheory/ClassEquation.lean`,
`MulAction.card_orbit_mul_card_stabilizer_eq_card_group`, `MulEquiv`,
`Fintype.equivFin` and finite types.

**Checks.**
- `K=1`: the family is the trivial group alone, and `B_1=1`
  ([Landau03, printed p. 674]).
- `K=2`: the only groups with at most two classes are the trivial group and
  `C₂`, both of order at most `B_2=4`; `C₃`, with three classes, is not in
  the family ([Landau03, printed p. 674]).
- The bound is not sharp for `K≥2`: `B_2=4` while `C₂` has order 2, and
  `B_3=81` while the largest group with three classes is `S₃`, of order 6.

### 0.2 Reusable class and centralizer families

Prove the following five families of statements once, for arbitrary
parameters; the explicit models of Layers 1–3 specialize them to their
displayed actions.

1. **Direct products.** The conjugacy classes of `G×H` are the products of
   classes and `k(G×H)=k(G)k(H)`: Tau Ceti's `ConjClasses.prodEquiv` and
   `ConjClasses.natCard_prod`. The centralizer identity
   `C_(G×H)(g,h)=C_G(g)×C_H(h)` is an input, not a target: it is the
   singleton case of Mathlib's `Set.centralizer_prod` (for nonempty sets
   `S`, `T`, the centralizer of `S ×ˢ T` is the product of the
   centralizers), and the `Subgroup.centralizer` form follows by
   `SetLike.coe_injective` together with `Set.singleton_prod_singleton`.
   Prove `κ(G×H)=κ(G)κ(H)` from these inputs.
2. **Inversion extensions.** Let `H` be a finite abelian group of odd order
   and `t` of even order `m∈{2,4}` act on `H` by inversion, with `tᵐ=1`, so
   that `G=H⋊⟨t⟩`. Prove that `H⟨t²⟩` is abelian and normal; its classes in
   `G` are the singletons `{s}`, `s∈⟨t²⟩`, with centralizer `G`, and the
   pairs `{us,u⁻¹s}`, `u≠1`, each counted once, with centralizer
   `H⟨t²⟩`. For odd `j` the coset `Htʲ` is one class with centralizer
   `⟨t⟩`: conjugation by `v∈H` sends `utʲ` to `v²utʲ`, and squaring is
   bijective on `H`. Hence `k(G)=(m/2)(|H|+1)/2+m/2` and
   `κ(G)=(m/2)k(G)+(m/2)((|H|−1)/2)(m/2)|H|+(m/2)m`.
3. **Fixed-point-free semidirect products.** Let `K` be a finite abelian
   group and `C` a finite group acting on `K` so that every nonidentity
   element of `C` fixes only `1`, and put `G=K⋊C`. If moreover `K` and `C`
   are nontrivial, prove that `C` is a Frobenius complement in `G` with
   Frobenius kernel `K`, in the sense of CharacterTheory §8.1
   (`TauCeti.IsFrobeniusComplement`); without that hypothesis `C` can be all
   of `G` or trivial. For all such `K` and `C`, the classes of `G` are: the
   identity; the
   `C`-orbits on `K∖{1}`, each of size `|C|` and with centralizer `K`; and,
   for each nonidentity class `[c]` of `C`, the union `K[c]`, with
   centralizer `C_C(c)`. Each coset `Kc` lies in one class because `1−c` is
   bijective on `K`, and no nonidentity kernel element centralizes a
   nonidentity complement element. Hence
   `k(G)=k(C)+(|K|−1)/|C|` and
   `κ(G)=k(G)+((|K|−1)/|C|)|K|+Σ_([c]≠1) k(C_C(c))`.
4. **Dihedral groups of order 2n, n≥2 even.** In
   `⟨a,b | aⁿ=b²=1, bab⁻¹=a⁻¹⟩`, Mathlib's `DihedralGroup n`, the classes
   are `{1}`, `{a^(n/2)}`, the `n/2−1` pairs `{aʲ,a⁻ʲ}` and the two
   reflection classes of `b` and `ab`; the centralizers are `G`, `G`, `⟨a⟩`,
   `⟨a^(n/2),b⟩` and `⟨a^(n/2),ab⟩`, the last two isomorphic to `V₄`. The
   class number `k=n/2+3` is Tau Ceti's
   `TauCeti.card_conjClasses_dihedralGroup_even`, for every even `n≠0`, and
   for `n≠2` the first two centralizers are Mathlib's
   `DihedralGroup.center_eq_closure_of_even_ne_two` (the center is
   `⟨a^(n/2)⟩`; at `n=2` the group is abelian). These are inputs;
   prove the class list, the remaining centralizers and `κ=2k+(n/2−1)n+2·4=n²/2+14`. For odd `n` the dihedral
   group is case 2 with `H=Cₙ` and `m=2`, so `k=(n+3)/2` and
   `κ=(n²+7)/2`; the class number agrees with Mathlib's
   `DihedralGroup.card_conjClasses_odd`.
5. **Generalized quaternion groups of order 4n, n≥1.** In
   `⟨a,t | a²ⁿ=1, t²=aⁿ, tat⁻¹=a⁻¹⟩`, Mathlib's `QuaternionGroup n`, the
   classes are `{1}`, `{aⁿ}`, the `n−1` pairs `{aʲ,a⁻ʲ}` and the two classes
   `{a^(2i)t}` and `{a^(2i+1)t}`; the centralizers are `G`, `G`, `⟨a⟩`,
   `⟨t⟩` and `⟨at⟩`, the last two cyclic of order 4. Conjugation by `a`
   sends `aⁱt` to `a^(i+2)t` and conjugation by `t` sends it to `a^(−i)t`;
   both preserve the parity of `i`, so the two outside classes, of `n`
   elements each, are distinct. Hence `k=n+3` and
   `κ=2k+(n−1)·2n+2·4=2n²+14`. At `n=1` the group is `C₄`.

Each later model names the case it specializes and proves only its
model-specific inputs: the presentation, the action, the fixed-point-free
property and the identification of the socle.
*Needs:* CharacterTheory §8.1; Tau Ceti `ConjClasses.prodEquiv`,
`ConjClasses.natCard_prod` and `TauCeti.card_conjClasses_dihedralGroup_even`;
Mathlib `SemidirectProduct`, `DihedralGroup` (with
`DihedralGroup.center_eq_closure_of_even_ne_two`),
`QuaternionGroup`, `ConjClasses`, `Subgroup.centralizer` and
`Set.centralizer_prod`.

**Checks.**
- Case 2 at `H=C₃`, `m=2` gives `S₃`: `k=3`, `κ=3+3+2=8`.
- Case 3 at `K=C₂²`, `C=C₃` gives `A₄`: `k=3+1=4`, `κ=4+4+3+3=14`.
- Case 3 at `K=1`, `C=C₃`: `G=C` is not a Frobenius complement, being all
  of `G`, while the class formulas still give `k=3` and `κ=9`.
- Case 4 at `n=4` gives `D₈`: `k=5`, `κ=5+5+4+4+4=22=4²/2+14`.
- Case 4 at odd `n=9` gives the dihedral group of order 18: `k=6`,
  `κ=(81+7)/2=44`.
- Case 5 at `n=2` gives `Q₈`: `k=5`, `κ=5+5+4+4+4=22=2·2²+14`; at `n=1`,
  `C₄`: `k=4`, `κ=16`.

### 0.3 Centred groups of small class number and the bound κ(G)≥51

Let `ℓ(j)` be the largest order of a finite group with nontrivial centre
and class number at most `j`. Prove `ℓ(2)=2`, `ℓ(3)=3`, `ℓ(4)=4` and
`ℓ(5)=8`, in the form of the four upper bounds below, and deduce

`k(G)≥10 ⇒ κ(G)≥3k(G)+21≥51`, equivalently `κ(G)≤50 ⇒ k(G)≤9`.

Source: [CGR] states the four values in the proof of Theorem 2, printed
p. 14; the elementary derivation below is the target.

#### Elementary proofs of the four order upper bounds

For finite G with nontrivial centre, put g=|G|, z=|Z(G)| and k=k(G).
If G is abelian then g=k. Otherwise z≥2 and G/Z(G) is noncyclic:
a cyclic centre quotient makes every element a power of one lift
times a central element, hence makes G abelian. Groups of order
1,2,3 are cyclic, so the quotient cardinality identity gives g≥4z.
Each noncentral x has two disjoint cosets Z(G), xZ(G) inside C_G(x),
so |C_G(x)|≥2z and its class size is at most g/(2z).
There are exactly z central singleton classes and k−z other classes.
When k≤5, the class equation gives

`g ≤ z+(5−z)g/(2z)` and
`1 ≤ z/g+(5−z)/(2z) ≤ 1/4+(5−z)/(2z)`.

All quantities divided by are positive. Rearranging yields z≤2,
hence z=2, and `g≤2+3g/4` gives g≤8. If k≤4, the same argument
first gives z=2 and then `g≤2+g/2`, so g≤4, contradicting g≥4z=8.
Thus centred groups with k≤4 are abelian; their order equals their
class number. This proves precisely the upper bounds 2,3,4,8 needed
above, without classifying all groups of class number at most five.

Formalize the centre-quotient cyclicity implication, the prime-order
quotient cases, subgroup/quotient and orbit-centralizer cardinalities,
central singleton classes, class partition and these rational
inequalities with the Mathlib class equation.

#### The bound on κ

For a nonidentity representative a, its centralizer has nontrivial
centre, containing a. If its class number is at most j, its order
is at most ℓ(j) and its conjugacy class has size at least |G|/ℓ(j).
Disjointness inside G minus the identity then gives strictly fewer
than ℓ(j) such classes, hence at most ℓ(j)−1. Thus, when k(G)≥10,
the nine smallest nonidentity-centralizer class numbers are bounded
below by `2,3,4,5,5,5,5,6,6`. Every further nonidentity centralizer
has class number at least two. The identity centralizer contributes
k(G), so

`κ(G) ≥ k(G)+41+2(k(G)−10) = 3k(G)+21 ≥ 51`.

Prove the class partition, the strict counting bound, these sorted
bounds and the finite sum. With the four order bounds this gives
`κ(G)≤50 ⇒ k(G)≤9`. The argument uses no classification of the groups
with at most nine classes.
*Needs:* Mathlib `sum_conjClasses_card_eq_card`,
`MulAction.card_orbit_mul_card_stabilizer_eq_card_group`,
`Subgroup.center` and `commGroupOfCyclicCenterQuotient`.

### 0.4 Socle parameters

For a finite group, let β be the number of distinct minimal normal
subgroups, α the number of G-conjugacy classes outside its socle,
γ=k−α the number inside, and d=k−β. The defect d is distinct from α.
For nontrivial G, prove β≥1 and γ≥β+1: distinct minimal normal
subgroups intersect only at the identity, and each contains a distinct
nonidentity G-conjugacy class, because it is normal. These classes
and the identity class all lie in the socle. Consequently
α+1≤d≤k−1. With k≤9 this gives α≤7 and d≤8.
The trivial group is handled separately: k=1, β=0 and α=0.

For α≥5, the elementary bounds permit only the following necessary
parameter combinations; the rows do not assert existence.

| α | k | Allowed β | Corresponding d=k−β |
|---|---|---|---|
| 5 | 7 | 1 | 6 |
| 5 | 8 | 1,2 | 7,6 |
| 5 | 9 | 1,2,3 | 8,7,6 |
| 6 | 8 | 1 | 7 |
| 6 | 9 | 1,2 | 8,7 |
| 7 | 9 | 1 | 8 |

The table lists necessary conditions only. The models of §§3.7–3.8 are
explicit members of some of these rows; no row is classified here.
*Needs:* FiniteGroupInvariants §§0.3, 0.7.

## Layer 1: the nonabelian simple groups with at most nine classes

### 1.1 The groups PSL₂(F_q)

For every finite field F_q, prove the following description of
G_q=PSL₂(F_q): explicit class representatives, the exhaustive class
argument, the centralizer of every representative up to isomorphism, and
its class number. With e=gcd(2,q−1), n_s=(q−1)/e, n_n=(q+1)/e, and U_b,
D and N the matrices of the model below:

- odd q: k(G_q)=(q+5)/2, with two unipotent classes, centralizer (F_q,+);
  the classes of Dʲ, j≢0 modulo n_s up to j↔−j, with centralizer C_(n_s);
  and the classes of Nʲ, j≢0 modulo n_n up to j↔−j, with centralizer
  C_(n_n); except that the unique involution class, split when q≡1 mod 4
  and nonsplit when q≡3 mod 4, has the dihedral centralizer of order
  q−1 or q+1 respectively, with class number (q∓1)/4+3;
- even q: k(G_q)=q+1, with one unipotent class, centralizer (F_q,+), and
  the classes of Dʲ and Nʲ as above, with cyclic centralizers C_(q−1) and
  C_(q+1) and no involution among them.

The six tables below, at q=5,7,8,9,11,13, are the specializations used by
the catalogue.

#### One PSL₂ model and complete matrix-class argument

Use G_q=SL₂(F_q)/Z with Z={cI:c²=1}, Mathlib's
`Matrix.ProjectiveSpecialLinearGroup (Fin 2) F_q`, for an arbitrary prime
power q. At q=5,7,9,11,13,8 it gives respectively A₅,PSL(2,7),A₆,PSL(2,11),PSL(2,13),PSL(2,8). Then |G_q|=q(q²−1)/e.

Fix a primitive ρ in F_q^×, and a primitive ω in F_(q²)^×. Put η=ω^(q−1), of order q+1, and t=η+η⁻¹ in F_q, since η^q=η⁻¹. Define projective classes of determinant-one matrices

`U_b=[[1,b],[0,1]], D=[[ρ,0],[0,ρ⁻¹]], N=[[0,−1],[1,t]]`.

N has eigenvalues η,η⁻¹, so its characteristic polynomial is X²−tX+1 and its determinant is 1. It is an F_q-rational matrix, not a matrix with entries outside F_q. D and N have projective orders n_s and n_n. For the six tables, with odd q one may choose ρ=2,3,1+i,2,2 at q=5,7,9,11,13 respectively, with F₉=F₃[i], i²=−1. These are primitive: at q=5,7,11 their half-order powers are −1; at q=13, 2⁶=−1 and 2⁴≠1; at q=9, (1+i)²=−i,(1+i)⁴=−1. For q=8 use F₂[a]/(a³+a+1), ρ=a: the polynomial has no F₂ root, and every nonidentity element of its order 7 multiplicative group has order 7. The choice of ω specifies all nonsplit representatives; no group enumeration or numerical eigenvalue search is needed.

Every determinant-one 2×2 matrix is scalar, nontrivial Jordan with repeated eigenvalue, regular split semisimple or regular nonsplit semisimple; these are the four GL₂ class families of CharacterTheory §9.1, restricted to determinant one, and their GL₂-representatives and centralizer sizes are specialized from that section. Repeated eigenvalues are ±1 in odd characteristic and 1 in characteristic 2. Scalars disappear in the quotient; Jordan classes have representatives U_b, b≠0. For regular semisimple matrices, unordered eigenvalues determine the GL₂-class. Any GL₂-conjugator can be adjusted to determinant 1 by multiplying it by an element of the target's ordinary matrix centralizer: the split centralizer has arbitrary nonzero diagonal determinant, while the nonsplit centralizer is the multiplicative group of the quadratic field and its determinant is the surjective norm. Thus no extra SL₂ splitting occurs for regular semisimple classes.

In the projective quotient, the only further identification of matrix lifts is multiplication by Z. Consequently the nonidentity split classes are Dʲ modulo j↔−j in Z/n_s; nonsplit classes are Nʲ modulo j↔−j in Z/n_n. Split and nonsplit types remain distinct, as do Jordan and semisimple types. This is an exhaustive class argument, not an inference from a sum of class sizes.

For Jordan representatives, a conjugator between U_b and U_c preserves their unique eigenline; its diagonal entries are a,a⁻¹ and c=a²b. Hence odd q gives two classes, represented by U_1 and U_ρ; q even gives one, since squaring is bijective on F_q^×. Odd projective conjugacy cannot add a minus sign here: trace(U_b)=2 is nonzero and differs from trace(−U_c)=−2. This also proves the two odd-q classes do not fuse in PSL₂. Their ordinary SL₂ centralizer consists of `[[a,b],[0,a]]` with a²=1. After quotienting Z it is exactly the additive translation group (F_q,+), of order q, so its own class number is q. At q=9 this is C₃²; at q=8 it is C₂³; at the odd prime q it is C_q.

For a regular semisimple A, the ordinary SL₂ centralizer is the norm-one/split determinant-one torus. Its projective image is cyclic C_(n_s) or C_(n_n). A projective centralizer may conjugate A to a scalar multiple λ A with λ²=1. In odd characteristic the additional possibility λ=−1 forces trace(A)=0. Conversely trace-zero determinant-one A satisfies A²=−I, so its projective class is an involution. Its two eigenlines may then be interchanged and its entire projective torus normalizer centralizes it. For nonzero trace no such interchange centralizes the projective class. In characteristic 2 λ²=1 forces λ=1, so there is no antipodal exception; semisimple torus orders are odd and there is no semisimple involution.

These normalizers have explicit inversion lifts. In the split case use `W=[[0,−1],[1,0]]`, with W²=−I and det W=1. In the nonsplit field model let z↦z̄ be the q-Frobenius, whose determinant as an F_q-linear map is −1, and choose b with norm(b)=−1. The linear map B(z)=b z̄ has determinant 1, B²=−I, and inverts the norm-one torus. Norm surjectivity provides b; in characteristic 2 b=1 works. After quotienting Z each lift has order 2 and lies outside the torus. The normalizer is therefore the explicit dihedral group `C_n ⋊ C₂` with inversion, of order 2n. There are no further centralizers, because a projective centralizer preserves or interchanges the two eigenlines. For odd q, exactly one of n_s,n_n is even, giving exactly one involution class: split when q≡1 mod 4, with centralizer of order q−1; nonsplit when q≡3 mod 4, with centralizer of order q+1.

For even n, this dihedral centralizer has k=n/2+3 by §0.2 case 4: its two central classes, n/2−1 rotation pairs and two reflection classes. At n=2 it is V₄ with k=4; at n=4 it is D₈ with k=5; at n=6 it is D₁₂ with k=6. All other centralizers are abelian and their class number equals their order. Odd q has two Jordan classes and the two inverse-pair torus families. Exactly one of n_s,n_n is even and n_s+n_n=q, so the torus families contribute (q−1)/2 classes and k=(q+5)/2. Even q has one Jordan class, n_s and n_n are odd, the torus families contribute (q−2)/2+q/2 classes, and k=q+1.

**Checks.**
- q=2: G_2≅S₃, of order 6, with k=2+1=3: one unipotent class with centralizer C₂ and the class of N, of order 3, with centralizer C₃.
- q=3: G_3≅A₄, of order 12, with k=(3+5)/2=4: two unipotent classes with centralizer C₃, no split torus class since n_s=1, and the nonsplit involution N, with q≡3 mod 4 and dihedral centralizer of order 4, which is V₄.
- q=17 is outside the catalogue: k=(17+5)/2=11.

#### Complete PSL₂ tables

The following notation always refers to the exact matrices D,N,U above. Each listed representative is one class. Class sizes are |G_q|/|C_G(rep)|. For even torus order n, the exponent n/2 is listed separately as the unique involution; all other exponents j are the inverse-pair representatives. These powers specify actual elements, even when the representative's order is smaller than its centralizer's order.

**q=5: A₅, order 60, k=5.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | A₅ | 5 |
| U_1 | 12 | C₅ | 5 |
| U_2 | 12 | C₅ | 5 |
| D, split involution | 15 | V₄ | 4 |
| N | 20 | C₃ | 3 |

The sizes sum to 60 and κ=5+5+5+4+3=22.

**q=7: PSL(2,7), order 168, k=6.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_7 | 6 |
| U_1 | 24 | C₇ | 7 |
| U_3 | 24 | C₇ | 7 |
| D | 56 | C₃ | 3 |
| N | 42 | C₄ | 4 |
| N², nonsplit involution | 21 | D₈ | 5 |

The sizes sum to 168 and κ=6+7+7+3+4+5=32.

**q=9: A₆=PSL(2,9), order 360, k=7.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | A₆ | 7 |
| U_1 | 40 | C₃² | 9 |
| U_(1+i) | 40 | C₃² | 9 |
| D | 90 | C₄ | 4 |
| D², split involution | 45 | D₈ | 5 |
| N | 72 | C₅ | 5 |
| N² | 72 | C₅ | 5 |

The sizes sum to 360 and κ=7+9+9+4+5+5+5=44. The two order-5 classes are represented by N,N², not N,N⁻¹; inverse exponents 1,4 and 2,3 are paired within their respective classes.

**q=11: PSL(2,11), order 660, k=8.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_11 | 8 |
| U_1 | 60 | C₁₁ | 11 |
| U_2 | 60 | C₁₁ | 11 |
| D | 132 | C₅ | 5 |
| D² | 132 | C₅ | 5 |
| N | 110 | C₆ | 6 |
| N² | 110 | C₆ | 6 |
| N³, nonsplit involution | 55 | D₁₂ | 6 |

The sizes sum to 660 and κ=8+11+11+5+5+6+6+6=58. N² has order 3, but its centralizer is C₆; the representative's order is not used as a substitute for the centralizer computation.

**q=13: PSL(2,13), order 1092, k=9.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_13 | 9 |
| U_1 | 84 | C₁₃ | 13 |
| U_2 | 84 | C₁₃ | 13 |
| D | 182 | C₆ | 6 |
| D² | 182 | C₆ | 6 |
| D³, split involution | 91 | D₁₂ | 6 |
| N | 156 | C₇ | 7 |
| N² | 156 | C₇ | 7 |
| N³ | 156 | C₇ | 7 |

The sizes sum to 1092 and κ=9+13+13+6+6+6+7+7+7=74. D² has order 3 but centralizer C₆.

**q=8: PSL(2,8), order 504, k=9.**

| Representative | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | G_8 | 9 |
| U_1 | 63 | C₂³ | 8 |
| D | 72 | C₇ | 7 |
| D² | 72 | C₇ | 7 |
| D³ | 72 | C₇ | 7 |
| N | 56 | C₉ | 9 |
| N² | 56 | C₉ | 9 |
| N³ | 56 | C₉ | 9 |
| N⁴ | 56 | C₉ | 9 |

The sizes sum to 504 and κ=9+8+3·7+4·9=74. N³ has order 3 but centralizer C₉. The unipotent centralizer is elementary abelian C₂³, not cyclic C₈.
*Needs:* §0.2; CharacterTheory §9.1; Mathlib `Matrix.ProjectiveSpecialLinearGroup`, finite fields, `GaloisField` and `Algebra.norm`.

### 1.2 The alternating group A₇

#### Permutation model for A₇: cycle types, splitting and parity-fiber centralizers

Use the ordinary alternating group on {1,…,7}, with permutation composition. The even cycle partitions of 7 are precisely 1⁷,2²1³,3·1⁴,3²1,3·2²,4·2·1,5·1²,7. The symmetric-group centralizer of a permutation is the product of its cyclic-cycle rotations and equal-length cycle permutations, including the symmetric group on fixed points. Intersect this actual permutation subgroup with A₇ by the sign character; do not replace it with an arbitrary group of the same order.

For any even permutation, its S₇-class stays one A₇-class iff its S₇-centralizer contains an odd permutation: an odd centralizer element compensates an odd conjugator. Otherwise the class splits into two equal A₇-classes. All the displayed types except 7 have an odd centralizer: for 3/5 use a swap of fixed points, for 3² use the swap of its two length 3 blocks, and for the other nontrivial types use an odd cycle rotation or a swap within one transposition. This parity test is an input, not a target: Mathlib's `Equiv.Perm.centralizer_le_alternating_iff` says the S₇-centralizer is even exactly when the cycles have distinct odd lengths and there is at most one fixed point, which among the displayed types holds only for 7. For the types with at least two fixed points, Mathlib's `alternatingGroup.isConj_of` gives the non-splitting directly, and `Equiv.Perm.nat_card_centralizer` gives every S₇-centralizer order. A₇ therefore has the seven unsplit types and two 7-cycle classes, for nine classes in total.

For g=(12)(34), the full S₇ centralizer is D₈ on {1,2,3,4} times S₃ on {5,6,7}. Its A₇ centralizer is the **literal parity fiber**

`K={(a,b) in D₈×S₃ : sign(a)=sign(b)}`,

of order 24. The even subgroup of that D₈ is V₄={1,(12)(34),(13)(24),(14)(23)}; the even subgroup of S₃ is C₃=⟨(567)⟩. Thus H₀=V₄×C₃ is abelian of order 12 and index 2 in K. The actual odd-pair lift τ=(12)(56) has order 2, centralizes g, inverts C₃ and swaps (13)(24) with (14)(23), fixing g. Hence

`K=(V₄×C₃) ⋊ ⟨τ⟩`,

with this exact action. The fixed subgroup of τ in H₀ has order 2. Inside H₀, its two fixed elements are singleton K-classes and the remaining ten elements form five pairs, giving seven classes. Conjugating an outside element hτ by H₀ changes h by an element of (1−τ)H₀, which has order 12/2=6. The two cosets of that image give two outside classes; τ acts trivially on H₀/(1−τ)H₀, so it does not fuse them. Thus k(K)=7+2=9. This is not S₄ (whose class number is 5), and not D₂₄: elements of H₀ have order at most 6, while (hτ)²=hτ(h) lies in V₄, so outside elements have order at most 4; K has no order 12 element. Use the parity fiber/action model as its isotype.

For (123), intersecting C₃×S₄ with A₇ gives C₃×A₄, order 36 and k=3·4=12. A₄ has four classes: identity, its three double transpositions, and two classes of 3-cycles. For (123)(456), its C₃² base is even and the equal-block swap (14)(25)(36) is odd; the A₇ centralizer is exactly C₃², order 9. For (123)(45)(67), the C₃ factor is even and the even part of the two-transposition D₈ factor is V₄, giving C₃×V₄, order 12. For (1234)(56), the S₇ centralizer C₄×C₂ has parity a+b mod 2 on powers of its two generators; its even kernel is generated by (1234)(56) itself and is C₄. For (12345), the fixed-point transposition is odd, so the A₇ centralizer is C₅. A₇’s 7-cycle centralizer is C₇ and entirely even.

Let z=(1234567). The inverse z⁻¹ is in the other A₇-class: a reversal conjugator has three transpositions and is odd; every other conjugator differs by an element of C₇, which is even. This gives explicit representatives for the two split classes. By contrast, for a 5-cycle in A₅ or A₆, reversal has two transpositions and is even, so its inverse is in the same class. A conjugator carrying it to its square is a 4-cycle on the nonzero residues modulo 5, hence odd, and its symmetric centralizer (C₅ with at most one fixed point) has no odd element. Thus the two 5-cycle classes in A₅/A₆ are represented by z,z², not z,z⁻¹, consistently with the PSL₂ tables above. In A₇ the two fixed points supply an odd centralizer, so its 5-cycle type does not split.

| Representative in A₇ | Class size | Centralizer isotype | k(centralizer) |
| --- | --- | --- | --- |
| I | 1 | A₇ | 9 |
| (12)(34) | 105 | K=D₈×_(sign)S₃ as above | 9 |
| (123) | 70 | C₃×A₄ | 12 |
| (123)(456) | 280 | C₃² | 9 |
| (123)(45)(67) | 210 | C₃×V₄ | 12 |
| (1234)(56) | 630 | C₄ | 4 |
| (12345) | 504 | C₅ | 5 |
| z=(1234567) | 360 | C₇ | 7 |
| z⁻¹ | 360 | C₇ | 7 |

The class sizes sum to 2520, agreeing with |A₇|=7!/2; exhaustion and splitting were established before this check. The invariant is κ(A₇)=9+9+12+9+12+4+5+7+7=74.
*Needs:* Mathlib `alternatingGroup`, `Equiv.Perm.cycleType`, `Equiv.Perm.sign`, `Equiv.Perm.card_isConj_eq`, `Equiv.Perm.nat_card_centralizer`, `Equiv.Perm.centralizer_le_alternating_iff` and `alternatingGroup.isConj_of`.

### 1.3 The simple subtable and its comparisons

[Landauer, printed p. 3 and Table I, printed p. 50] lists the nonabelian
simple groups with at most nine conjugacy classes:

| k(G) | G, up to isomorphism | Order |
|---|---|---|
| 5 | A₅ ≅ PSL(2,4) ≅ PSL(2,5) | 60 |
| 6 | PSL(2,7) ≅ PSL(3,2) | 168 |
| 7 | A₆ ≅ PSL(2,9) | 360 |
| 8 | PSL(2,11) | 660 |
| 9 | PSL(2,8) | 504 |
| 9 | PSL(2,13) | 1092 |
| 9 | A₇ | 2520 |

Here Aₙ is the alternating group and PSL(d,q) is the projective special
linear group over the field with q elements. The theorem on printed p. 3
gives the nine-class case and Table I the smaller ones. Its proof uses the
class-equation search of §3 (printed pp. 10–31), the centralizer bounds and
eliminations of §4 (printed pp. 32–49) and the group-theoretic inputs of §2.
That classification is a cited literature result; this roadmap does not
state it as a target. The targets are the explicit models of §§1.1–1.2 and
the following comparisons.

Prove the group isomorphisms A₅≅PSL₂(F₅) and A₆≅PSL₂(F₉) for the actual
models. Prove that all seven models are simple, using Mathlib
`Matrix.ProjectiveSpecialLinearGroup.rank_two_simple` in
`Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean`, with
`4 ≤ Nat.card F_q`, for q=5,7,8,9,11,13, and
`alternatingGroup.isSimpleGroup` in
`Mathlib/GroupTheory/SpecificGroups/Alternating/Simple.lean`, with
`5 ≤ Nat.card α`, for A₅, A₆ and A₇. These simplicity results do not give
the two isomorphisms. All seven groups have socle G, β=1 and α=0. The
values of κ are 22, 32, 44, 58, 74, 74 and 74 for A₅, PSL(2,7), A₆,
PSL(2,11), PSL(2,8), PSL(2,13) and A₇ respectively; equal values of κ do
not identify groups.
*Needs:* §§1.1–1.2; FiniteGroupInvariants §0.7.

## Layer 2: abelian and nilpotent groups with at most nine classes

### 2.1 Abelian groups

The following 13 explicit abelian models have order and class number at most nine.
Here `Zₙ` is the cyclic group of order n; each has k equal to its order.

| k | Abelian entries, up to isomorphism | Number |
|---|---|---|
| 1 | trivial group | 1 |
| 2 | Z₂ | 1 |
| 3 | Z₃ | 1 |
| 4 | Z₄, Z₂×Z₂ | 2 |
| 5 | Z₅ | 1 |
| 6 | Z₆ | 1 |
| 7 | Z₇ | 1 |
| 8 | Z₈, Z₄×Z₂, Z₂×Z₂×Z₂ | 3 |
| 9 | Z₉, Z₃×Z₃ | 2 |

For each abelian entry A, every element is a separate conjugacy class
and its centralizer is A itself, so `κ(A)=|A|²`. A presentation uses
one commuting generator for each displayed cyclic factor, with that
factor's order relation. Prove their stated orders, class numbers and
complete centralizer families. An abelian group has as many classes as
elements, so these are the abelian groups with at most nine classes: prove
that every abelian group of order at most nine is isomorphic to exactly one
entry, by the invariant factors of FiniteGroupInvariants §0.9.
*Needs:* FiniteGroupInvariants §0.9; Mathlib `ZMod` and `Multiplicative`.

### 2.2 Nonabelian nilpotent groups

The following five explicit nonabelian nilpotent models have k≤9.
Here the subscripts denote group orders, and V₄ means Z₂×Z₂. The two
dihedral entries specialize §0.2 case 4 at n=4 and n=8, and the two
quaternion entries §0.2 case 5 at n=2 and n=4.

| Group | Presentation | k(G) | κ(G) |
|---|---|---|---|
| D₈ | a⁴=t²=1, tat⁻¹=a⁻¹ | 5 | 22 |
| Q₈ | a⁴=1, t²=a², tat⁻¹=a⁻¹ | 5 | 22 |
| D₁₆ | a⁸=t²=1, tat⁻¹=a⁻¹ | 7 | 46 |
| Q₁₆ | a⁸=1, t²=a⁴, tat⁻¹=a⁻¹ | 7 | 46 |
| SD₁₆ | a⁸=t²=1, tat⁻¹=a³ | 7 | 46 |

For D₈ and Q₈ the two central singleton classes are {1},{a²},
with centralizer G. The rotation class {a,a³} has centralizer ⟨a⟩≅Z₄.
The two outside classes have representatives t,at and centralizers
V₄,V₄ for D₈ and Z₄,Z₄ for Q₈. Thus both have `κ=2·5+3·4=22`.

For D₁₆ and Q₁₆ the central classes {1},{a⁴} have centralizer G;
the rotation classes {a,a⁷},{a²,a⁶},{a³,a⁵} have centralizer ⟨a⟩≅Z₈.
Each outside class has four elements and representative t or at;
their centralizers are V₄,V₄ for D₁₆ and Z₄,Z₄ for Q₁₆.
For SD₁₆ the three rotation classes instead are {a,a³},{a²,a⁶},{a⁵,a⁷},
again with centralizer Z₈. Its even outside class has centralizer V₄
and its odd outside class Z₄, since `(aⁱt)²=a⁴ⁱ`. All three order-16
groups have `κ=2·7+3·8+2·4=46`. These are centralizer isomorphism types,
not just orders; they follow directly from the presentations.
Different orders separate the two sizes;
involution counts 5,1 in order 8 and 9,1,5 in order 16 distinguish
respectively D₈,Q₈ and D₁₆,Q₁₆,SD₁₆. Prove the isomorphisms of the
dihedral presentations with `DihedralGroup 4` and `DihedralGroup 8`, and of
the quaternion presentations with `QuaternionGroup 2` and `QuaternionGroup 4`.
*Needs:* §0.2; Mathlib `DihedralGroup` and `QuaternionGroup`.

Literature remark: that these are all the nonabelian nilpotent groups with
at most nine classes is reported in the following form.

The reported exclusion of other nilpotent groups uses [VLnil85,
Example 1(b), printed p. 212; Theorem 2 and Examples 1–2, printed
p. 213]. In that reduction, a nilpotent group is the
direct product of its Sylow groups, and class numbers multiply. For an
odd prime p, a nonabelian group of order p³ has `k=p²+p−1≥11`;
for orders pᵐ with m≥4, the lower bound from d₄(p)=2p²−1 is at least 17.
For p=2, the order-32 lower bound `k≥11`, reported as d₅(2)=11
in Example 2, combines with Theorem 2 to exclude every order ≥32.
The paper cites Hall–Senior and Rodemich for this minimum.
Orders 8 and 16 have respectively k=5 and k∈{7,10}; a nontrivial
additional Sylow factor would multiply k≥5 by at least 2 and is excluded.

For each remaining 2-group P, let L be its number of complex linear
characters. The standard character comparison gives L=|P/P′|, a power
of 2 with L≤k. The character-degree sum gives
`|P|=Σχχ(1)²≥L+4(k−L)`. At (|P|,k)=(8,5) or (16,7), this forces L=4.
The reduction next uses [VLsocle86, Lemma 4, printed p. 88], reported to
classify the nonabelian 2-groups with |P/P′|=4 as dihedral, generalized
quaternion or semidihedral, citing Gorenstein, *Finite Groups*, printed
p. 194. The semidihedral family starts at order 16. The five-group table
above is derived from the presentations, not copied from either paper.

## Layer 3: nonsimple nonabelian models by socle type

### 3.1 Inversion groups with one class outside the socle

[VLsocle86, Theorem 1, printed p. 87] is reported to characterize α(G)=1
as `G=H⋊Z₂`, where H is a nontrivial abelian group of odd order whose
Sylow subgroups are elementary abelian and the involution acts by
inversion, with `k(G)=2+(|H|−1)/2`. Under k≤9 this gives |H|≤15 and the
following seven explicit models:

| k(G) | H in G=H⋊Z₂, with inversion action | Order of G | κ(G) |
|---|---|---|---|
| 3 | Z₃ | 6 | 8 |
| 4 | Z₅ | 10 | 16 |
| 5 | Z₇ | 14 | 28 |
| 6 | Z₃×Z₃ | 18 | 44 |
| 7 | Z₁₁ | 22 | 64 |
| 8 | Z₁₃ | 26 | 88 |
| 9 | Z₁₅ | 30 | 116 |

For cyclic H=Zₕ, use the presentation
`⟨a,t | aʰ=1, t²=1, tat⁻¹=a⁻¹⟩`. For H=Z₃×Z₃, use
`⟨a,b,t | a³=b³=t²=1, ab=ba, tat⁻¹=a⁻¹, tbt⁻¹=b⁻¹⟩`.
These are §0.2 case 2 with m=2: the identity has centralizer G; each
nonidentity h∈H represents the class {h,h⁻¹} and has centralizer H; all
elements outside H form one class, represented by t, with centralizer
⟨t⟩≅Z₂. Hence `κ(G)=k(G)+((|H|−1)/2)|H|+2=(|H|²+7)/2`. Prove S(G)=H:
every subgroup of prime order in H is normal, since t inverts it, so H is
the product of minimal normal subgroups. A normal subgroup containing an
outside element ut also contains `v(ut)v⁻¹(ut)⁻¹=v²≠1` for v≠1 in H, so a
minimal normal subgroup lies in H. Thus α(G)=1.
The order-18 entry has elementary abelian H; it is not the dihedral group
of order 18 of §3.4, whose cyclic kernel Z₉ is not elementary abelian. The
two groups have the same k and κ, so the presentation, not those numbers,
distinguishes them. The cyclic entries are Mathlib's `DihedralGroup h` for
h=3,5,7,11,13,15.
*Needs:* §0.2; FiniteGroupInvariants §§0.3, 0.7; Mathlib `DihedralGroup`.

That these seven groups are all the groups with α(G)=1 and k(G)≤9 rests on
the reported theorem; α=0 does not force G abelian, since nonabelian simple
groups also have G=S(G).

### 3.2 Models with two classes outside the socle

[VLsocle86, Theorem 2, printed pp. 88–90] is reported to classify the
groups with α(G)=2 in three cases: (a) a Frobenius group with complement C₃
and the specified elementary abelian Sylow actions, (b) C₄ or an inversion
extension H⋊C₄, and (c) C₂×(H⋊C₂), where H in (b),(c) is nontrivial abelian
of odd order with elementary abelian Sylow subgroups. For the bounded
constructions below, prove the presentations, socles, class families and
centralizer isomorphisms; they do not depend on the reported theorem.

Write Fₕ=H⋊⟨g⟩ with |g|=3 for case (a), Bₕ=Cₕ⋊⟨t⟩ with |t|=4
acting by inversion for case (b), and Eₕ=C₂×(Cₕ⋊C₂) for case (c).
The exact actions and presentations are fixed below.

| Case | Group | k(G) | Order of G | κ(G) |
| --- | --- | --- | --- | --- |
| (a) | F₄=(C₂×C₂)⋊C₃ ≅ A₄ | 4 | 12 | 14 |
| (a) | F₇=C₇⋊C₃ | 5 | 21 | 25 |
| (a) | F₁₃=C₁₃⋊C₃ | 7 | 39 | 65 |
| (a) | F₁₆=C₂⁴⋊C₃ | 8 | 48 | 94 |
| (a) | F₁₉=C₁₉⋊C₃ | 9 | 57 | 129 |
| (b) | B₃=C₃⋊C₄ | 6 | 12 | 32 |
| (b) | B₅=C₅⋊C₄ | 8 | 20 | 64 |
| (c) | E₃=C₂×(C₃⋊C₂) | 6 | 12 | 32 |
| (c) | E₅=C₂×(C₅⋊C₂) | 8 | 20 | 64 |

#### Frobenius actions, finite restriction and presentations

For case (a), write h=|H| and T(u)=gug⁻¹. The action is fixed-point-free.
Theorem 2(a), printed pp. 88–90, is reported to give the one-dimensional
eigenvalue and two-dimensional irreducible formulas. For p≡1 modulo 3 the nontrivial
C₃-action splits into the two nontrivial cube-root eigenvalues; for
p≡2 modulo 3 the polynomial X²+X+1 is irreducible and each Sylow
subgroup has even dimension over Fₚ. Exclude p=3: an order-three
linear transformation on a nonzero F₃-vector space has a nonzero
fixed vector, since (T−1)³=0.

The class formula k(Fₕ)=3+(h−1)/3 gives h≤19 for k≤9. The smallest
eligible 2-Sylow has order 4, and its next possible order is 16;
positive even-dimensional Sylows at p=5,11,17 already have orders
25,121,289. The remaining eligible primes below 20 are 7,13,19,
and only their first powers fit the bound. Distinct eligible Sylow
factors have product at least 4·7=28. Thus exactly
H=C₂²,C₇,C₁₃,C₂⁴,C₁₉ occur. The trivial kernel would give C₃ with
α=0. In particular, this case has k≥4.

Fix these actual presentations:

- F₄: `⟨x,y,g | x²=y²=g³=1, xy=yx, gxg⁻¹=y, gyg⁻¹=xy⟩`.
- F₇: `⟨a,g | a⁷=g³=1, gag⁻¹=a²⟩`.
- F₁₃: `⟨a,g | a¹³=g³=1, gag⁻¹=a³⟩`.
- F₁₆: generators `x₁,y₁,x₂,y₂,g`, with every kernel generator
  squaring to 1, all four commuting pairwise, `g³=1`,
  `gxᵢg⁻¹=yᵢ` and `gyᵢg⁻¹=xᵢyᵢ` for i=1,2.
- F₁₉: `⟨a,g | a¹⁹=g³=1, gag⁻¹=a⁷⟩`.

Prove uniqueness up to group isomorphism under this bound. Over F₂
there is one nontrivial irreducible C₃-module, of dimension two;
semisimplicity gives one copy for h=4 and two copies for h=16.
For h=7,13,19 the two allowable scalar roots are respectively
{2,4}, {3,9} and {7,11}; replacing g by g⁻¹ identifies the two
actions in each pair. No higher-dimensional odd-prime eigenspace
multiplicity fits h≤19. Our left-conjugation convention is compared
with the source's `uᵍ=g⁻¹ug` by inverting the chosen complement
generator where required. Prove the displayed relations present the
specified semidirect products, with the stated group orders and
socle H; the irreducible kernel summands are minimal normal
subgroups and generate H.

For each of these five groups, §0.2 case 3 with K=H and C=⟨g⟩≅C₃ gives
every class and centralizer:

- The identity has centralizer Fₕ.
- Each nonidentity kernel orbit `{u,T(u),T²(u)}`, counted once,
  has centralizer H. There are (h−1)/3 such classes.
- The two outside classes are Hg and Hg², represented by g and g²;
  each has centralizer `⟨g⟩≅C₃`.

Hence

`κ(Fₕ)=k(Fₕ)+((h−1)/3)h+6=(h²+26)/3`.

#### The two inversion families

Cases (b),(c), with class number k=h+3, are reported on printed
pp. 89–90. For nontrivial odd
H the bound k≤9 gives h≤6, so its elementary Sylow structure forces
H=C₃ or C₅. Thus both nonabelian families have k≥6.

For h=3,5, use the exact case-(b) presentation

`Bₕ=⟨a,t | aʰ=1, t⁴=1, tat⁻¹=a⁻¹⟩`.

The action has kernel `⟨t²⟩` and the socle is H×`⟨t²⟩`.
For each h provide these exhaustive class and centralizer families:

- The central singleton classes 1 and t² each have centralizer Bₕ.
- Inside H×`⟨t²⟩`, the pairs
  `{ut²ʲ,u⁻¹t²ʲ}` for nonidentity u∈H and j=0,1,
  with each inverse pair counted once, give h−1 classes.
  Every such centralizer is H×`⟨t²⟩≅H×C₂`.
- The classes Ht and Ht³, represented by t and t³, each have
  centralizer `⟨t⟩≅C₄`.

For h=3,5, use the exact case-(c) presentation

`Eₕ=⟨a,z,t | aʰ=z²=t²=1, za=az, zt=tz, tat⁻¹=a⁻¹⟩`.

Here z generates the extra C₂ factor and the socle is H×`⟨z⟩`.
Its exhaustive families are:

- The central singleton classes 1 and z each have centralizer Eₕ.
- The pairs `{u zʲ,u⁻¹ zʲ}` for nonidentity u∈H and j=0,1,
  counted once per inverse pair, give h−1 classes, with
  centralizer H×`⟨z⟩≅H×C₂` in every case.
- The classes Ht and zHt, represented by t and zt, each have
  centralizer `⟨z,t⟩≅C₂×C₂`.

Case (b) is §0.2 case 2 with m=4; case (c) is the product of C₂ with
§0.2 case 2 at m=2, by §0.2 case 1. The resulting class numbers and
values of κ are

`k(Bₕ)=k(Eₕ)=h+3`,

`κ(Bₕ)=κ(Eₕ)=2k+(h−1)(2h)+8=2h²+14`.

Thus h=3 gives k=6 and κ=32, whereas h=5 gives k=8 and κ=64. The centralizer
C₄ in (b) and C₂×C₂ in (c) must remain distinct despite their equal
class numbers.

#### Nonisomorphism, the existing abelian entry and scope

Prove the nine displayed nonabelian groups are pairwise
nonisomorphic. Within case (a) their orders differ. Within each
inversion family the orders distinguish h=3 from h=5; between the
two families at fixed h, their Sylow-2 types are C₄ and C₂×C₂.
At order 12, F₄≅A₄ has trivial center, whereas B₃ and E₃ have
center C₂. Thus the repeated order, k or κ values do not identify
any two of the entries.

Theorem 2(b) also includes the already listed abelian group C₄.
Its presentation is `⟨t | t⁴=1⟩`, its socle is `⟨t²⟩`, and it
has four singleton classes with centralizer C₄ each: α=2, k=4,
κ=16. Retain it in the abelian subtable once; it is a remark here,
not a tenth new nonabelian entry. The nontrivial-H assertion of
exactly two central classes in Bₕ is not applied to C₄. The
trivial-H specialization of case (c) is C₂×C₂ with α=0 and is
excluded.

These nine nonabelian entries together with that existing C₄
are explicit α=2 models. Their case list follows the reported theorem;
their presentations, socles and class-centralizer calculations are
derived here.
*Needs:* §§0.2, 2.1; CharacterTheory §8.1; FiniteGroupInvariants §§0.3, 0.7.

### 3.3 Solvable-socle and symmetric models with three classes outside the socle

[VLsocle86, Theorem 3(a)–(d), printed p. 90, with proof on pp. 91–92] is
reported to describe the groups with α(G)=3 in four cases. For the bounded
constructions below, prove each presentation and socle, and give exhaustive
conjugacy classes and centralizer isomorphisms. The odd-order auxiliary H
has elementary abelian Sylow subgroups, as in [VLsocle86, printed p. 87];
the trivial-H boundaries are checked separately.

#### Case (a): central C₃ times an inversion group

The reported case is (C₃×H)⋊C₂, where the involution fixes the first C₃
and inverts H. Thus G=C₃×Dih(H), the product (§0.2 case 1) of C₃ with
§0.2 case 2 at m=2. Its class number is k=3(h+3)/2, h=|H|, so k≤9 gives
h≤3, and for nontrivial H only H=C₃ fits. The H=1 specialization would be
C₆ with socle C₆ and α=0; it is excluded, although the formula k=6 still
holds there.

The bounded nontrivial model is C₃×S₃, order 18, with presentation
`⟨a,z,t | a³=z³=t²=1, za=az, zt=tz, tat⁻¹=a⁻¹⟩`.
Its socle is ⟨a,z⟩≅C₃×C₃. The exhaustive families are:

- Three central singleton classes zʲ, j=0,1,2: centralizer G.
- Three pairs {zʲa,zʲa⁻¹}: centralizer ⟨z,a⟩≅C₃×C₃.
- Three outside classes zʲHt, represented by zʲt:
  centralizer ⟨z,t⟩≅C₃×C₂≅C₆.

Hence k=9 and κ=3·9+3·9+3·6=72. For nontrivial general H the same
product model has 3 central classes, 3(h−1)/2 inverse-pair classes
with centralizer C₃×H, and 3 outside classes with centralizer C₆.
Thus κ=3k+(3(h−1)/2)(3h)+18=(9h²+63)/2, which is κ(C₃)κ(Dih(H)). The
socle and exactly three outside classes follow from the normal prime-order
subgroups of H and the inversion action.

#### Case (b): only the trivial auxiliary factor fits

The reported case is (A₅×H)⋊C₂, with A₅ extended to S₅ and H inverted. Its
class number is k=6+(5h−3)/2, h=|H|. The involution permutes the 5h classes
of A₅×H and fixes exactly the three classes (c,1) with c the class of 1,
(12)(34) or (123), so A₅×H contains 3+(5h−3)/2 classes of G; by Brauer's
permutation lemma the outer coset contains one class for each of the three
fixed classes. The bound k≤9 implies h≤9/5. Every nontrivial H of this type
has h≥3 and k≥12, so there are no bounded nontrivial-H entries.

For the trivial auxiliary factor h=1 the group is S₅, with k=7. This is
already listed in case (d), so it is counted once. The H=1 specialization
is admitted here because the reported proof has the alternative E=1 and S₅
is an explicit entry, not because H=1 is allowed in every case.

#### Case (c): Frobenius groups with complement C₄

Theorem 3(c), printed p. 90, is reported to require every nonidentity
complement element to act fixed-point-freely. At odd q≡1 modulo 4 the
Sylow action splits into eigenvalues i,−i with i²=−1; at q≡3 modulo 4,
X²+1 is irreducible and the Sylow dimension is even. The reported paired
action is zᵘ=w, wᵘ=z⁻¹. No nonzero 2-Sylow kernel is possible: an
order-two linear action in characteristic 2 has a nonzero fixed vector.

The class formula k=4+(h−1)/4 gives h≤21. The eligible odd primes
≡1 modulo 4 below the bound are 5,13,17, with only their first powers
fitting. Among primes ≡3 modulo 4, only 3²=9 fits; 7²,11²,19² already
exceed 21. Products of distinct eligible factors have minimum 5·9=45.
Thus precisely H=C₅,C₃²,C₁₃,C₁₇ fit. The formal H=1 gives C₄ with α=2
and is excluded. Nontrivial case (c) has k≥5.

Choose the left action T(v)=uvu⁻¹. For cyclic H use
`⟨a,u | aᵖ=u⁴=1, uau⁻¹=aʲ⟩` with the following exact parameters:

| H | p | j | j² modulo p | Order G | k | κ |
| --- | --- | --- | --- | --- | --- | --- |
| C₅ | 5 | 2 | −1 | 20 | 5 | 22 |
| C₁₃ | 13 | 5 | −1 | 52 | 7 | 58 |
| C₁₇ | 17 | 4 | −1 | 68 | 8 | 88 |

The two fourth roots are inverse; u↦u⁻¹ identifies the two actions. For
H=C₃² use `⟨x,y,u | x³=y³=u⁴=1, xy=yx, uxu⁻¹=y, uyu⁻¹=x⁻¹⟩`. Here T²=−1
on F₃². The irreducible C₄ representation with minimal polynomial X²+1
is unique, and fixed-point-freeness excludes the linear characters, so
this bounded action is unique up to kernel basis change and complement
inversion. Its group has order 36, k=6 and κ=36. These left actions are
compared with the right conjugation of the source by inverting the
complement generator where necessary.

For each group the socle is H: its irreducible kernel summands are
minimal normal subgroups. §0.2 case 3 with K=H and C=⟨u⟩≅C₄ gives all
classes and centralizers:

- Identity: centralizer G.
- Each orbit {v,T(v),T²(v),T³(v)}, v nonidentity in H, counted
  once: centralizer H; there are (h−1)/4 classes.
- Three outside classes Hu,Hu²,Hu³, represented by u,u²,u³:
  centralizer ⟨u⟩≅C₄ in each case.

Hence `κ=k+((h−1)/4)h+12=(h²+63)/4`. The rows (h,k,κ) are
(5,5,22),(9,6,36),(13,7,58),(17,8,88).

#### Case (d): symmetric groups and existing nilpotent entries

Theorem 3(d), printed p. 90, is reported to list S₅,S₄,D₈,Q₈, its proof on
pp. 91–92 identifying the A₅ extension, S₄ in the quotient-S₃ case and
D₈/Q₈ in the order-four quotient case. The tables below are elementary
cycle and presentation derivations.

For S₄ use adjacent transpositions s₁,s₂,s₃ with sᵢ²=1,
(s₁s₂)³=(s₂s₃)³=1 and (s₁s₃)²=1, compared with Mathlib's
`Equiv.Perm (Fin 4)`. Its socle is the normal Klein four subgroup
{1,(12)(34),(13)(24),(14)(23)}.

| Representative | Centralizer type | Order | k(centralizer) |
| --- | --- | --- | --- |
| 1 | S₄ | 24 | 5 |
| (12) | C₂ × C₂ | 4 | 4 |
| (12)(34) | D₈ | 8 | 5 |
| (123) | C₃ | 3 | 3 |
| (1234) | C₄ | 4 | 4 |

These five exhaustive cycle types give k(S₄)=5 and
κ(S₄)=5+4+5+3+4=21. Types 2,3,4 are exactly the three classes
outside the socle.

For S₅ use adjacent generators s₁,…,s₄ with sᵢ²=1, (sᵢsᵢ₊₁)³=1 for
i=1,2,3 and (sᵢsⱼ)²=1 for |i−j|≥2, compared with `Equiv.Perm (Fin 5)`.
Its socle is A₅.

| Representative | Centralizer type | Order | k(centralizer) |
| --- | --- | --- | --- |
| 1 | S₅ | 120 | 7 |
| (12) | C₂ × S₃ | 12 | 6 |
| (12)(34) | D₈ | 8 | 5 |
| (123) | C₃ × C₂=C₆ | 6 | 6 |
| (123)(45) | C₃ × C₂=C₆ | 6 | 6 |
| (1234) | C₄ | 4 | 4 |
| (12345) | C₅ | 5 | 5 |

These seven exhaustive cycle partitions give k(S₅)=7 and
κ(S₅)=7+6+5+6+6+4+5=39. Exactly the odd types 2, 3+2 and 4 lie outside
A₅, confirming α=3. This is the same S₅ as case (b) at h=1; S₄ occurs
only in case (d).

D₈ and Q₈ are the entries of §2.2 and are not counted again. For
`D₈=⟨a,t | a⁴=t²=1, tat⁻¹=a⁻¹⟩`, the socle is ⟨a²⟩≅C₂; the classes are
{1},{a²},{a,a⁻¹},{t,a²t},{at,a³t}, with centralizers G,G,C₄,C₂×C₂,C₂×C₂
respectively. For `Q₈=⟨a,b | a⁴=1, b²=a², bab⁻¹=a⁻¹⟩`, the socle is
⟨a²⟩≅C₂; the classes are {1},{a²},{a,a⁻¹},{b,b⁻¹},{ab,(ab)⁻¹}, with
centralizers G,G,⟨a⟩,⟨b⟩,⟨ab⟩, the last three C₄. Both have k=5,
κ=5+5+4+4+4=22 and three outside classes. Their involution counts (five
for D₈, one for Q₈) distinguish them despite equal k and κ.
*Needs:* §§0.2, 1.3, 2.2; CharacterTheory §8.1; FiniteGroupInvariants
§§0.3, 0.7; Mathlib `Equiv.Perm` and `alternatingGroup`.

### 3.4 Solvable-socle models with four classes outside the socle

[VLsocle86, Theorem 4, printed pp. 92–95] is reported to give a necessary
list for α(G)=4 and S(G) solvable. For the explicit constructions with
k(G)≤9, prove the displayed presentations, actions and socles, and give
exhaustive conjugacy classes and centralizer isomorphisms. The odd-order
auxiliary H has elementary abelian Sylow subgroups; write h₀=|H|.

#### Cases (a),(b): no bounded nontrivial-H entry

(a) is C₂²×Dih(H), the product (§0.2 case 1) of C₂² with §0.2 case 2 at
m=2. Write W=⟨y₁,y₂⟩≅C₂² and let y₃ be the inversion involution. All three
yᵢ commute and have order 2, and y₁hy₁⁻¹=y₂hy₂⁻¹=h, y₃hy₃⁻¹=h⁻¹. For
nontrivial odd H the socle is W×H, and the complete class families are:

- Four central singleton classes w, w∈W: centralizer G.
- Pairs {wh,wh⁻¹}, h nonidentity, each inverse pair counted once:
  2(h₀−1) classes, with centralizer W×H, of order 4h₀.
- Four outside classes wHy₃, represented by wy₃:
  centralizer W×⟨y₃⟩≅C₂³, of order and class number 8.

(b) is C₂×B(H), where B(H)=H⋊C₄ with inversion action, the product of C₂
with §0.2 case 2 at m=4. Its presentation adds commuting generators z₁,z₂
of orders 4 and 2 with z₁hz₁⁻¹=h⁻¹ and z₂hz₂⁻¹=h. The socle is
H×⟨z₁²,z₂⟩. There are four central classes represented by z₁²ʲz₂ˡ,
2(h₀−1) inverse-pair classes represented by hz₁²ʲz₂ˡ with centralizer
H×C₂², and four outside classes Hz₁z₂ˡ and Hz₁³z₂ˡ. Each outside
centralizer is ⟨z₁,z₂⟩≅C₄×C₂, of order and class number 8.

Both cases have k=2h₀+6 and κ=4k+2(h₀−1)(4h₀)+4·8=8h₀²+56. Nontrivial H
has h₀≥3, so k≥12: neither supplies a k≤9 entry. The H=1 specialization
in (a) is C₂³, whose socle is the whole group and α=0, so it is excluded.
The H=1 specialization in (b) is C₄×C₂, the abelian case (g), and is not
counted again. The class families above are for nontrivial H.

#### Case (c): t=0 is permitted, but not the trivial kernel

The reported case is G=(C₂×(C₂²)ᵗ×E)⋊C₃ with t≥0, E=1 or H, and
(t,E)≠(0,1). A central generator z of order 2 is fixed. With a generator g
of order 3, each F₂-block has the action xᵢ↦yᵢ, yᵢ↦xᵢyᵢ, and E has the
fixed-point-free C₃-action of §3.2. Put K=(C₂²)ᵗ×E and h₀=|K|. Then
G=C₂×(K⋊C₃), the product of C₂ with §0.2 case 3, and the socle is C₂×K.

The class formula is k=2(3+(h₀−1)/3); k≤9 gives h₀≤11/2. If t=0 and E is
a nontrivial odd H, the smallest eligible C₃-action kernel has order 7
(p≡1 modulo 3), or 25 for p=5; p=3 is excluded and the other p≡2 modulo 3
need positive even dimension. Thus there is no bounded t=0 case. If t≥1,
only t=1, E=1 fits. The excluded t=0, E=1 would give C₆ with α=0.

The single bounded group is C₂×A₄, of order 24. A presentation is
`⟨z,x,y,g | z²=x²=y²=g³=1, z central, xy=yx, gxg⁻¹=y, gyg⁻¹=xy⟩`.
The socle is ⟨z,x,y⟩≅C₂³. Its exhaustive families are two central
singletons 1,z with centralizer G; two nonidentity kernel orbits
zʲ{x,y,xy} with centralizer ⟨z,x,y⟩≅C₂³; and four outside classes
zʲKgˡ, j=0,1 and l=1,2, with centralizer ⟨z,g⟩≅C₆. Thus k=8 and
κ=2·8+2·8+4·6=56. In general κ=4(h₀²+26)/3, by §0.2 case 1.

#### Case (d): the cyclic-kernel group of order 18

The reported case is C₉⋊C₂ by inversion, `⟨a,t | a⁹=t²=1, tat⁻¹=a⁻¹⟩`,
Mathlib's `DihedralGroup 9`. Its socle is ⟨a³⟩≅C₃. By §0.2 case 2 the
classes are the identity, the inverse pairs {aⁱ,a⁻ⁱ}, i=1,2,3,4, and the
single outside class ⟨a⟩t, with centralizers G, C₉ for each pair, and
⟨t⟩≅C₂. Consequently k=6 and κ=6+4·9+2=44. Exactly the pairs i=1,2,4 and
the reflection class lie outside the socle, so α=4. This dihedral group of
order 18 has cyclic kernel C₉; it is not the elementary-kernel C₃²
inversion group of §3.1, despite equal order, k and κ. Its elements of
order nine distinguish it.

#### Case (e): complement C₅

The reported case is a Frobenius group with kernel S(G) and complement C₅.
Write h₀=|S(G)|. Since the socle is solvable, its Sylow groups are
elementary abelian. Fixed-point-freeness excludes p=5; the dimension of
each p-Sylow is a positive multiple of the multiplicative order of p
modulo 5, the factor degree of the fifth cyclotomic polynomial over Fₚ.
By §0.2 case 3 there are (h₀−1)/5 nonidentity kernel classes and four
complement classes, giving k=5+(h₀−1)/5 and h₀≤21.

For p=2 the minimum is 2⁴=16; for p=3,7,13,17 the minimum orders already
exceed 21; for p=19 the minimum is 19²; p=11 has degree one and minimum
11. Products of eligible factors exceed the bound. Thus only the kernels
C₁₁ and C₂⁴ fit. H=1 would give C₅ with α=0 and is not a Frobenius-kernel
entry.

For C₁₁ use `⟨a,g | a¹¹=g⁵=1, gag⁻¹=a³⟩`. The primitive fifth roots are
3,9,5,4 modulo 11; changing the complement generator identifies their
actions. For C₂⁴ use commuting involutions x₁,…,x₄ and g⁵=1, with
gx₁g⁻¹=x₂, gx₂g⁻¹=x₃, gx₃g⁻¹=x₄ and gx₄g⁻¹=x₁x₂x₃x₄. The fifth
cyclotomic polynomial is irreducible of degree four over F₂, so the
permitted action is unique. These kernels are irreducible modules and
equal the socles.

By §0.2 case 3 the classes and centralizers are: the identity, with
centralizer G; the nonidentity kernel orbits of size 5, with centralizer
the kernel; and four outside classes Kgʲ, j=1,…,4, with centralizer C₅.
Hence κ=k+((h₀−1)/5)h₀+20=(h₀²+124)/5.

| Kernel | Order G | k | κ |
| --- | --- | --- | --- |
| C₁₁ | 55 | 7 | 49 |
| C₂⁴ | 80 | 8 | 76 |

#### Case (f): complement Q₈ and exact two-dimensional modules

The reported case is a Frobenius group with kernel S(G) and complement Q₈.
The kernel has odd order: the central involution cannot act
fixed-point-freely on a nonzero F₂-vector space. On every
odd-characteristic kernel component that involution must act as −I. A
one-dimensional representation cannot have this property, since it kills
the commutator subgroup of Q₈. Semisimplicity applies because the
characteristic is coprime to 8.

By §0.2 case 3 with C=Q₈, the nonidentity kernel orbits have size 8, and
the four nonidentity classes of Q₈, its central involution and its three
inverse pairs, give four outside classes in G. Thus k=5+(h₀−1)/8, and k≤9
implies h₀≤33. Every occurring p-Sylow needs dimension at least two; the
only possible odd prime powers are 3²=9 and 5²=25. Dimension three at p=3
is also excluded: all constituents with central involution −I have even
dimension, by the quaternion algebra argument below. Products exceed 33.
H=1 gives Q₈ with α=3 and is excluded.

The actions are fixed as follows. Write
Q₈=⟨u,v | u⁴=1, v²=u², vuv⁻¹=u⁻¹⟩. On Fₚ² take the column-vector matrices
A=[[0,1],[−1,0]] for u and B=[[a,b],[b,−a]] for v, with (a,b)=(1,1) at
p=3 and (a,b)=(2,0) at p=5. In both fields a²+b²=−1, so A²=B²=−I and
AB=−BA, and these matrices give Q₈ faithfully. Every nonidentity image
either is −I or squares to −I; none has eigenvalue 1. Thus both actions
are fixed-point-free.

An explicit presentation for each G_p uses commuting x,y of order p and
the generators u,v above, with uxu⁻¹=y⁻¹, uyu⁻¹=x, vxv⁻¹=xᵃyᵇ and
vyv⁻¹=xᵇy⁻ᵃ. These relations specify K=Fₚ² additively and G_p=K⋊Q₈.

Prove bounded uniqueness of the action by the following algebra
argument. A fixed-point-free module factors through the algebra with
generators U,V satisfying U²=V²=−1 and UV=−VU, spanned by 1,U,V,UV. For
p=3 or 5 the displayed matrices make I,A,B,AB independent: their trace
pairing is diagonal with entries 2,−2,−2,−2. Thus this four-dimensional
algebra is M₂(Fₚ). Its simple module is Fₚ², unique up to isomorphism,
and every module is a sum of copies of it. This proves even dimension and,
within h₀≤33, one permitted two-dimensional module for each eligible
prime. The irreducible kernel is a minimal normal subgroup, so the socle
is K.

By §0.2 case 3 the classes and centralizers are:

- Identity: centralizer G_p.
- Each orbit of a nonzero kernel vector under Q₈, counted once:
  centralizer K; (h₀−1)/8 such classes.
- The class Ku²: centralizer Q₈, of class number 5.
- The classes K{u,u⁻¹}, K{v,v⁻¹}, K{uv,(uv)⁻¹}: centralizers ⟨u⟩, ⟨v⟩
  and ⟨uv⟩ respectively, each C₄.

Hence κ=k+((h₀−1)/8)h₀+5+3·4=(h₀²+175)/8.

| Kernel | Order G | k | κ |
| --- | --- | --- | --- |
| C₃² | 72 | 6 | 32 |
| C₅² | 200 | 8 | 100 |

Both have exactly four classes outside the socle.

#### Case (g) and nonduplication

C₄×C₂ is the abelian entry of §2.1, with presentation
`⟨s,z | s⁴=z²=1, sz=zs⟩`. Its socle is ⟨s²,z⟩≅C₂²; it has eight singleton
classes, all with centralizer G, so k=8, κ=64 and α=4. It is counted once,
in §2.1; case (b) at H=1 is the same group.

The bounded models are six nonabelian groups, C₂×A₄ (24,8,56), the
cyclic-kernel D₁₈ (18,6,44), C₁₁⋊C₅ (55,7,49), C₂⁴⋊C₅ (80,8,76),
C₃²⋊Q₈ (72,6,32) and C₅²⋊Q₈ (200,8,100), where the triples are
(order,k,κ), together with the abelian C₄×C₂. Different orders
distinguish these seven groups. Each constructed socle is abelian, so it
satisfies the solvability hypothesis of this section; nonsolvable socles
are the subject of §3.5. Prove the stated module-degree exclusions, the
quaternion algebra comparison and the exact class-centralizer
descriptions.
*Needs:* §§0.2, 2.1, 3.1, 3.2; CharacterTheory §8.1; FiniteGroupInvariants
§§0.3, 0.7; Mathlib `DihedralGroup`, `Polynomial.cyclotomic` and
`Matrix`.

### 3.5 Nonsolvable socles: M(9) and PGL(2,7)

[VLproperties86, Theorem 2 and Corollary, printed pp. 28–30] is reported to
give a necessary reduction for nonsolvable socles. This section constructs
the two nonsimple groups with nonsolvable socle and at most nine classes
that the reported Corollary names besides S₅: the twisted semilinear group
M(9) and PGL(2,7). The constructions and their invariants do not depend on
the reported theorem.

The minimal-normal-subgroup count β(G), the class number k(G), the number
α(G) of classes outside S(G) and the defect d(G)=k(G)−β(G) are four
different counts. The Corollary is reported to concern S(G) nonsolvable
with d≤8.

Prove the following reduction. If S(G) is nonsolvable and k≤9, then G is
nontrivial and has at least one minimal normal subgroup, so β≥1 and
d=k−β≤8. Also β≤k−1, since distinct minimal normal subgroups intersect
trivially and each contains a distinct nonidentity conjugacy class; hence
d≥1. This is a necessary condition for the Corollary's hypothesis, not an
equivalence with k≤9.

The reported Corollary, printed p. 29, lists seven simple groups
A₇,A₅,PSL(2,7),PSL(2,9),PSL(2,11),SL(2,8),PSL(2,13), together with
S₅, PGL(2,7), A₅×C₂ and the symbol M₉. SL(2,8) equals PSL(2,8), since the
scalar centre over F₈ is trivial. The seven simple groups are those of
Layer 1 and S₅ is in §3.3. A₅×C₂ has k=5·2=10 and is excluded by k≤9,
although it satisfies the defect condition: its two minimal normal
subgroups are A₅ and C₂, giving β=2 and d=8.

#### The twisted semilinear group M(9)

Use the explicit group G=M(9) of [PS20, §§1–3, printed pp. 1–6].
Take F=F₃[i] with i²=−1, σ(a)=a³, and ξ=1+i of order 8.
For A in GL₂(F), let ι(A) be 0 or 1 according as det(A) is a
square or nonsquare. Form K={(A,ι(A))} with multiplication
(A,r)(B,s)=(Aσʳ(B),r+s), and quotient by L={(cI,0): c∈F nonzero}.
Scalar multiplication changes the determinant by a square, so this is the
specified projective semilinear model, not a group chosen by its numerical
invariants. Its order is 9(9²−1)=720. The normal index-two subgroup
H=PSL₂(F₉) has order 360 and is simple. The faithful outer
automorphism description G=H⟨δσ⟩ gives C_G(H)=1; any
minimal normal subgroup disjoint from H would commute with H,
so H is the unique minimal normal subgroup and S(G)=H, β=1.

[PS20, Tables 1–2, printed pp. 4–6] gives exactly five untwisted
classes and three twisted classes. Its formula
k(M(q²))=(q+1)(q+5)/4 gives k(G)=8 at q=3, and α(G)=3.
Retain the actual representatives and derive each centralizer
isomorphism, not just its order:

| Class representative | Centralizer | k(centralizer) |
| --- | --- | ---: |
| identity | G | 8 |
| upper unipotent u | C₃×C₃ | 9 |
| projective involution w | SD₁₆ | 7 |
| a(ξ)=diag(ξ,ξ⁻¹) | C₈ | 8 |
| a(ζ), ζ of order 10 in F₈₁ | C₅ | 5 |
| [diag(ξ,1),1] | C₄ | 4 |
| [off(ξ,1),1] | C₈ | 8 |
| [off(ξ³,1),1] | C₈ | 8 |

Here off(a,b) has off-diagonal entries a,b. The source tables
supply the class exhaustion and centralizer orders. For the
isotypes, upper translations over F₉ form the order-9 unipotent
centralizer. Put x=[off(ξ,1),1], y=[off(1,1),0]. Then
x has order 8, y²=1, yxy=x³ and y is not in ⟨x⟩;
Thus ⟨x,y⟩=C_G(x⁴)≅SD₁₆; since x⁴ is conjugate to w,
C_G(w)≅SD₁₆. The split representative is x⁻² and
centralized by ⟨x⟩; its centralizer has order 8. For the nonsplit class use the F₉-rational companion matrix
[[0,-1],[1,ζ+ζ⁻¹]]: ζ⁹=ζ⁻¹ makes its trace lie in F₉.
Its projective order is 5. The twisted diagonal representative
has order 4, and the two twisted off-diagonal representatives
have order 8. Their cyclic subgroups therefore exhaust the
respective source centralizers of orders 5,4,8,8. Reuse the
existing SD₁₆ class count; do not infer an isotype from an order
without these explicit subgroups.

Hence κ(G)=8+9+7+8+5+4+8+8=57. This value is derived from the
centralizer table, not quoted from [PS20].

Remark on the name. [PS20, p. 1] traces the notation M(q²) to Passman
1968, p. 261, and identifies q=3 as the first member, of degree 10. If the
reported Corollary of [VLproperties86, printed p. 29] is granted, the
model has nonsolvable socle, β=1 and k−β=7≤8, and its order 720 differs
from that of every other group the Corollary names, so it is the group the
Corollary calls M₉. This identification is a remark resting on the
reported theorem, not a target. The model has socle PSL₂(F₉), not an A₅
socle, so it is not in the A₅-extension case of §3.3.

#### The groups PGL₂(F_q) for odd q

For every odd prime power q, let PGL₂(F_q)=GL₂(F_q)/{cI | c∈F_q nonzero},
of order q(q²−1). Prove its class list:

- the identity;
- one unipotent class, represented by U=[[1,1],[0,1]], with centralizer
  (F_q,+);
- the split regular classes, one for each eigenvalue ratio c∈F_q^×∖{1} up
  to c↔c⁻¹, represented by diag(c,1), with centralizer the split torus
  C_(q−1), except c=−1, whose centralizer is the dihedral normalizer of
  that torus, of order 2(q−1);
- the nonsplit classes, one for each nonidentity element of the quotient
  torus T_n=F_(q²)^×/F_q^× up to inversion, with centralizer T_n≅C_(q+1),
  except the involution of T_n, whose centralizer is the dihedral
  normalizer of T_n, of order 2(q+1).

Hence k(PGL₂(F_q))=1+1+(q−1)/2+(q+1)/2=q+2, and by §0.2 case 4 the two
dihedral centralizers have class numbers (q−1)/2+3 and (q+1)/2+3. The proof
is the eigenratio argument written out below at q=7, which does not use the
value of q: a projective centralizer preserves or swaps the two eigenlines,
a swap centralizes diag(c,1) exactly when c=c⁻¹, and the q-Frobenius
inverts T_n because η^q=norm(η)/η with norm(η) scalar.

**Checks.**
- q=3: k=5, the class number of S₄ (§3.3); the split involution has
  centralizer V₄, dihedral of order 4.
- q=5: k=7, the class number of S₅ (§3.3).
- q=7: k=9, the table below.

#### The group PGL(2,7)

This is the case q=7 of the preceding theorem. Use the actual model G=GL₂(F₇)/{cI | c∈F₇ nonzero}, with matrix
multiplication and the scalar quotient. This defines the group
independently of its order or class number. Its order is
((7²−1)(7²−7))/(7−1)=2016/6=336. The determinant modulo squares is
well defined on G, because scalar multiplication changes the determinant
by a square. Its kernel A is PSL₂(F₇), of index 2 and order 168. The proof
of the reported Corollary on printed p. 30 is reported to identify this
simple socle and G=PGL(2,7).
Use Mathlib `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`
in `Mathlib/LinearAlgebra/Projectivization/PSL/PSL2.lean`, with
`4 ≤ Nat.card F₇`, for simplicity of this actual PSL₂(F₇) model.

There is one minimal normal subgroup, A. Indeed A is normal
simple; any normal subgroup N disjoint from A commutes with A
because [N,A]⊆N∩A. The centralizer of
A in G is trivial: A contains upper and lower unipotent matrices
with off-diagonal entry 1. A projective centralizer of either
unipotent actually commutes with its matrix lift, since its
nonzero trace 2 forces the projective scalar factor to be 1.
Commuting with both upper and lower unipotents forces the lift
to be scalar. Hence no nontrivial minimal normal subgroup can
be disjoint from A, and every minimal normal subgroup meeting
A is A. Therefore β=1 and S(G)=A is nonsolvable.

#### Explicit split and nonsplit models

The split torus T_s consists of classes diag(c,1), c∈F₇ nonzero;
it is C₆, generated by D=diag(3,1). Its normalizer adds the swap
matrix W=[[0,1],[1,0]], giving C₆⋊C₂ by inversion,
the dihedral group D₁₂ of order 12.

For the nonsplit torus use F₄₉=F₇[θ]/(θ²+1), since −1
is a nonsquare in F₇. Multiplication by η=1+2θ in the
basis 1,θ has matrix N=[[1,5],[2,1]]. Its norm is 5, a
generator of F₇ nonzero, so η has order 48: for a divisor d
of 48, d/gcd(d,8)=6 forces d=48. Thus η generates F₄₉
nonzero and its class generates T_n=F₄₉ nonzero/F₇ nonzero,
a cyclic group of order 8.

The field Frobenius fixes 1 and negates θ, represented by
F=diag(1,−1). Since η⁷=norm(η)/η, it acts on the
quotient torus by inversion. Thus its normalizer is D₁₆ of
order 16, with actual presentation ⟨N,F | N⁸=F²=1,
FNF⁻¹=N⁻¹⟩ in projective classes. The split normalizer has
the analogous presentation ⟨D,W | D⁶=W²=1, WDW⁻¹=D⁻¹⟩.

#### Exhaustive conjugacy classes and centralizers

Every invertible two-by-two matrix is scalar, nontrivial Jordan,
split with two distinct eigenvalues, or nonsplit with irreducible
characteristic polynomial; these are the four class families of
CharacterTheory §9.1. Taking the scalar quotient gives the
following exhaustive projective types.

1. Scalars give the identity.
2. Nontrivial Jordan matrices give one unipotent class, represented
   by U=[[1,1],[0,1]]. All nonzero Jordan off-diagonal entries are
   conjugate by diagonal matrices. Its matrix centralizer has form
   [[c,b],[0,c]], and its nonzero trace excludes extra projective
   centralizers; quotienting scalars yields the additive F₇ group C₇.
3. Split regular classes are classified by eigenvalue ratio c≠1
   in F₇ nonzero modulo inversion. The ratio classes are {2,4},
   {3,5}, and {6}; choose diag(2,1),diag(3,1),diag(6,1).
   Except c=−1, commuting projectively preserves the two eigenlines,
   so the centralizer is T_s=C₆. Swapping them centralizes a
   projective class precisely when c=c⁻¹; for c=−1 the centralizer
   is the entire normalizer D₁₂.
4. Nonsplit classes are parametrized by T_n minus identity modulo
   inversion. With the generator N their exponent classes are
   {1,7},{2,6},{3,5},{4}. Representatives are N,N²,N³,N⁴.
   A regular projective centralizer preserves the two conjugate
   eigenlines, giving T_n=C₈. Frobenius swaps those eigenlines
   and centralizes precisely the involution N⁴, whose centralizer
   is D₁₆. A projective conjugacy is determined by eigenvalue ratio
   up to inversion; scalar rescaling and eigenline exchange account
   for exactly these identifications and no others.

The resulting full table is:

| Representative | Centralizer | Centralizer order | Class size | k(C_G(x)) |
| --- | --- | --- | --- | --- |
| 1 | G=PGL₂(7) | 336 | 1 | 9 |
| U | C₇ | 7 | 48 | 7 |
| diag(2,1) | C₆ | 6 | 56 | 6 |
| diag(3,1) | C₆ | 6 | 56 | 6 |
| diag(6,1), split involution | D₁₂ | 12 | 28 | 6 |
| N | C₈ | 8 | 42 | 8 |
| N² | C₈ | 8 | 42 | 8 |
| N³ | C₈ | 8 | 42 | 8 |
| N⁴, nonsplit involution | D₁₆ | 16 | 21 | 7 |

The class sizes total 1+48+56+56+28+42+42+42+21=336.
Together with the eigenratio classification this verifies k=9;
the sum alone is a consistency check, not a replacement for the
classification argument. By §0.2 case 4, k(D₁₂)=6 and k(D₁₆)=7.
The other centralizers are cyclic, so their k is their order.

#### Socle membership and κ

Squares in F₇ nonzero are {1,2,4}. The unipotent has determinant 1. The
split representatives have determinants 2,3,6, so only the first split
regular class lies in A. The norm of η is the nonsquare 5; thus Nʲ belongs
to A exactly when j is even. The four classes outside A are diag(3,1),
diag(6,1), N and N³. Therefore α=4, β=1, k=9 and the defect d=8. These
values are derived from the eigenratio classification and the
determinants; the reported printed p. 30 gives the same k and α.

The explicit centralizer table gives κ=9+7+2·6+6+3·8+7=65.

Prove the defect reduction, the class theorem for PGL₂(F_q) at every odd
q, the projective matrix and field models, the simplicity input, the torus
normalizers, the full eigenratio classification at q=7 and the exact
centralizers for both groups of this section.
*Needs:* §§0.2, 0.4, 1.1, 1.3, 2.2; CharacterTheory §9.1; FiniteGroupInvariants
§§0.3, 0.7; Mathlib `Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`,
`GaloisField` and `Matrix.GeneralLinearGroup`.

### 3.6 The ten models with three classes outside the socle

The ten explicit models with α=3 constructed in §3.3, §2.2 and §3.5 are:

| Model | Order | k | κ |
|---|---|---|---|
| C₃×S₃ | 18 | 9 | 72 |
| C₅⋊C₄, action 2 | 20 | 5 | 22 |
| C₃²⋊C₄, irreducible order-four action | 36 | 6 | 36 |
| C₁₃⋊C₄, action 5 | 52 | 7 | 58 |
| C₁₇⋊C₄, action 4 | 68 | 8 | 88 |
| S₄ | 24 | 5 | 21 |
| S₅ | 120 | 7 | 39 |
| D₈ | 8 | 5 | 22 |
| Q₈ | 8 | 5 | 22 |
| M(9), the twisted semilinear group | 720 | 8 | 57 |

Prove that their socles have exactly three classes outside them and that
they are pairwise nonisomorphic: distinct orders separate all entries
except D₈ and Q₈, whose involution counts distinguish them. This is a
statement about ten explicit models; that every group with k≤9 and α=3 is
one of them rests on the reported theorems of [VLsocle86, Theorem 3] and
[VLproperties86, Corollary] and is not a target.
*Needs:* §§2.2, 3.3, 3.5.

### 3.7 Models with five classes outside the socle

[CGR, Theorem 2, printed p. 13] lists `Z₇⋊Z₆`, of order 42, and `SL₂(F₃)`,
of order 24, with 44 and 42 primaries; these numbers are the values of κ
derived below. The bounded C₆ family supplies two further k≤9 models. For
all four, derive the actual models, socles, conjugacy classes and
centralizer isomorphisms.

#### Fixed-point-free C₆ complements

Let H be a nontrivial abelian group with elementary abelian Sylow
subgroups, and let `⟨g⟩≅C₆` act so that every nonidentity complement
element is fixed-point-free on H. With h=|H|, the nonidentity kernel
orbits have size six and the five nonidentity complement cosets are
single classes. Thus `k=6+(h−1)/6`, and k≤9 implies h≤19.

Exclude 2- and 3-Sylow kernel components: the complement subgroup
of order equal to the characteristic has a nonzero fixed vector on
any nonzero elementary abelian module. At other primes the C₆
representation is semisimple, and every eigenvalue has exact order
six, since a smaller order would fix a vector under a nonidentity
complement power. For p≡1 modulo 6 the primitive roots lie in Fₚ;
for p≡5 modulo 6 their degree is two, whose smallest eligible
kernel order is 5²=25. Among eligible primes at most 19, only
7,13,19 remain; higher powers and products exceed the bound.
Consequently this bounded family has exactly H=C₇,C₁₃,C₁₉.
The two primitive sixth roots at each prime are inverse, and
g↦g⁻¹ identifies the two actions. The trivial kernel would give
C₆ with α=0 and is excluded.

Fix the exact presentations

`Gₚ=⟨a,g | aᵖ=g⁶=1, gag⁻¹=aʲ⟩`

with these parameters:

| p | j | Inverse root | j³ modulo p | Order of Gₚ | k(Gₚ) | κ(Gₚ) |
| --- | --- | --- | --- | --- | --- | --- |
| 7 | 3 | 5 | −1 | 42 | 7 | 44 |
| 13 | 4 | 10 | −1 | 78 | 8 | 64 |
| 19 | 8 | 12 | −1 | 114 | 9 | 96 |

Prove that each j has order six and these presentations give the
specified semidirect products. Their normal kernel Cₚ is minimal
normal, and `C_(Gₚ)(Cₚ)=Cₚ`. A normal subgroup disjoint from Cₚ
would commute with it, so cannot be nontrivial. Thus the socle is
Cₚ, and the five outside coset classes give α(Gₚ)=5.

For every Gₚ give the following exhaustive classes and centralizers:

- The identity has centralizer Gₚ.
- Each orbit `{aⁱ,a^(ji),…,a^(j⁵i)}`, i≠0 modulo p, counted once,
  has centralizer Cₚ. There are (p−1)/6 such classes.
- The five classes Cₚgˡ, represented by gˡ for l=1,…,5, each
  have centralizer `⟨g⟩≅C₆`.

These are the families of §0.2 case 3 with K=Cₚ and C=⟨g⟩≅C₆, so

`κ(Gₚ)=k(Gₚ)+((h−1)/6)h+5·6=(h²+215)/6`.

#### SL₂(F₃) as Q₈⋊C₃

Use the actual determinant-one matrix group over F₃. A nonzero
first column has eight choices and the determinant-one equation
has three second-column solutions, so its order is 24. Take

`A=[[0,1],[−1,0]]`, `B=[[1,1],[1,−1]]`,
`t=[[0,1],[−1,−1]]`.

Prove the matrix identities
`A²=B²=−I`, `AB=−BA`, `t³=I`, `t≠I`,
`tAt⁻¹=B` and `tBt⁻¹=AB`.
They identify the actual normal quaternion subgroup
`Q₈={I,−I,±A,±B,±AB}`; t cyclically permutes A,B,AB and has
order three. Thus `⟨A,B,t⟩=Q₈⋊C₃` has order 24 and is all of
SL₂(F₃). Compare it with the exact presentation

`⟨u,v,t | u⁴=1, v²=u², vuv⁻¹=u⁻¹,
t³=1, tut⁻¹=v, tvt⁻¹=uv⟩`.

The relations reduce every word to a quaternion word times tʲ,
j=0,1,2, giving at most 24 elements. The matrix image has 24,
so the comparison is an isomorphism, rather than merely a
surjective representation.

Prove the socle is `{I,−I}≅C₂`. Commuting with A and B forces
a matrix to be scalar, so the centralizer of Q₈ in SL₂(F₃) is
{I,−I}. The only normal subgroups of the whole group contained
in Q₈ are 1,{I,−I},Q₈: conjugation by t permutes the three
cyclic order-four subgroups. A minimal normal subgroup disjoint
from Q₈ would commute with it and lie in its centralizer;
a minimal normal subgroup meeting Q₈ lies in Q₈. Hence {I,−I}
is the unique minimal normal subgroup.

Inside Q₈ the six noncentral elements form one conjugacy class:
Q₈ conjugation supplies the inverse pairs, and t permutes them.
Its representative A has centralizer `⟨A⟩≅C₄`. The remaining
sixteen elements have four class representatives t,−t,t²,−t²,
each with centralizer `⟨−I,t⟩≅C₆`. Indeed t is nontrivial
unipotent in characteristic three; every commuting matrix has
form `cI+b(t−I)` with `(t−I)²=0`, and determinant c².
In SL₂(F₃), c=±1 and b∈F₃, giving exactly six matrices and
the displayed cyclic subgroup. The same centralizer applies
to all four representatives.

The abelian quotient by Q₈ distinguishes the two outside cosets;
within either coset, tʲ and −tʲ have distinct traces 2 and 1 in F₃.
Each class therefore has size 24/6=4, and the four classes fill
both cosets. This gives every class and centralizer:

| Representative | Class size | Element order | Centralizer type | k(C_G(x)) |
| --- | --- | --- | --- | --- |
| I | 1 | 1 | SL₂(F₃) | 7 |
| −I | 1 | 2 | SL₂(F₃) | 7 |
| A | 6 | 4 | C₄ | 4 |
| t | 4 | 3 | C₆ | 6 |
| −t | 4 | 6 | C₆ | 6 |
| t² | 4 | 3 | C₆ | 6 |
| −t² | 4 | 6 | C₆ | 6 |

The class arguments and sizes `1+1+6+4+4+4+4=24` give k=7.
Only the first two classes lie in the socle, so α=5. The exact
centralizer sum is `κ=2·7+4+4·6=42`, agreeing with [CGR].

#### Distinctness

These four models have different orders 42, 78, 114 and 24. At order 24,
SL₂(F₃) has k=7, distinguishing it from S₄ with k=5 and C₂×A₄ with k=8;
its matrix model and presentation give the group identifications. The
scope is these explicit models and the bounded fixed-point-free C₆
family; other groups with α=5 are not classified here.
*Needs:* §§0.2, 0.4, 2.2; CharacterTheory §8.1; FiniteGroupInvariants
§§0.3, 0.7; Mathlib `Matrix.SpecialLinearGroup`.

### 3.8 Four models with five or six classes outside the socle

The following are complete class-centralizer targets for four concrete
groups with α=5 or α=6. Their derivations are elementary matrix,
Frobenius and direct-product arguments; they do not classify any row of
the §0.4 table.

#### GL₂(F₃): eight classes, α=6 and κ=56

Use Mathlib's `GL (Fin 2) (ZMod 3)` and specialize the class
parametrization of CharacterTheory §9.1 at q=3, with its
`TauCeti.card_conjClasses_GL2` count of q²−1=8 classes and its
representative and centralizer-size comparisons; the isotype and
class-number comparisons below are new. Rational canonical
form gives exactly two scalar classes I and −I, two nonscalar repeated-root
Jordan classes J₁ and J₋₁, one distinct-root split class diag(1,−1),
and three irreducible-quadratic companion classes. The monic irreducible
quadratics are X²+1, X²+X−1 and X²−X−1: each has no F₃ root, and these
are all three because the six elements of F₉ outside F₃ form three
Frobenius pairs. Every invertible 2×2 matrix has exactly one of these
rational canonical forms, so this is an exhaustive class argument.

| Representative type | Number of classes | Centralizer type | Centralizer order | Centralizer class number | Class size |
|---|---|---|---|---|---|
| I, −I | 2 | G | 48 | 8 | 1 |
| J₁, J₋₁ | 2 | C₆ | 6 | 6 | 8 |
| diag(1,−1) | 1 | C₂×C₂ | 4 | 4 | 12 |
| Three irreducible companions | 3 | C₈ | 8 | 8 | 6 |

The Jordan centralizer consists of aI+bN with a∈F₃× and b∈F₃;
its multiplication identifies it with C₂×C₃≅C₆. The split centralizer
is the diagonal unit group F₃××F₃×. An irreducible companion has
centralizer F₉×≅C₈, including for the companion whose own order is four.
Thus the sizes sum to 2+16+12+18=48 and
κ=2·8+2·6+4+3·8=56.

The scalar subgroup Z≅C₂ is the unique minimal normal subgroup.
One proof uses the faithful projective action on the four lines of F₃²,
which gives G/Z≅S₄, together with the determinant-one subgroup of order
24 and its normal quaternion subgroup Q₈. The inverse image of the
normal Klein four subgroup of S₄ is Q₈: its three projective involutions
lift to matrices squaring to −I. If a minimal normal subgroup distinct
from Z existed, it would intersect Z trivially; its injective normal
image in S₄ would contain the Klein four subgroup, forcing an involution
in Q₈ outside Z, which does not exist. Hence β=1, the socle is Z, its two
central elements give γ=2, and α=8−2=6. Prove the projective action,
quaternion inverse image and normal-image assertions explicitly; the
value of κ does not need this socle identification.

#### C₂³⋊C₇: eight classes, α=6 and κ=58

Take the additive group of F₈ and let F₈×≅C₇ act by multiplication.
Every nonidentity multiplier fixes only zero, so this is §0.2 case 3
with K=C₂³ and C=C₇. The seven nonzero kernel
elements form one conjugacy class, with centralizer C₂³. For each of the
six nonidentity complement elements, its full coset is one conjugacy
class: the map x↦(1−b)x is bijective. Its centralizer is the corresponding
cyclic complement C₇. Along with the identity these are all eight classes.
Their sizes are 1,7 and six copies of 8, summing to 56, and
κ=8+8+6·7=58.

The kernel is irreducible under C₇, since the orbit of every nonzero
vector is all seven nonzero vectors, so it is a minimal normal subgroup.
Any distinct minimal normal subgroup would commute with it, whereas
its centralizer in G is exactly the kernel; thus no such subgroup exists.
The socle has the identity and the one nonzero-kernel class, so β=1,
γ=2 and α=6.

#### S₃×S₃: nine classes, α=5 and κ=64

This is §0.2 case 1 for two copies of S₃.
In S₃ use representatives 1, (12) and (123), whose centralizers are
S₃, C₂ and C₃, with class numbers 3,2,3 and class sizes 1,3,2.
The nine ordered pairs give all conjugacy classes of the direct product;
their literal centralizers are the nine products of the stated types.
Therefore k=3·3=9 and κ=(3+2+3)²=64. Product class sizes sum to
(1+3+2)²=36. The socle is A₃×A₃≅C₃²; its four classes are the pairs
of identity or 3-cycle classes. The two factors are its distinct minimal
normal subgroups, so β=2, γ=4 and α=5.

#### The dihedral group of order 24: nine classes, α=5 and κ=86

Use ⟨a,b | a¹²=b²=1, bab⁻¹=a⁻¹⟩, Mathlib's `DihedralGroup 12`; this is
§0.2 case 4 with n=12. Its two central classes are 1 and a⁶,
with centralizer G and k(G)=9. Five noncentral rotation classes are
{aʲ,a⁻ʲ}, 1≤j≤5, with centralizer C₁₂. The two reflection classes,
represented by b and ab, each have size six and centralizer
⟨a⁶,aʲb⟩≅C₂×C₂. These classes exhaust the presentation's rotations
and reflections. Their sizes sum to 2+5·2+2·6=24, and
κ=2·9+5·12+2·4=86.

The two minimal normal subgroups are ⟨a⁶⟩≅C₂ and ⟨a⁴⟩≅C₃.
Every normal subgroup meeting the reflections has a nontrivial rotation
commutator; a minimal such subgroup cannot be disjoint from the rotation
subgroup. Minimal normal subgroups inside C₁₂ are exactly its prime-order
subgroups. Hence the socle is ⟨a²⟩≅C₆, with classes 1, a⁶,
{a²,a¹⁰} and {a⁴,a⁸}; β=2, γ=4 and α=5.
*Needs:* §§0.2, 0.4, 2.2, 3.3; CharacterTheory §9.1; FiniteGroupInvariants
§§0.3, 0.7; Mathlib `Matrix.GeneralLinearGroup` and `DihedralGroup`.

## Scope and ownership

This roadmap owns the explicit models above: their presentations or
matrix and permutation models, orders, socles, exhaustive conjugacy
classes, centralizer isomorphisms, class numbers of the centralizers and
the values of κ. It owns the class-number order bound and the finiteness
theorem of §0.1, the reusable
class families of §0.2, the centred-group order bounds
and the implication κ(G)≤50 ⇒ k(G)≤9 of §0.3, and the socle-parameter
bounds of §0.4. It does not own a classification of all finite groups with
at most nine classes, or of any socle slice: those are the literature
results of [VL85, VL86], [VLsocle86], [VLproperties86], [VLnil85] and
[Landauer], cited as remarks. Minimal normal subgroups and socles belong to
FiniteGroupInvariants; Frobenius kernels and complements and the classes
of GL₂(F_q) belong to CharacterTheory. Characters of these groups and of
their centralizers, the Drinfeld double and its modular data belong to
HopfBraidingAndDoubles, which consumes κ as the number of simple modules
of the double. QuasiHopfAlgebrasAndTwists §4.4 and HopfBraidingAndDoubles
§3.7 apply the order bound of §0.1 and do not prove it again.

## Exact supplier contracts

### From Mathlib

Use `ConjClasses`, `Subgroup.centralizer`, `Subgroup.center`,
`Set.centralizer_prod` in `Algebra/Group/Center.lean` (the product
centralizer identity of §0.2 case 1, via its singleton specialization),
`sum_conjClasses_card_eq_card` in `GroupTheory/ClassEquation.lean`,
`MulAction.card_orbit_mul_card_stabilizer_eq_card_group`,
`commGroupOfCyclicCenterQuotient`, `SemidirectProduct`, `DihedralGroup`
(with `DihedralGroup.card_conjClasses_odd` and
`DihedralGroup.center_eq_closure_of_even_ne_two`), `QuaternionGroup`,
`Equiv.Perm` with `Equiv.Perm.cycleType`, `Equiv.Perm.sign`,
`Equiv.Perm.card_isConj_eq` and `Equiv.Perm.nat_card_centralizer` in
`GroupTheory/Perm/Centralizer.lean` and
`Equiv.Perm.centralizer_le_alternating_iff` in
`GroupTheory/SpecificGroups/Alternating/Centralizer.lean`,
`alternatingGroup` with `alternatingGroup.isSimpleGroup` and
`alternatingGroup.isConj_of`,
`Matrix.GeneralLinearGroup`, `Matrix.SpecialLinearGroup`,
`Matrix.ProjectiveSpecialLinearGroup` with
`Matrix.ProjectiveSpecialLinearGroup.rank_two_simple`, finite fields and
`GaloisField`, and `Polynomial.cyclotomic`.

### From Tau Ceti

At the pinned commit, `ConjClasses.prodEquiv` and `ConjClasses.natCard_prod`
(`TauCeti/Algebra/Group/Conj/Prod.lean`) supply the classes and class number
of a direct product, used by §0.2 case 1, and
`TauCeti.card_conjClasses_dihedralGroup_even`
(`TauCeti/GroupTheory/SpecificGroups/Dihedral/Basic.lean`) supplies the even
dihedral class number, used by §0.2 case 4.

### From FiniteGroupInvariants

Section 0.3 supplies `IsMinimalNormal` and the facts that distinct minimal
normal subgroups intersect trivially and commute; §0.7 supplies the socle
as the join of the minimal normal subgroups; §0.9 supplies the invariant
factors used for the abelian list of §2.1.

### From CharacterTheory

Section 8.1 supplies `TauCeti.IsFrobeniusComplement`, the Frobenius
kernel and its complement property, used by §0.2 case 3. Section 9.1
supplies the four class families of `GL₂(F_q)`, with
`TauCeti.card_conjClasses_GL2`, specialized in §§1.1, 3.5 and 3.8.

## References

**Source limitation.** [CGR] Theorem 2 and its proof on printed pp. 13–14,
[Landauer] printed p. 3 and Table I on printed p. 50, and [PS20] printed
pp. 1–6 are the source locators read for this roadmap, as is [Landau03]
printed pp. 674–676, read in the Göttingen digitization. The full texts of
[VLnil85], [VLsocle86] and [VLproperties86], and the tables of [VL85, VL86],
were not read; their theorem and page locators below are reported, and the
sentences citing them say so. No target depends on these unread texts:
every model, class list and centralizer above is derived from its own
presentation, and the order bound of §0.1 is proved from the class
equation.

- [CGR] A. Coste, T. Gannon and P. Ruelle, *Finite Group Modular Data*,
  [hep-th/0001158v2](https://arxiv.org/abs/hep-th/0001158v2),
  18 February 2000. Theorem 2 on printed p. 13 lists `Z₇⋊Z₆` and
  `SL₂(F₃)` among its groups; the proof on printed p. 14 states the values
  ℓ(2)=2, ℓ(3)=3, ℓ(4)=4 and ℓ(5)=8 used in §0.3.
- [Landau03] E. Landau, *Über die Klassenzahl der binären quadratischen
  Formen von negativer Discriminante*, Math. Ann. 56 (1903), 671–676,
  [DOI 10.1007/BF01444311](https://doi.org/10.1007/BF01444311),
  [Göttingen digitization](https://gdz.sub.uni-goettingen.de/id/PPN235181684_0056).
  Printed p. 674 introduces the class equation `n=ν₁+⋯+ν_h` and treats
  `h=1,2`; p. 675 rewrites it as `Σ_i 1/g_i=1` with `g₁=n` and bounds the
  `g_i` recursively; p. 676 concludes that only finitely many groups have
  a given class number. Used in §0.1.
- [Landauer] C. A. Landauer, *Simple Groups with 9, 10, and 11 Conjugate
  Classes*, PhD thesis, California Institute of Technology, 1973
  (submitted 11 July 1972),
  [primary thesis](https://thesis.caltech.edu/10668/01/Landauer_CA_1973.pdf).
  Printed p. 3 states the nine-class nonabelian simple-group theorem;
  Table I, printed p. 50, lists the nonabelian simple groups with at most
  eleven classes. Sections 2–4 give its group-theoretic inputs,
  class-equation search and centralizer and elimination arguments. The
  centralizer tables of §§1.1–1.2 are derived here, not taken from the
  thesis.
- [PS20] S. Pavlíková and J. Širáň, *Characters of twisted fractional
  linear groups*, [arXiv:2009.12963v1](https://arxiv.org/abs/2009.12963v1),
  27 September 2020. Printed pp. 1–2 define M(q²) and its semilinear
  matrix quotient; p. 1 traces the notation to Passman 1968, p. 261.
  Tables 1–2, printed pp. 4–6, give the conjugacy-class exhaustion and the
  centralizer orders; §3, p. 6, gives k=(q+1)(q+5)/4. The q=3 centralizer
  isotypes and κ=57 are derived in §3.5.
- [VLnil85] A. Vera López, *The Number of Conjugacy Classes in a Finite
  Nilpotent Group*, Rendiconti del Seminario Matematico della Università
  di Padova 73 (1985), 209–216,
  [primary article](https://www.numdam.org/item/RSMUP_1985__73__209_0.pdf).
  Reported locators: Example 1(b), printed p. 212, for the nonabelian p³
  and p⁴ class counts; Theorem 2 and Examples 1–2, printed p. 213, for the
  order reductions and the low-order minima, with references to
  Hall–Senior and Rodemich. Cited in the literature remark of §2.2.
- [VLsocle86] A. Vera López, *Grupos finitos con un número pequeño de
  clases de conjugación fuera del socle*, Revista de la Real Academia de
  Ciencias Exactas Físicas y Naturales 80 (1–2) (1986), 87–95,
  [primary article](https://dmle.icmat.es/pdf/RRACEFN_1986_80_01-02_11.pdf),
  [bibliographic record](https://eudml.org/doc/42759).
  Reported locators: Theorem 1, printed p. 87, characterizing α=1 (§3.1);
  Lemma 4, printed p. 88, on 2-groups with |P/P′|=4 (§2.2); Theorem 2,
  printed pp. 88–90, for α=2 (§3.2); Theorem 3(a)–(d), printed p. 90, with
  proof on pp. 91–92, for α=3 (§3.3); Theorem 4, printed pp. 92–95, for α=4
  with solvable socle (§3.4).
- [VLproperties86] A. Vera López, *Dos propiedades relativas al problema
  de la clasificación de los grupos finitos por el número de clases de
  conjugación y el de normales minimales*, Revista de la Real Academia de
  Ciencias Exactas Físicas y Naturales 80 (1–2) (1986), 27–30,
  [primary article](https://dmle.icmat.es/pdf/RRACEFN_1986_80_01-02_04.pdf),
  [bibliographic record](https://eudml.org/doc/42752).
  Reported locators: printed p. 27 defines β; Theorem 2 and the Corollary,
  printed pp. 28–30, concern the defect k−β for nonsolvable socles, and
  printed p. 30 treats PGL(2,7) (§3.5).
- [VL85] A. Vera López and J. Vera López, *Classification of finite groups
  according to the number of conjugacy classes*, Israel J. Math. 51
  (1985), 305–338, [DOI 10.1007/BF02764723](https://doi.org/10.1007/BF02764723).
- [VL86] A. Vera López and J. Vera López, *Classification of finite groups
  according to the number of conjugacy classes II*, Israel J. Math. 56
  (1986), 188–221, [DOI 10.1007/BF02766124](https://doi.org/10.1007/BF02766124).
  [VL85] and [VL86] are the general classification of the groups with at
  most nine classes, cited as [CGR] reference [35].
