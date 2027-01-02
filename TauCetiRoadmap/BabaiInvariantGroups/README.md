# Roadmap: Babai invariant groups

**Summary.** Suppose two undirected Cayley graphs on the same finite group are
isomorphic. Fix a positive degree and sum each irreducible complex character
of that degree over the connection set. A group is *Babai invariant* if the
set of resulting numbers is the same for the two graphs, for every degree
and every such isomorphism. The connection sets may fail to generate the
group. Even two graphs that are disjoint unions of edges can detect failure.

The main target is a necessary and sufficient condition for any finite
group. Embed it twice as a complement to the same core-free subgroup of a
finite group. Sum each nonprincipal character on each double coset paired
with its inverse. For every row of the first copy, form one linear factor
for each row of the same degree on the second copy, with coefficients the
differences of those sums. The group is Babai invariant exactly when every
such product vanishes with commuting variables whose squares are one.
One nonzero coefficient witnesses failure.

[Graph symmetry and Cayley graphs](../GraphSymmetryAndCayleyGraphs/README.md)
supplies the dictionary between regular actions and connection sets.
[Character theory](../RepresentationTheory/CharacterTheory/README.md)
supplies the irreducible rows and their degrees.
[Analysis of Boolean functions](../BooleanFunctionAnalysis/README.md)
supplies the Walsh basis for the coefficient calculation.

The first layer fixes the character sets and removes the principal row.
The next two layers develop the regular-action reduction and the coefficient
calculus independently. The fourth combines them into a test on permutations.
The last layer passes between these permutations and abstract factorizations.

## Conventions

Write $G$ for a finite group of order $n$. An admissible connection set is
$S\subseteq G\setminus\{1\}$ with $S^{-1}=S$. Use right steps, so $x$ and $y$
are adjacent if $x^{-1}y\in S$, and left multiplication acts by automorphisms.
Graph isomorphisms are arbitrary vertex bijections preserving adjacency in
both directions. The complement of a connection set is relative to
$G\setminus\{1\}$. Products of permutations act rightmost first.

Characters are ordinary complex characters. A row is a character as a
function on the group. In a set of sums, repetitions count once. Use ordered
pairs throughout. An inclusion proved for all ordered pairs gives equality
by interchanging the two entries. Use finite types in an arbitrary common
universe, and transport statements along group isomorphisms. The prototype
takes the ambient groups in `Type` in the final equivalence.

## Layer 0: Character sums on Cayley graphs

### 0.1 Admissible sets and the degree filter

For each admissible $S$, prove the adjacency formula for `SimpleGraph.mulCayley S`.
For the left regular action, recover $S$ as `TauCeti.cayleySet` at $1$.
Compute the valency at every vertex, identify complements, and prove that
an isomorphism preserves valency and is also an isomorphism of complements.

Define $M_d(S)$ as the image of the degree-$d$ part of
`TauCeti.irreducibleCharacters ℂ G` under $\chi\mapsto\sum_{s\in S}\chi(s)$.
Prove agreement with the trace formula using simple finite-dimensional
representations. Prove that this set is finite and empty in degree zero
or any absent degree. Define Babai invariance by equality of $M_d$ for all
positive $d$ on every isomorphic pair. Show it suffices to check degrees
occurring in the character table.

*Needs:* Mathlib `SimpleGraph.mulCayley_adj` and `SimpleGraph.Iso`,
Tau Ceti `SimpleGraph.mem_cayleySet_iff` and `TauCeti.irreducibleCharacters`.

**Checks.** For the empty connection set a present degree gives $\{0\}$
and an absent one gives $\varnothing$. For the full admissible set on
$C_3$ the degree-one set is $\{2,-1\}$, although the eigenvalue $-1$ occurs
twice. For the trivial group the only admissible set is empty.

### 0.2 Transport and the principal character

Transport the sums along a group isomorphism by pullback of characters.
Prove that pullback preserves irreducibility, degree and the principal
character, and gives a bijection on each row set. Deduce invariance of the
BI property under group isomorphism. In particular a pair carried into
one another by an automorphism of $G$ passes every degree test.

Write $M_d^*(S)$ for the image after removing the principal row. For each
nonprincipal row $\chi$ of degree $d$, prove
$\sum_{s\in S^c}\chi(s)=-d-\sum_{s\in S}\chi(s)$ by orthogonality.
Prove that BI is equivalent to equality of the reduced sets for every
isomorphic pair. In degree one a discrepancy can be hidden by the common
valency $k$. Passing to complements sends the missing value $k$ to $-1-k$,
which cannot equal the new valency. Explicitly apply the hypothesis to
both graphs and their complements.

*Needs:* §0.1, Mathlib character orthogonality and transport along a
multiplicative equivalence, Tau Ceti `Representation.character_comp`.

**Check.** For the trivial group $M_1^*(\varnothing)$ is empty. Deleting the
number $|S|$ from $M_1(S)$ is in general wrong. For $C_2$ with $S$ empty
the nonprincipal row still gives zero.

## Layer 1: Two regular actions on one set

### 1.1 Labellings and minimal joins

For a bijection $p:G\to V$ let $R_p$ be the conjugate of the left regular
action through $p$. Prove $G\simeq R_p$ and sharp transitivity. For a graph
$X$ on $V$, characterize labellings $p$ giving a Cayley description by
$R_p\leq\operatorname{Aut}(X)$. Recover the unique connection set at $p(1)$.
If $R_p=R_q$ for two descriptions of $X$, compose one labelling with a
regular translation to align the identity vertices. Show that the resulting
change of labels is an automorphism of $G$ taking one set to the other.

Write $K=\langle R_p,R_q\rangle$. Call the pair eligible when for every
$k\in K$ the join of $R_p$ and $kR_qk^{-1}$ is $K$ and these subgroups
are distinct. Given isomorphic graphs whose sets are unrelated by any group
automorphism, fix the first description. Choose the second among labellings
of the **same graph with the same second connection set** minimizing the
join under inclusion. Show that replacing $q$ by $kq$ gives another such
labelling and a subgroup of the old join. Minimality proves the generation
condition. Equality of the two regular copies would give the excluded
automorphism. Deduce eligibility, also after replacing $q$ by $kq$.

*Needs:* §0.2, Mathlib `Equiv.Perm`, subgroup joins and
`Set.Finite.exists_minimalFor`, Tau Ceti `SimpleGraph.inv_mul_mem_cayleySet_iff`.

### 1.2 Unordered orbits and simultaneous connection sets

For any permutation group $K$ on a finite set $V$, use its orbits on
unordered pairs of distinct vertices. Prove that these orbits partition
the edges of the complete graph. Represent them by two-element subsets
or by the orbits of ordered pairs with reversal included. Give the
equivalence of the two descriptions. Prove that unions of orbits are in
bijection with $K$-invariant simple graphs, with complements corresponding
to the opposite choices.

For $R_p\leq K$, send $g\ne1$ to the orbit of $\{p(1),p(g)\}$. Prove that
inversion fixes this label. Recover the connection set from any selection
of orbits. For two regular subgroups contained in $K$, the resulting
Cayley graphs are isomorphic via the change of vertex labels. Conversely,
every pair of descriptions in §1.1 arises from one selection for its join.

*Needs:* §1.1, Mathlib finite orbits, unordered pairs and simple graphs.

**Check.** In the regular action of $C_3$ the two nonidentity elements give
one colour. Treating oriented pairs separately would also permit a selection
that gives a directed cycle.

## Layer 2: Products of linear forms on the sign cube

### 2.1 Coefficients and evaluation

For finite $I$ use `TauCeti.walsh` on $I\to\mathbb Z/2$ with complex
coefficients. Deduce inversion and uniqueness from the real expansion by
taking real and imaginary parts. For $U\subseteq I$ write $e_U$ for the
Walsh character of $U$. Prove the multiplication rule
$e_U e_V=e_{U\triangle V}$ after scalar extension.

Given a list of linear forms $\sum_i a_{ji}e_{\{i\}}$, compute coefficients
of the product starting from $c_\varnothing=1$ and zero elsewhere.
Multiplying by the next row gives

$$
c'_U=\sum_{i\in I}a_{ji}\,c_{U\triangle\{i\}}.
$$

Prove the evaluation formula at every point, independence of row order
and compatibility with reindexing coordinates. After $b$ factors prove
$c_U=0$ unless $|U|\le b$ and $|U|\equiv b\pmod 2$.

*Needs:* Mathlib finite products and symmetric difference, Tau Ceti
`TauCeti.walsh_mul_walsh` and `TauCeti.sum_walshCoeff_mul_walsh`.

**Checks.** The empty product has constant coefficient one, even when
$I$ is empty. Two identical one-coordinate factors with coefficient $a$
give the constant $a^2$. Two distinct unit coordinates give a single
two-element support.

### 2.2 A coefficient test for inclusion of values

For a finite family of vectors $v_j$ and one vector $u$ on $I$, apply
§2.1 to $a_j=u-v_j$. Prove that all relevant coefficients vanish if and
only if for every sign assignment some $v_j$ has the same evaluation as
$u$. The matching index may depend on the assignment. Prove this for
every complete repetition-free listing of the indices. Prove that removing
duplicate vectors preserves vanishing, and that inserting a coordinate
zero in every vector preserves the test. For a nonempty family the test
holds whenever $u$ is one of its members. An empty family always fails
for a given $u$.

*Needs:* §2.1 and Mathlib finite products over an integral domain.

**Check.** In two coordinates take $u=(0,0)$ and $v_1=(1,1)$, $v_2=(1,-1)$.
Every sign assignment has a match although neither vector equals $u$.
This distinguishes agreement at each point from a single matching row.

## Layer 3: Orbital criteria for Babai invariance

### 3.1 Character profiles

Take $K=\langle R_p,R_q\rangle$ and let $I$ be its unordered pair orbits.
For each nonprincipal character of degree $d$ define the $p$-profile by

$$
u_p(\chi)_t=\sum_{\substack{g\ne1\\\{p(1),p(g)\}\in t}}\chi(g)\qquad(t\in I).
$$

Show the entries are real by pairing inverses. Complex conjugate rows have
identical profiles. The entries sum to $-d$. If $S$ selects the orbits
assigned sign $+1$, prove

$$
\sum_t u_p(\chi)_t\,\varepsilon_t=2\sum_{g\in S}\chi(g)+d.
$$

Form the sets of distinct profiles on the two sides. Prove that the
coefficient test for every first profile against the second set is
equivalent to $M_d^*(S)\subseteq M_d^*(T)$ for every joint selection.
Derive the equality criterion by also taking the reverse order.

*Needs:* §§0.1–0.2, §1.2, §2.2, Mathlib character values under inversion.

**Check.** The all-negative assignment evaluates every row to $d$, and
the all-positive assignment evaluates every row to $-d$. Omitting the
identity in the definition of the profile is essential for these values.

### 3.2 Eligible pairs and one fixed labelling

Prove that $G$ is BI exactly when §3.1 passes on every eligible ordered
pair of labellings of $G$ by itself at each occurring degree. In one
direction apply BI to every orbit selection. In the converse, treat sets
carried into one another by a group automorphism using §0.2. For all
other pairs take the minimal join of §1.1 and apply the one-sided test
to the selection recovering the given graph.

Prove the equivalent criterion with $p$ the identity and $q(1)=1$.
Relabel the common graph by $p^{-1}$ and replace $q$ by $kq$ for an
element of the join that sends $q(1)$ to $1$. Prove preservation of the
Cayley description and eligibility under this move. Prove equality of the
reduced sets by applying the normalized argument separately to each ordered
pair of connection sets.

*Needs:* §0.2, §§1.1–1.2 and §3.1.

### 3.3 Witnesses and a nonnegative defect

Prove that failure is equivalent to the existence of an eligible
normalized permutation, an occurring degree, a first profile and a
relevant support with a nonzero coefficient. Show how a nonzero
coefficient gives a sign assignment with no matching second row. If
the principal value masks the discrepancy, pass to complements as in §0.2
to produce an actual pair of isomorphic graphs with unequal degree sets.

Separately sum the squared complex norms of the relevant coefficients over
all eligible ordered pairs of permutations, occurring degrees and distinct
first profiles. Prove nonnegativity, invariance under transport of the
group, and equivalence of zero to BI. In the transport proof reindex
permutations by conjugation and supports by the induced bijections of
colours. Keep this scalar distinct from the isomorphism-weighted integer
of §6 of the paper.

*Needs:* §0.2, §2.1, §§3.1–3.2 and Mathlib finite sums of nonnegative terms.

## Layer 4: Exact factorizations

### 4.1 Common complements and the coset action

For a finite group $H$ and $L\le H$, prove that an embedding $r:G\to H$
has image complementary to $L$ if and only if $g\mapsto r(g)L$ is a
bijection onto $H/L$. Use `Subgroup.IsComplement'` and give the unique
representative formula for an arbitrary element of $H$. For embeddings
$r,s$ with complementary images, construct the bijection sending $g$
to the unique $h$ with $r(g)L=s(h)L$. Prove the identity, inverse and
composition laws for changes of representatives.

Show that the kernel of the action on left cosets is the normal core
of $L$. For core-free $L$ and a complement as above, deduce $[H:L]=n$
and $|H|\le n!$. Conversely, in the join of two regular actions on $G$
prove the stabilizer of $1$ is core-free and both regular copies are
complements. Identify the coset action with the original vertex action.

*Needs:* §1.1, Mathlib `Subgroup.IsComplement'`, `Subgroup.normalCore`,
stabilizers, quotient group actions and the order of the permutation group.

### 4.2 Pairing double cosets under inversion

Write $B_L(x)=LxL\cup Lx^{-1}L$. Prove that $(aL,bL)$ determines
$B_L(a^{-1}b)$ independently of the representatives and of the order
of the vertices. Show that two unordered pairs are in the same $H$-orbit
if and only if these sets agree. For the reverse implication, treat
$a'^{-1}b'=\ell_1a^{-1}b\ell_2$ with $\ell_i\in L$ by constructing the
transporter $a'\ell_1a^{-1}$. Handle the inverse case by swapping ends.

Prove that the distinct paired double cosets other than $L$ index exactly
the orbits on distinct pairs. For $r$ as in §4.1, identify the colour
of the pair represented by $1,g$ with $B_L(r(g))$. Prove that summing
$\chi(g)$ over the corresponding nonidentity $g$ gives the orbital profile.
The coordinate $L$ is zero and switching its sign has no effect.

*Needs:* §1.2, §3.1, §4.1 and Mathlib `DoubleCoset.doubleCoset`.

### 4.3 The factorization theorem

Prove the following criterion for every finite $G$. For each finite $H$
of order at most $n!$, take each core-free subgroup $L$ of index $n$ and
each ordered pair of embeddings $r,s:G\to H$ whose images complement $L$.
Take each positive degree $d$ and each nonprincipal row $\chi$ of that
degree. For each distinct bin $t=B_L(x)$ set

$$
u_r(\chi)_t=\sum_{\substack{g\ne1\\ B_L(r(g))=t}}\chi(g).
$$

Then $G$ is BI if and only if all relevant coefficients of

$$
\prod_{\psi}\left(\sum_t (u_r(\chi)_t-u_s(\psi)_t)e_{\{t\}}\right)
$$

vanish in every such test. Here $\psi$ ranges over the nonprincipal
rows of degree $d$. No generation or nonconjugacy hypothesis is needed
for this all-complements version. Deduce finiteness of the search up to
isomorphism by transporting the ambient groups to multiplication tables
on `Fin m` for $m\le n!$ and reindexing all data.

For necessity take any common complements and apply BI to every union
of paired double cosets. For sufficiency apply the hypothesis to the
point stabilizer of the minimal join. Deduce also the restricted form of
Theorem 7.1. Retain only nonconjugate complements $R,S$ satisfying
$\langle R,kSk^{-1}\rangle=H$ for all $k\in H$, omit the zero coordinate
and take one character from each complex-conjugate pair, including real
singletons. Prove the equivalence of testing all rows, orbit representatives
under conjugation of character values and distinct profiles. State the
support bound using the number of factors in the version being tested.

*Needs:* §2.2, §§3.1–3.2 and §§4.1–4.2.

## Worked examples

**A matching on eight vertices.** Take
$G=\langle r,s\mid r^4=s^2=1,\ srs=r^{-1}\rangle$ of order eight.
For $S=\{r^2\}$ and $T=\{s\}$ prove both graphs consist of four independent
edges. In the unique degree-two irreducible representation, the first sum
is $-2$ and the second is $0$. Prove failure of BI. This tests that
disconnected graphs are included.

**The same obstruction as one coefficient.** Label $r^{u+2v}s^w$ by
$(u,v,w)\in\mathbb F_2^3$. Take the regular action and its conjugate by
swapping $v,w$. Verify that they generate the group of 32 transformations
$(u,v,w)\mapsto(u+a,v+b+cu,w+d+eu)$. Indeed their images in the quotient
with coordinates $(a,c,e)$ span the quotient and the two rotation squares
span its translation kernel. Check generation under conjugation and
nonconjugacy using the two different image planes. The origin stabilizer
fixes $(0,1,0)$. In the two copies the corresponding bin picks out $r^2$
and $s$, respectively. With just one degree-two row the singleton
coefficient is $-2$. Verify that swapping the embeddings changes its sign.

## Scope and ownership

This roadmap owns the BI predicate, the comparison of degree-filtered
sets, the reduction to pairs of regular actions and the coefficient
criteria. Graph symmetry and Cayley graphs owns the general theory of
Cayley actions and spectral blocks. Character theory owns the enumeration
of irreducibles. Analysis of Boolean functions owns the real Walsh basis.
The structural classification of special families and the integer test of
the paper are separate problems.

## Exact supplier contracts

### From Mathlib

Use `SimpleGraph.mulCayley`, `SimpleGraph.mulCayley_adj` and graph
isomorphisms for the graph conventions. Use `Equiv.Perm` for the two
actions, `Subgroup.IsComplement'` for unique factorization, and
`DoubleCoset.mem_doubleCoset` to obtain the two multipliers in the
transporter argument. Use finite-dimensional complex characters, finite
sets and exact complex arithmetic throughout. No character-table oracle
or enumeration of graph isomorphisms is assumed.

### From Tau Ceti

- [Connection sets](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Combinatorics/SimpleGraph/Cayley/ConnectionSet.lean)
  supplies `TauCeti.cayleySet` and `SimpleGraph.inv_mul_mem_cayleySet_iff`
  for the regular-action dictionary in §§0.1 and 1.1.
- [Character tables](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/RepresentationTheory/CharacterTable/Table.lean)
  supplies `TauCeti.irreducibleCharacters`, its finiteness over $\mathbb C$
  and `TauCeti.finEquivIrreducibleCharacters` for degree filtering.
  [Character transport](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/RepresentationTheory/Character/Basic.lean)
  supplies `Representation.character_comp`.
- [Walsh expansion](https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/BooleanCube/Walsh.lean)
  supplies multiplication, orthogonality and inversion over the reals.
  Section 2.1 here supplies complex coefficients and the product recurrence.

## References

- L. Babai, [Spectra of Cayley graphs](https://doi.org/10.1016/0095-8956(79)90079-0), Problem 3.3, 1979.
- A. Abdollahi and M. Zallaghi, [Character sums for Cayley graphs](https://doi.org/10.1080/00927872.2014.967398), Proposition 3.5 and Question 3.9, 2015.
- A. Abdollahi and M. Zallaghi, [Non-Abelian finite groups whose character sums are invariant but are not Cayley isomorphism](https://arxiv.org/abs/1710.04446v1), Definition 1.3 and Question 1.7 in the first arXiv version.
- A. Henriksson, [An extension and group-equation criterion for Babai invariant groups](https://zenodo.org/records/25252058), v1, 15 December 2026. Section 7 gives the criterion by exact factorizations.
- A. Henriksson, [A characterization of Babai invariant groups](https://zenodo.org/records/25377265), v2, 18 December 2026. Theorem 7.1, the example of order eight and the accompanying Lean development give the mathematical source for this roadmap.
