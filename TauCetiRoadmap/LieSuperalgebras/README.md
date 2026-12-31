# Roadmap: Lie superalgebras and their finite-dimensional representations

**Summary.** A Lie superalgebra is a $\mathbb Z/2$-graded vector space $L=L_0\oplus L_1$ with a
bracket that is skew on the even part and symmetric on the odd part. The basic example is the
algebra $\mathfrak{gl}(m|n)$ of block matrices, where two odd matrices are bracketed by their
anticommutator. This roadmap builds the general theory over a field $K$ whose characteristic is not 2
or 3, without a bound on the dimension of $L$. For algebraically closed $K$ of characteristic zero it
then classifies the finite-dimensional simple graded modules of two families of Lie superalgebras:
$\mathfrak{gl}(m|n)$ for $m,n\ge1$, and $\mathfrak{osp}(2|2n)$ for $n\ge1$.

Both families have a grading $L=L_-\oplus L_0\oplus L_+$ in which the odd parts $L_\pm$ have zero
self-bracket. For each highest weight $\Lambda$ that is dominant integral for $L_0$, induction from
$L_0\oplus L_+$ gives the Kac module $\bar V(\Lambda)$, of dimension $2^{\dim L_-}\dim V_0(\Lambda)$,
where $V_0(\Lambda)$ is the simple $L_0$-module with highest weight $\Lambda$. The Kac module has a
unique simple quotient $V(\Lambda)$. Up to a change of parity these are all the simple modules. The Kac
module is itself simple exactly when $(\Lambda+\rho,\beta)\ne0$ for every positive odd root $\beta$. For
$\mathfrak{gl}(m|n)$ and $\Lambda=(\lambda_1,\dots,\lambda_m\mid\omega_1,\dots,\omega_n)$ this
condition reads

$$
\prod_{i=1}^{m}\prod_{\mu=1}^{n}(\lambda_i+\omega_\mu+m+1-i-\mu)\ne0.
$$

The highest weights contain parameters that can be any elements of $K$, so simple modules occur in
one-parameter families, and not every module is a direct sum of simple ones. For $\mathfrak{gl}(1|1)$ the Kac module with
$\lambda+\omega=0$ is two-dimensional and has a one-dimensional submodule without a complement.

The even part acts through ordinary highest-weight theory, which is the subject of
RepresentationTheory/LieHighestWeight. The library already has the classification of simple modules for
$\mathfrak{gl}_ n$, and for semisimple Lie algebras in terms of a Cartan subalgebra and a base of the
roots. Layer 4 makes these data explicit for the symplectic Lie algebra.
UnitaryLieSuperalgebras starts from the present roadmap and determines which of the modules
$V(\Lambda)$ carry a positive definite invariant Hermitian form.

Layer 0 contains the linear algebra of graded spaces. Layer 1 defines Lie superalgebras, their
modules and invariant forms, and compares them with the Lie algebra objects in the category of
superspaces of MonoidalSupercategories. Layer 2 proves the Poincaré–Birkhoff–Witt theorem and constructs
induced modules. Layer 3 studies the families $\mathfrak{gl}$, $\mathfrak{sl}$, $\mathfrak{psl}$
and $\mathfrak{osp}$. Layer 4 constructs and classifies the simple modules, and Layer 5 proves the
simplicity criterion and its consequences.

## Conventions

The ground field is $K$. In Layers 0 to 2 its characteristic is not 2 or 3. In Layers 3 to 5 it is
algebraically closed of characteristic zero. Exceptions are stated. Lie
superalgebras and modules may have infinite dimension unless a statement says otherwise. Modules are
left modules.

*Gradings.* A graded space is a vector space $V=V_0\oplus V_1$ with an internal grading by
$\mathbb Z/2$. The parity of a nonzero homogeneous $v$ is written $[v]$, and
$[x,y]$ with two entries is the bracket. A formula with signs
$(-1)^{[v]}$ is stated for homogeneous elements and extended linearly. Subalgebras, ideals and
submodules are graded, and homomorphisms are even. A module is simple if it is nonzero and has no
graded submodules except zero and itself. The module $\Pi V$ is $V$ with the opposite grading and
the same operators.

*Sources.* A paragraph in parentheses before a *Needs:* line gives the place of the results in the
works under References, by author and year. Derived here means that the statement is not quoted from
one of them. The sources assume characteristic zero, and Kac (1977) also assumes that the field is
algebraically closed. In Layers 0 to 2 the hypotheses are the weaker ones stated above.

*Semisimple and reductive.* These words are used only for finite-dimensional Lie algebras over a field
of characteristic zero. Such a Lie algebra is semisimple if its radical is zero
(`LieAlgebra.HasTrivialRadical`). By Mathlib this is equivalent to `LieAlgebra.IsKilling` and to
`LieAlgebra.IsSemisimple`. It is reductive if its radical is its centre
(`LieAlgebra.HasCentralRadical`).

*Matrix indices.* For $\mathfrak{gl}(m|n)$ the basis of $K^{m|n}$ is
$e_1,\dots,e_m$ (even) followed by $e_{\bar1},\dots,e_{\bar n}$ (odd). Latin indices $i,j$ run over
$1,\dots,m$ and Greek indices $\mu,\nu$ over $1,\dots,n$, and $E_{i\mu}$ abbreviates
$E_{i\bar\mu}$. The letters $a,b,c,d$ stand for either kind. The Lean prototypes use indices
starting at zero in each block.

*Weights.* A weight of $\mathfrak{gl}(m|n)$ is a tuple
$(\lambda_1,\dots,\lambda_m\mid\omega_1,\dots,\omega_n)$ of eigenvalues of
$E_{11},\dots,E_{\bar n\bar n}$. It is dominant if all $\lambda_i-\lambda_{i+1}$ and all
$\omega_\mu-\omega_{\mu+1}$ are nonnegative integers. A weight of $\mathfrak{osp}(2|2n)$ is
$(\lambda_1,\dots,\lambda_n\mid\omega)$, and it is dominant if
$\lambda_1\ge\dots\ge\lambda_n\ge0$ are integers. There is no condition on $\omega$. The set of
dominant weights is $D_+$.

*Levels.* The level of a vector in a Kac module is the number of factors from $L_-$ that lead to it
from the highest component, which has level zero.

## Layer 0: graded linear algebra

### 0.1 Graded spaces and the parity involution

Prove that a $\mathbb Z/2$-grading of $V$ is the same as a linear involution $P$, which is $1$ on
$V_0$ and $-1$ on $V_1$. The projections are $(1\pm P)/2$. Prove that a subspace is graded iff $P$
preserves it, and construct the induced gradings on graded subspaces, quotients, direct sums and
$\Pi V$. Construct a homogeneous basis of every graded space by joining bases of the two parts.

Give $\mathrm{Hom}(V,W)$ the involution $f\mapsto P_WfP_V$. Prove that $f$ is even iff it maps
$V_p$ to $W_p$, that it is odd iff it maps $V_p$ to $W_{p+1}$, and that composition adds parities.

*Needs:* Mathlib submodules, direct sums, quotients and bases; Tau Ceti internal gradings.

**Check.** In $K^{1|1}$ the line through the sum of an even and an odd basis vector is not graded.

### 0.2 Supertrace, dual space and supertranspose

For finite-dimensional $V$ define $\mathrm{str}(X)=\mathrm{tr}(PX)$. Prove that it vanishes on odd
maps and that $\mathrm{str}(XY)=(-1)^{[X][Y]}\mathrm{str}(YX)$. Define
$\mathrm{sdim}(V)=\dim V_0-\dim V_1$.

Grade the dual space by $f\mapsto f\circ P$ and define the supertranspose by
$(X^{T}f)(v)=(-1)^{[X][f]}f(Xv)$. Prove $(XY)^{T}=(-1)^{[X][Y]}Y^{T}X^{T}$ and
$\mathrm{str}(X^{T})=\mathrm{str}(X)$. In dual bases prove
$(X^{T})_ {ba}=(-1)^{[a] ([a]+[b])}X_{ab}$, and deduce $(X^{T})^{T}=(-1)^{[X]}X$ under the
identification of $V$ with its double dual.

(Kac 1977, Proposition 1.1.2, p. 17, and Scheunert 1979, Ch. I, (3.50)–(3.52), p. 48, for the
supertrace. The formulas for the supertranspose are derived here.)

*Needs:* §0.1; Mathlib traces, dual spaces, dual bases and matrices of linear maps.

**Check.** On $K^{m|n}$ the identity has trace $m+n$ and supertrace $m-n$. The supertranspose has
order four when both parts are nonzero.

### 0.3 Tensor products, signed permutations and powers

Grade $V\otimes W$ by $P_V\otimes P_W$. For homogeneous maps define
$(X\otimes Y)(v\otimes w)=(-1)^{[Y][v]}Xv\otimes Yw$ and prove
$(X\otimes Y)(X'\otimes Y')=(-1)^{[Y][X']}XX'\otimes YY'$. Prove that the unit and associativity
isomorphisms are even. The exchange $v\otimes w\mapsto(-1)^{[v][w]}w\otimes v$ is Mathlib's
`TensorProduct.gradedComm` for the family $V_0,V_1$, transported along the decomposition of $V$. Prove
that the transported map is an even isomorphism with square one which satisfies the hexagon identities,
as formulas on homogeneous vectors. The category of superspaces is not constructed here, and §1.7
compares these formulas with its braiding.

Prove that exchanges of adjacent factors define an action of the symmetric group $S_N$ on
$V^{\otimes N}$. On a tensor product of homogeneous vectors, a permutation acts by permuting the
factors with the sign $(-1)^r$, where $r$ is the number of inversions between two odd factors.

Define $S^N(V)$ and $\Lambda^N(V)$ as the subspaces of $V^{\otimes N}$ on which $\sigma$ acts by $1$
and by $\mathrm{sgn}(\sigma)$ respectively. In characteristic zero averaging gives
projections onto them. Construct bases from a homogeneous basis by signed sums over orbits of $S_N$: a
basis element of $S^N(V)$ is labelled by a multiset of size $N$ in which no odd label repeats, and a basis element of
$\Lambda^N(V)$ by a multiset in which no even label repeats.

(Scheunert 1979, Ch. I, §3.2.B, pp. 38–40, for the tensor product of modules and the exchange, which
is (3.16) there; Kac 1978, p. 610, for the symmetric and exterior powers. The action of $S_N$ and
the bases are derived here.)

*Needs:* §0.1; Mathlib tensor products, permutations, multisets and bases.

**Check.** Exchange acts by $-1$ on $v\otimes v$ for odd $v$. For $V=K^{0|1}$ the space
$\Lambda^N(V)$ is a line for every $N$, and $S^2(V)=0$.

### 0.4 Bilinear forms

Let $V$ be finite-dimensional. Call a bilinear form on $V$ even if $V_0$ and $V_1$ are orthogonal,
and supersymmetric if $(v,w)=(-1)^{[v][w]}(w,v)$. Prove that an even supersymmetric form is the sum
of a symmetric form on $V_0$ and a skew-symmetric form on $V_1$, and that it is nondegenerate iff
both parts are. Deduce that $\dim V_1$ is even in the nondegenerate case. For a nondegenerate form
and a homogeneous basis $(x_a)$ construct the dual basis $(x^a)$ with $(x^a,x_b)=\delta_{ab}$, and
prove that the dual basis of $(x^a)$ is $((-1)^{[a]}x_a)$.

Prove that $(X,Y)=\mathrm{str}(XY)$ is a nondegenerate even supersymmetric form on
$\mathrm{End}(V)$.

(Kac 1977, p. 17, for the definitions and Proposition 1.1.2 for the supertrace form. The statements
on dual bases are derived here.)

*Needs:* §§0.1–0.2; Mathlib bilinear forms and dual bases.

## Layer 1: Lie superalgebras and their modules

### 1.1 The bracket and its three parts

A Lie superalgebra is a graded space $L$ with a bilinear bracket such that
$[L_p,L_q]\subseteq L_{p+q}$ and

$$
[x,y]=-(-1)^{[x][y]}[y,x],\qquad
[x,[y,z]]=[[x,y],z]+(-1)^{[x][y]}[y,[x,z]].
$$

Prove that this is the same as the following data: a Lie algebra $L_0$, an $L_0$-module $L_1$ and
a symmetric $L_0$-equivariant bilinear map $L_1\times L_1\to L_0$, such that $[[q,q],q]=0$ for all
$q\in L_1$. For three equal odd elements the Jacobi identity gives $3[[q,q],q]=0$, and 3 is
invertible in $K$. Conversely, replace $q$ by $x+y+z$ in $[[q,q],q]=0$ and take the terms that contain
each of $x,y,z$ once. This gives twice the Jacobi identity for $x,y,z$, and 2 is invertible in $K$.
Construct the ordinary Lie algebra on $L_0$ and its actions on $L_0$ and $L_1$. Embed ordinary Lie
algebras as the case $L_1=0$. The Lean form of a Lie superalgebra is `SuperBracket`.

For a graded associative algebra prove that $[x,y]=xy-(-1)^{[x][y]}yx$ satisfies the two laws.
Write $\mathfrak{gl}(V)$ for $\mathrm{End}(V)$ with this bracket.

(Kac 1977, §1.1.2, p. 14, where the third datum is subject to the identity (1.1.3) in three odd
elements; Scheunert 1979, Ch. I, §1, p. 12. The form of this identity with three equal elements is
derived here.)

*Needs:* §0.1; Mathlib Lie algebras, Lie modules and associative algebras.

**Check.** An odd $q$ in an associative algebra satisfies $[q,q]=2q^2$. The exchange of the two
basis lines of $K^{1|1}$ has self-bracket twice the identity.

### 1.2 Ideals, quotients and simplicity

Define homomorphisms, subalgebras and ideals, and prove the quotient construction and the
homomorphism theorems. Define the centre and the derived algebra. Call $L$ simple if
$[L,L]\ne0$ and its only ideals are $0$ and $L$. Prove the following statements.

- If $L$ is simple and $L_1\ne0$, then $[L_1,L_1]=L_0$ and $L_0$ acts faithfully on $L_1$. For the
  first claim use the ideal $[L_1,L_1]\oplus L_1$.
- If $[L_1,L_1]=L_0\ne0$ and $L_1$ is a simple faithful $L_0$-module, then $L$ is simple.
- Let $L_1=L_+\oplus L_-$ with simple $L_0$-modules $L_\pm$ on which $L_0$ does not act by zero.
  Suppose that $[L_+,L_+]=[L_-,L_-]=0$ and $[L_+,L_-]=L_0$, and that $L_0$ acts faithfully on $L_1$.
  Then $L$ is simple. For an ideal $I$ with $I_1\ne0$, one of the projections of $I_1$ to $L_\pm$
  is surjective, so bracketing $I_1$ with $L_\mp$ gives $L_0\subseteq I$. If $I_1=0$, then
  $[I_0,L_1]=0$.

(Kac 1977, Proposition 1.2.7, p. 20, for the first two criteria. The third is derived here. It is
close to Proposition 1.2.8, p. 21, there, which concerns $\mathbb Z$-graded Lie superalgebras.)

*Needs:* §1.1; Mathlib Lie ideals, quotient modules and irreducible Lie modules.

### 1.3 Modules, submodules and Schur's lemma

Prove that an even homomorphism $L\to\mathfrak{gl}(V)$ is the same as a bilinear action with
$[xv]=[x]+[v]$ and $[x,y]v=x(yv)-(-1)^{[x][y]}y(xv)$. Construct the lattice of graded submodules,
submodules generated by a set, quotients, kernels and images, direct sums, restriction along
homomorphisms, $\Pi V$, the trivial module and the adjoint module.

Prove that a finite-dimensional nonzero module has a simple submodule and a simple quotient, and
that a module is a direct sum of simple submodules iff every submodule has a complement. Prove
Schur's lemma for even maps: over an algebraically closed field an even endomorphism of a
finite-dimensional simple module that commutes with $L$ is a scalar.

(Kac 1978, p. 609, for modules and Schur's lemma, which is stated there for all endomorphisms and
not only the even ones.)

*Needs:* §§0.1–0.2, §§1.1–1.2; Mathlib complemented modular lattices, Lie submodules and eigenvalues.

**Check.** The adjoint module of a simple Lie superalgebra is simple.

### 1.4 Tensor products and duals of modules

Let $L$ act on $V\otimes W$ by $x(v\otimes w)=xv\otimes w+(-1)^{[x][v]}v\otimes xw$. Prove that this
is a module and that the unit, associativity and exchange isomorphisms are module homomorphisms.
Prove that the action of $S_N$ on $V^{\otimes N}$ commutes with $L$, so that $S^N(V)$ and
$\Lambda^N(V)$ are submodules.

For finite-dimensional $V$ let $L$ act on the dual space by $(xf)(v)=-(-1)^{[x][f]}f(xv)$, that is by
$-x^{T}$. Prove that this is a module, that
$v\mapsto(-1)^{[v]}\mathrm{ev}_ v$ is an isomorphism from $V$ to its double dual, and that the
annihilator gives an order-reversing bijection between the submodules of $V$ and those of its dual.
Deduce that $V$ is simple iff its dual is.

(Scheunert 1979, Ch. I, §3.2, (3.15)–(3.16), p. 39, for tensor products and (3.24), p. 42, for the
dual. The statements on the double dual and on annihilators are derived here.)

*Needs:* §§0.2–0.3, §1.3; Mathlib dual annihilators.

### 1.5 Invariant forms

Call a bilinear form on $L$ invariant if $([x,y],z)=(x,[y,z])$. For a finite-dimensional module $V$
prove that $(x,y)_ V=\mathrm{str}_ V(xy)$ is even, supersymmetric and invariant. The Killing form is
the case of the adjoint module of a finite-dimensional $L$.

Let $L$ be simple and finite-dimensional over an algebraically closed field. Prove that an even invariant
supersymmetric form on $L$ is zero or nondegenerate, and that any two are proportional if one of
them is nonzero.

(Scheunert 1979, Ch. I, §3.3, Proposition 3, p. 48, and Definition 5, p. 49, for the form of a
module and the Killing form; Kac 1977, Proposition 1.2.6, p. 20, for simple $L$.)

*Needs:* §0.2, §0.4, §§1.2–1.3; Mathlib bilinear forms.

### 1.6 Simple modules of a direct sum

Let $\mathfrak a$ and $\mathfrak b$ be Lie algebras over an algebraically closed field. Prove
that the tensor product of a finite-dimensional simple $\mathfrak a$-module and a finite-dimensional simple
$\mathfrak b$-module is simple for $\mathfrak a\oplus\mathfrak b$. By Burnside's theorem the two
enveloping algebras act through the full endomorphism algebras. Conversely let $M$ be a
finite-dimensional simple module of the direct sum and $S\subseteq M$ a simple $\mathfrak a$-submodule.
Prove that evaluation $S\otimes\mathrm{Hom}_ {\mathfrak a}(S,M)\to M$ is an isomorphism and that
$\mathrm{Hom}_ {\mathfrak a}(S,M)$ is a simple $\mathfrak b$-module. Prove that both factors are
determined by $M$ up to isomorphism.

(Ordinary representation theory. The proof is indicated here.)

*Needs:* Mathlib tensor products, Lie modules, Burnside's theorem and Schur's lemma.

### 1.7 Lie superalgebras as Lie algebra objects

Let $\mathrm{SVec}$ be the symmetric monoidal category of superspaces over $K$ of
MonoidalSupercategories §0.1, whose braiding contains the sign. A graded space $V$ gives the object
$\mathcal S(V)$ with components $V_0$ and $V_1$. Prove that even maps $V\to W$ are the same as
morphisms $\mathcal S(V)\to\mathcal S(W)$, compatibly with composition, and that every object is
isomorphic to some $\mathcal S(V)$. Construct isomorphisms
$\mathcal S(V)\otimes\mathcal S(W)\cong\mathcal S(V\otimes W)$, natural for even maps and compatible
with the unit and associativity isomorphisms, and prove that they carry the braiding to the exchange
of §0.3.

In a symmetric monoidal category with bilinear addition of morphisms, a Lie algebra object is an
object $A$ with a morphism $\beta:A\otimes A\to A$ such that

$$
\beta\circ(1+\tau)=0,\qquad \beta\circ(1\otimes\beta)\circ(1+\sigma+\sigma^2)=0,
$$

where $\tau$ is the braiding of $A\otimes A$, and $\sigma$ is the automorphism of
$A\otimes(A\otimes A)$ that moves the first factor past the other two by the braiding. A homomorphism
is a morphism that commutes with $\beta$.

Prove that the brackets of §1.1 on a graded space $L$ correspond to the structures of a Lie algebra object
on $\mathcal S(L)$, and homomorphisms to homomorphisms. For this use the skew law to rewrite the Jacobi
identity of §1.1 as the vanishing of the sum of $(-1)^{[x][z]}[x,[y,z]]$ over the cyclic permutations of
$x,y,z$. No other section uses this one.

(Derived here.)

*Needs:* §0.1, §0.3, §1.1; MonoidalSupercategories §0.1; Mathlib symmetric monoidal categories and preadditive categories.

**Check.** Let $L$ be spanned by an even central $z$ and an odd $q$ with $[q,q]=2z$. Then
$\tau(q\otimes q)=-q\otimes q$, so $\beta\circ(1+\tau)$ vanishes on $q\otimes q$. With the braiding
without signs its value would be $4z\ne0$.

## Layer 2: enveloping algebras and induction

### 2.1 The enveloping algebra

Define $U(L)$ as the quotient of the tensor algebra of $L$ by the two-sided ideal generated by
$xy-(-1)^{[x][y]}yx-[x,y]$ for homogeneous $x,y$. Prove that it inherits a grading. Prove the
universal property for even homomorphisms of $L$ into graded associative algebras, functoriality,
and the equivalence between $L$-modules and graded left $U(L)$-modules, with the same submodules
and homomorphisms. For $L_1=0$ identify $U(L)$ with the ordinary enveloping algebra. For $L_0=0$
identify it with the exterior algebra of $L_1$.

(Scheunert 1979, Ch. I, §2.1, pp. 19–20, with the universal property in Proposition 1, and §3.1,
p. 34, for the relation with modules.)

*Needs:* §§0.1–0.3, §§1.1–1.3; Mathlib tensor algebras, exterior algebras and universal enveloping algebras.

### 2.2 The Poincaré–Birkhoff–Witt theorem

Let $(x_j)_ {j\in J}$ be a homogeneous basis of $L$, where $J$ is any linearly ordered set. Prove that
the products $\prod_jx_j^{k_j}$ in increasing order of $j$ form a basis of $U(L)$. Here
$k_j\in\mathbb N$ for even $x_j$, $k_j\in\lbrace0,1\rbrace$ for odd $x_j$, and only finitely many
$k_j$ are nonzero.

Spanning follows from $yx=(-1)^{[x][y]}xy+[y,x]$ and $x^2=\frac12[x,x]$ for odd $x$, by
induction on the length of a word and the number of its inversions. For independence define a linear
normal-form map from the tensor algebra to the space with the ordered words as basis. The reductions
are the two displayed identities. They terminate by the same induction. Check that they are
confluent on the overlaps $zyx$ with $z\ge y\ge x$. The cases with distinct letters and with two
equal odd letters use the Jacobi identity, and the case $xxx$ uses $[x,[x,x]]=0$. The normal-form
map vanishes on the defining ideal and fixes the ordered words.

Deduce that $L\to U(L)$ is injective. Prove that the span of the products with
$\sum_jk_j\le k$ is the subspace generated by words of length at most $k$, and construct the
isomorphism of the associated graded algebra with $\mathrm{Sym}(L_0)\otimes\Lambda(L_1)$, where
$\Lambda$ is the ordinary exterior algebra.

(Scheunert 1979, Ch. I, §2.3, Theorem 1, p. 26, for the associated graded algebra, and Corollaries 1
and 2, p. 27, for the basis and the injectivity; Kac 1978, p. 609, for finite-dimensional $L$. The
proof by reductions is derived here.)

*Needs:* §2.1; Mathlib symmetric and exterior algebras and lexicographic induction; Tau Ceti word filtrations and signed symmetric algebras.

**Check.** Let $L$ be spanned by an even central $z$ and an odd $q$ with $[q,q]=2z$. A basis of
$U(L)$ is given by $z^k$ and $z^kq$, and $q^2=z$.

### 2.3 Induced modules

Let $M$ be a subalgebra of $L$. From a homogeneous basis of $M$ and a homogeneous
complement prove that $U(M)\to U(L)$ is injective and that $U(L)$ is free as a right
$U(M)$-module, with the ordered products of the complement as a basis. Prove the same on the other
side.

For an $M$-module $B$ construct $U(L)\otimes_{U(M)}B$ with its grading. Prove that the tensor
products of the basis products with a basis of $B$ form a basis, that $b\mapsto1\otimes b$ is
injective, and that evaluation there gives a bijection
$\mathrm{Hom}_ L(U(L)\otimes_{U(M)}B,W)\simeq\mathrm{Hom}_ M(B,W)$ which is natural in both arguments.

(Scheunert 1979, Ch. I, §4, (4.1)–(4.3), pp. 51–52; Kac 1978, Proposition 2.1, p. 610.)

*Needs:* §1.3, §§2.1–2.2; Tau Ceti balanced extension of scalars.

### 2.4 The quadratic Casimir element

Let $L$ be finite-dimensional with a nondegenerate even invariant supersymmetric form, and let
$(x_a)$, $(x^a)$ be dual homogeneous bases as in §0.4. Prove that $C=\sum_ax_ax^a\in U(L)$ is even, does
not depend on the basis and commutes with $L$. If $[y,x_a]=\sum_bc_{ba}x_b$, then
$[y,x^a]=-(-1)^{[y][a]}\sum_bc_{ab}x^b$, and the terms of $[y,C]$ cancel in pairs. Deduce that $C$
acts on a finite-dimensional simple module over an algebraically closed field by a scalar.

(Scheunert 1979, Ch. I, §3.3, Proposition 4, pp. 49–50, of which this is the quadratic case.)

*Needs:* §0.4, §1.3, §1.5, §2.1; Mathlib finite sums over bases.

## Layer 3: the classical families

### 3.1 The general linear Lie superalgebra

For $m,n\ge0$ and $K$ of characteristic zero let $\mathfrak{gl}(m|n)=\mathfrak{gl}(K^{m|n})$. Prove for
the matrix units

$$
[E_{ab},E_{cd}]=\delta_{bc}E_{ad}-(-1)^{([a]+[b])([c]+[d])}\delta_{ad}E_{cb}.
$$

Identify $L_0$ with $\mathfrak{gl}_ m\oplus\mathfrak{gl}_ n$. Let $L_+$ and $L_-$ be spanned by the
$E_{i\mu}$ and by the $E_{\mu i}$. Prove $[L_+,L_+]=[L_-,L_-]=0$ and

$$
[E_{i\mu},E_{\nu j}]=\delta_{\mu\nu}E_{ij}+\delta_{ij}E_{\nu\mu}.
$$

Put $E=\sum_iE_{ii}$ and prove that $\mathrm{ad}(E)$ is $1$, $0$, $-1$ on $L_+$, $L_0$, $L_-$.
Prove that the supertrace form is nondegenerate and invariant, with
$(E_{ab},E_{cd})=(-1)^{[a]}\delta_{bc}\delta_{ad}$, and that the Killing form is
$2(m-n)\mathrm{str}(XY)-2\mathrm{str}(X)\mathrm{str}(Y)$.

Prove that $X\mapsto-X^{T}$ is an automorphism of $\mathfrak{gl}(m|n)$. Reverse the order of the basis,
$\tilde a=m+n+1-a$ in the numbering $1,\dots,m+n$, and deduce the isomorphism
$\theta:\mathfrak{gl}(m|n)\to\mathfrak{gl}(n|m)$ with
$\theta(E_{ab})=-E_{\tilde b\tilde a}$ on even units, $\theta(E_{i\mu})=-E_{\tilde\mu\tilde\imath}$
and $\theta(E_{\mu i})=E_{\tilde\imath\tilde\mu}$. It maps upper triangular matrices to upper
triangular matrices.

(Kac 1977, pp. 16–17 and §2.1.1, p. 29. The Killing form and the isomorphism $\theta$ are computed
here.)

*Needs:* §§0.1–0.2, §0.4, §§1.1–1.2, §1.5; Mathlib matrix units and block matrices.

**Check.** For $m=n=1$ the two odd units bracket to the identity matrix, and the odd space has zero
self-bracket in each of the two directions.

### 3.2 Modules given by matrix units

Prove that a $\mathfrak{gl}(m|n)$-module is the same as a vector space with an involution $P$ and
operators $X_{ab}$ such that $PX_{ab}=(-1)^{[a]+[b]}X_{ab}P$ and

$$
X_{ab}X_{cd}-(-1)^{([a]+[b])([c]+[d])}X_{cd}X_{ab}
=\delta_{bc}X_{ad}-(-1)^{([a]+[b])([c]+[d])}\delta_{ad}X_{cb}.
$$

Submodules are the subspaces preserved by $P$ and all $X_{ab}$, and homomorphisms are the linear
maps that commute with $P$ and all $X_{ab}$. Give the natural module $K^{m|n}$ and, for $s\in K$,
the even line $\chi_s$ on which $X$ acts by $s\thinspace\mathrm{str}(X)$ in this form. Tensoring
with $\chi_s$ is inverse to tensoring with $\chi_{-s}$, preserves the lattice of submodules and
changes the operators $X_{ab}$ to $X_{ab}+(-1)^{[a]}s\delta_{ab}$.

(Derived here from §3.1. The Lean form of such a module is `GlAction`.)

*Needs:* §§1.3–1.4, §3.1; Mathlib bases and linear extension.

### 3.3 Special and projective special linear Lie superalgebras

Let $\mathfrak{sl}(m|n)$ be the ideal of matrices with supertrace zero. For $m,n\ge1$ prove that it
is the derived algebra of $\mathfrak{gl}(m|n)$. If $m\ne n$, prove
$\mathfrak{gl}(m|n)=\mathfrak{sl}(m|n)\oplus K1$. If $m=n$, the identity matrix lies in
$\mathfrak{sl}(n|n)$, and $\mathfrak{psl}(n|n)$ is the quotient by its span.

Prove that $\mathfrak{sl}(m|n)$ is simple for $m,n\ge1$ and $m\ne n$, and that
$\mathfrak{psl}(n|n)$ is simple for $n\ge2$. Use the third criterion of §1.2, with
$L_+\simeq K^m\otimes(K^n)^{\ast}$ and $L_-\simeq(K^m)^{\ast}\otimes K^n$
as modules of the even part. Prove that their simplicity follows from the action of the matrix units
of the two diagonal blocks and of the diagonal matrices of supertrace zero. Deduce from §3.1 that the
Killing form of $\mathfrak{psl}(n|n)$ is zero.

(Kac 1977, §2.1.1, pp. 29–30, for the definitions, and Proposition 2.1.2, p. 33, for simplicity. The
Killing form of $\mathfrak{psl}(n|n)$ is computed here.)

*Needs:* §§1.2–1.3, §1.5, §3.1; Mathlib matrix traces and matrix units.

**Check.** The algebra $\mathfrak{psl}(1|1)$ has zero bracket. The nonzero supertrace of the identity
for $m\ne n$ gives the complement of $\mathfrak{sl}(m|n)$.

### 3.4 Orthosymplectic Lie superalgebras

Let $M\ge1$, $n\ge1$, and let $V=K^{M|2n}$ carry a nondegenerate even supersymmetric form.
Define $\mathfrak{osp}(M|2n)$ as the span of the homogeneous $X\in\mathfrak{gl}(V)$ with
$(Xv,w)+(-1)^{[X][v]}(v,Xw)=0$. Prove that it is a subalgebra, that different choices of the form
give isomorphic algebras, and that $L_0\simeq\mathfrak{so}_ M\oplus\mathfrak{sp}_ {2n}$ and
$L_1\simeq V_0\otimes V_1$ as an $L_0$-module.

Prove $[L_1,L_1]=L_0$ by computing the bracket of two odd elements of rank two, first with equal and
then with orthogonal vectors of $V_0$. Prove that $L_0$ is perfect for $M\ne2$. Prove that
$\mathfrak{osp}(M|2n)$ is simple. For $M\ne2$ use the second criterion of §1.2 and the simplicity of
the tensor product $V_0\otimes V_1$ from §1.6. For $M=2$ use the third, with
$L_\pm=\ell_\pm\otimes V_1$ for the two isotropic lines $\ell_\pm$ of $V_0$.

(Kac 1977, §2.1.2, pp. 30–32, for the definition and the matrices, and Proposition 2.1.2, p. 33, for
simplicity.)

*Needs:* §0.4, §§1.1–1.3, §1.6, §3.1; Mathlib orthogonal and symplectic Lie algebras; Tau Ceti simplicity of the symplectic Lie algebra.

**Check.** The algebra $\mathfrak{osp}(1|2)$ has dimension $3|2$, and its even part is
$\mathfrak{sl}_ 2$.

### 3.5 Generators for the case of one hyperbolic plane

Let $n\ge1$, $\bar\imath=2n+1-i$ for $1\le i\le2n$, and $\eta_i=1$ for $i\le n$, $\eta_i=-1$ for
$i\gt n$. Take a basis $e_+,e_-$ of the even part and $f_1,\dots,f_{2n}$ of the odd part of
$K^{2|2n}$ with $(e_+,e_-)=(e_-,e_+)=1$ and $(f_{\bar\imath},f_i)=\eta_i$ for all $i$, where all
other products of basis vectors vanish. Define $\Omega e_\pm=\pm e_\pm$, $\Omega f_k=0$,
$a_{ij}e_\pm=0$ and

$$
\begin{aligned}
a_{ij}f_k&=\delta_{jk}f_i-\eta_i\eta_j\delta_{k\bar\imath}f_{\bar\jmath}, &
\psi_ie_-&=f_i, &
\psi_if_k&=\eta_i\delta_{k\bar\imath}e_+, &
\psi_ie_+&=0,\\
&&\phi_ie_+&=-\eta_if_{\bar\imath}, &
\phi_if_k&=\delta_{ik}e_-, &
\phi_ie_-&=0.
\end{aligned}
$$

Prove that these elements span $\mathfrak{osp}(2|2n)$, that the $a_{ij}$ with
$a_{ij}=-\eta_i\eta_ja_{\bar\jmath\bar\imath}$ span $\mathfrak{sp}_ {2n}$, that the $\psi_i$ and
$\phi_i$ are linearly independent, and that

$$
\begin{aligned}
{}[a_{ij},\psi_k]&=\delta_{jk}\psi_i-\eta_i\eta_j\delta_{k\bar\imath}\psi_{\bar\jmath}, &
[\Omega,\psi_k]&=\psi_k,\\
[a_{ij},\phi_k]&=-\delta_{ik}\phi_j+\eta_i\eta_j\delta_{k\bar\jmath}\phi_{\bar\imath}, &
[\Omega,\phi_k]&=-\phi_k,\\
[\psi_i,\phi_j]&=a_{ij}-\delta_{ij}\Omega, &
[\psi_i,\psi_j]&=[\phi_i,\phi_j]=0,\\
[a_{ij},a_{kl}]&=\delta_{jk}a_{il}-\delta_{il}a_{kj}
-\eta_i\eta_j(\delta_{k\bar\imath}a_{\bar\jmath l}-\delta_{\bar\jmath l}a_{k\bar\imath}), &
[\Omega,a_{ij}]&=0.
\end{aligned}
$$

Prove that the relations $a_{ij}=-\eta_i\eta_ja_{\bar\jmath\bar\imath}$ generate all linear
relations among the $a_{ij}$. Deduce that a module is the same as a graded space with even operators
$a_{ij}$, $\Omega$ and odd operators $\psi_i$, $\phi_i$ that satisfy these linear relations and the
relations displayed above. Even operators commute with the parity involution and odd ones
anticommute with it. This has to be required, since it does not follow from the other relations. Let
$L_+$ and $L_-$ be spanned by the $\psi_i$ and by the $\phi_i$. Prove that
$(X,Y)=-\frac12\mathrm{str}(XY)$ is a nondegenerate invariant form with
$(\psi_i,\phi_j)=\delta_{ij}$, $(\Omega,\Omega)=-1$, $(\Omega,a_{ij})=0$ and
$(a_{ii},a_{jj})=\delta_{ij}$ for $i,j\le n$.

(Zhang–Gould 1990, (1), p. 1889, for the relations, with the same normalisation. Their $\sigma^i$,
$\sigma_i$ are $\psi_i$, $\phi_i$ here, and their $C(n+1)$ is $\mathfrak{osp}(2|2n)$. The matrices,
the linear independence and the values of the form are computed here. The Lean form of a module
given by these operators is `OspAction`.)

*Needs:* §0.4, §1.3, §1.5, §3.4; Mathlib matrices and bases.

**Check.** On $e_+$ the relation for $[\psi_i,\phi_i]$ gives $-e_+$. Both sides of
$a_{\bar\imath\bar\imath}=-a_{ii}$ act on $f_i$ by $-1$.

### 3.6 Roots and the common structure of the two families

Let $L$ be $\mathfrak{gl}(m|n)$ with $m,n\ge1$ and the supertrace form, or $\mathfrak{osp}(2|2n)$ with
$n\ge1$ and the form of §3.5. Let $H$ be spanned by the $E_{aa}$ in the first case and by
$a_{11},\dots,a_{nn},\Omega$ in the second. Use the dual bases
$\varepsilon_1,\dots,\varepsilon_m,\delta_1,\dots,\delta_n$ and
$\varepsilon_1,\dots,\varepsilon_n,\delta$ of $H^{\ast}$. Prove that the forms induced on
$H^{\ast}$ have these bases as orthogonal bases, with $(\varepsilon_i,\varepsilon_i)=1$ and
$(\delta_\mu,\delta_\mu)=(\delta,\delta)=-1$.

Decompose $L$ into $H$ and one-dimensional root spaces, with the following positive roots.

| | positive even roots | positive odd roots |
|---|---|---|
| $\mathfrak{gl}(m\vert n)$ | $\varepsilon_i-\varepsilon_j$ and $\delta_i-\delta_j$ for $i\lt j$ | $\varepsilon_i-\delta_\mu$ |
| $\mathfrak{osp}(2\vert2n)$ | $\varepsilon_i\pm\varepsilon_j$ for $i\lt j$ and $2\varepsilon_i$ | $\delta\pm\varepsilon_i$ |

Write $\Phi_0^+$ and $\Phi_1^+$ for these sets. The odd root vectors are $E_{i\mu}$ for
$\varepsilon_i-\delta_\mu$ and $\psi_i$, $\psi_{\bar\imath}$ for $\delta+\varepsilon_i$,
$\delta-\varepsilon_i$. Order the positive odd roots as $\beta_1,\dots,\beta_d$: in the first case take
$\varepsilon_i-\delta_\mu$ for $i=m,\dots,1$ and, for each $i$, for $\mu=1,\dots,n$; in the second case take

$$
\delta-\varepsilon_1,\dots,\delta-\varepsilon_n,\delta+\varepsilon_n,\dots,\delta+\varepsilon_1.
$$

The first root $\beta_1$ is the odd simple root $\alpha_s$. It is $\varepsilon_m-\delta_1$ in the
first case and $\delta-\varepsilon_1$ in the second. Every root in $\Phi_1^+$ is the sum of
$\alpha_s$ and a sum, possibly empty, of roots in $\Phi_0^+$.

Prove the following list of properties for both families. The common arguments in Layers 4 and 5 use
only these.

1. $L=L_-\oplus L_0\oplus L_+$ with $[L_+,L_+]=[L_-,L_-]=0$ and $[L_+,L_-]\subseteq L_0$. There is
   an $E$ in the centre of $L_0$ such that $\mathrm{ad}(E)$ is $\pm1$ on $L_\pm$. It is
   $\sum_iE_{ii}$ or $\Omega$.
2. $L_0$ is reductive, and $H$ acts diagonally on $L$.
3. There are root vectors $x_\beta\in L_+$ and $x_{-\beta}\in L_-$ for $\beta\in\Phi_1^+$ which
   satisfy $(x_\beta,x_{-\gamma})=\delta_{\beta\gamma}$ for $\beta,\gamma\in\Phi_1^+$, in this order
   of the arguments, and $[x_\beta,x_{-\beta}]=h_\beta$, where $(h_\beta,h)=\beta(h)$ for $h\in H$.
   All odd roots are isotropic. Likewise there are $x_{\pm\alpha}$ for $\alpha\in\Phi_0^+$ with
   $(x_\alpha,x_{-\alpha})=1$ and $[x_\alpha,x_{-\alpha}]=h_\alpha$. The space $H$ is orthogonal to
   all root spaces, and the root spaces for $\gamma$ and $\gamma'$ are orthogonal if
   $\gamma+\gamma'\ne0$.
4. If $\alpha\in\Phi_0^+$ has root vector $x_\alpha$, then $[x_\alpha,x_{-\beta_r}]$ is a multiple
   of $x_{-\beta_q}$ with $q\lt r$ and $\beta_q=\beta_r-\alpha$, or it is zero. For $q\lt r$ the
   bracket $[x_{\beta_r},x_{-\beta_q}]$ is a multiple of a root vector for a root in $\Phi_0^+$, or
   it is zero.
5. Let $\rho_0$ and $\rho_1$ be half the sums of $\Phi_0^+$ and $\Phi_1^+$, and
   $\rho=\rho_0-\rho_1$. Then $(\rho_1,\alpha)=0$ for every even root $\alpha$, and

   $$\displaystyle (\rho,\beta_r)=-\sum_{q\lt r}(\beta_q,\beta_r)\qquad(1\le r\le d).$$

In coordinates prove
$(\Lambda+\rho,\varepsilon_i-\delta_\mu)=\lambda_i+\omega_\mu+m+1-i-\mu$ in the first case and
$(\Lambda+\rho,\delta+\varepsilon_i)=\lambda_i-\omega+2n+1-i$ and
$(\Lambda+\rho,\delta-\varepsilon_i)=i-1-\lambda_i-\omega$ in the second.

(Kac 1977, Proposition 2.5.5, pp. 50–51, and §2.5.4, pp. 51–52, for the root systems;
Zhang–Gould 1990, p. 1890, for the roots, the form and the values of
$(\Lambda+\rho,\delta\pm\varepsilon_i)$ in the second case. The order of the positive odd roots,
property 4 and the formula in property 5 are derived here. The Lean form of
$(\Lambda+\rho,\varepsilon_i-\delta_\mu)$ is `glAtypicality`, with indices starting at zero.)

*Needs:* §1.5, §3.1, §§3.4–3.5; Mathlib dual bases and finite sums; Tau Ceti reductive Lie algebras.

**Check.** For $\mathfrak{gl}(2|2)$ the values $(\rho,\beta_r)$ in the given order are $0,-1,1,0$.
For $\mathfrak{osp}(2|2)$ they are $0,2$.

### 3.7 The two types of simple Lie superalgebras

Let $L$ be a finite-dimensional simple Lie superalgebra over $K$ with $L_1\ne0$ which has a
nondegenerate even invariant supersymmetric form and for which $L_1$ is a completely reducible
$L_0$-module. Say that $L$ is of type I if this $L_0$-module is reducible and of type II if it is simple.

Prove that $L_0$ is semisimple if $L$ is of type II. Since $L_1$ is simple and faithful, $L_0$ is
reductive. A central $z\in L_0$ acts on $L_1$ by a scalar $c$, hence on $[L_1,L_1]=L_0$ by $2c$.
As $[z,z]=0$, either $z=0$ or $c=0$, and $c=0$ implies $z=0$ by faithfulness.

Prove that $\mathfrak{sl}(m|n)$ for $m,n\ge1$ with $m\ne n$, $\mathfrak{psl}(n|n)$ for $n\ge2$ and
$\mathfrak{osp}(2|2n)$ for $n\ge1$ are of type I, and that $\mathfrak{osp}(M|2n)$ for $M,n\ge1$ with
$M\ne2$ is of type II.
Prove that the centre of $L_0$ has dimension $1$, $0$ and $1$ in the three cases of type I.

(Kac 1977, §2.2, p. 35, for the two cases and the semisimplicity in type II, and Proposition 2.1.2,
pp. 33–34, for the $L_0$-modules $L_1$ of the families; Kac 1978, Proposition 1.6(b), p. 607, for
the centre of $L_0$.)

*Needs:* §§1.2–1.3, §1.5, §§3.3–3.5; Mathlib reductive Lie algebras with a faithful irreducible module.

**Check.** For $\mathfrak{psl}(n|n)$ the even part is semisimple although the type is I, so the
converse of the first statement fails.

## Layer 4: highest weights and Kac modules

### 4.1 The simple modules of the even part

Let $L$ and $D_+$ be as in §3.6 and the conventions. For $\Lambda\in D_+$ construct a
finite-dimensional simple $L_0$-module $V_0(\Lambda)$ with a nonzero vector of weight $\Lambda$ that
is killed by the $x_\alpha$ with $\alpha\in\Phi_0^+$. Prove that this vector is unique up to a
scalar, that every finite-dimensional simple $L_0$-module is isomorphic to exactly one
$V_0(\Lambda)$, and that $H$ acts diagonally on it with weights in $\Lambda-\mathbb N\Phi_0^+$.

For $\mathfrak{gl}(m|n)$ apply §1.6 to the ordinary modules for $\lambda$ and $\omega$. For
$\mathfrak{osp}(2|2n)$ the element $\Omega$ acts by the scalar $\omega$. It remains to treat
$\mathfrak{sp}_ {2n}$, with positive root vectors $a_{ij}$ for $i\lt j$. Here the existence, the
finite dimension and the uniqueness are Tau Ceti's theorems for a Lie algebra with nondegenerate
Killing form, a splitting Cartan subalgebra and a base. To apply them, prove that
$a_{11},\dots,a_{nn}$ span a splitting Cartan subalgebra, that $\varepsilon_i-\varepsilon_{i+1}$ for
$i\lt n$ and $2\varepsilon_n$ form a base of its roots, and that a weight is dominant integral for
this base iff $\lambda_1\ge\dots\ge\lambda_n\ge0$ are integers.

Realise $V_0(\lambda)$ inside a module of $\mathfrak{gl}_ {2n}$ as follows. The restriction to
$\mathfrak{sp}_ {2n}$ of the simple $\mathfrak{gl}_ {2n}$-module with highest weight
$(\lambda_1,\dots,\lambda_n,0,\dots,0)$ contains a highest weight vector $v$ of weight $\lambda$. By
§2.2 the weight space of $\lambda$ in the submodule generated by $v$ is a line. This submodule is a
direct sum of simple ones, and $v$ has a nonzero projection to each summand, so it is simple.
UnitaryLieSuperalgebras §2.1 uses this realisation.

Prove that the weight multiplicities of $V_0(\Lambda)$ are invariant under permutations of the
$\varepsilon_i$ and of the $\delta_\mu$ in the first family, and under permutations and sign changes of
the $\varepsilon_i$ in the second. Prove that the dual of $V_0(\lambda\mid\omega)$ has highest weight
$(-\lambda_m,\dots,-\lambda_1\mid-\omega_n,\dots,-\omega_1)$ in the first family and
$(\lambda\mid-\omega)$ in the second. For a Lie algebra with nondegenerate Killing form, Tau Ceti has the
invariance under the Weyl group and the highest weight $-w_0\lambda$ of the dual, where $w_0$ is the
longest element. What remains is to identify the Weyl group. For $\mathfrak{sp}_ {2n}$ it consists of
the signed permutations of the $\varepsilon_i$, and $w_0=-1$. The element $\Omega$ acts on the dual by
$-\omega$. In the first family apply the two theorems to $\mathfrak{sl}_ m\oplus\mathfrak{sl}_ n$, whose
Weyl group is $S_m\times S_n$ and whose $w_0$ reverses the order in both blocks. The identity matrices
of the two blocks act on $V_0(\Lambda)$ by scalars and on the dual by the negatives of these scalars.

(Ordinary highest-weight theory. The realisation in a $\mathfrak{gl}_ {2n}$-module is derived here.)

*Needs:* §1.6, §2.2, §§3.4–3.6; Tau Ceti classification of simple modules of the general linear Lie algebra, highest-weight classification, Weyl invariance and duals for Lie algebras with nondegenerate Killing form, simplicity of the symplectic Lie algebra and complete reducibility.

**Check.** For $n=1$ the module for $(\lambda\mid\omega)$ has dimension $\lambda+1$ for each
$\omega\in K$.

### 4.2 Highest weights in a tensor product

Let $F$ be a finite-dimensional $L_0$-module on which $H$ acts diagonally, and $\Lambda\in D_+$.
Prove that $F\otimes V_0(\Lambda)$ is a direct sum of simple $L_0$-modules, and that every
$V_0(\mu)$ in it has $\mu=\Lambda+\nu$ for a weight $\nu$ of $F$. The multiplicity of
$V_0(\Lambda+\nu)$ is at most the dimension of the weight space $F_\nu$.

Complete reducibility holds because the centre of $L_0$ acts diagonally. For the second claim let
$\xi$ be the functional on $V_0(\Lambda)$ that is $1$ on the highest weight vector and zero on the
other weight spaces. A subspace of $V_0(\Lambda)$ that is stable under $H$ and the positive root
vectors and on which $\xi$ vanishes is zero, because it would contain the highest weight vector.
Therefore $1\otimes\xi$ is injective on the vectors of $F\otimes V_0(\Lambda)$ killed by the positive
root vectors, and it maps a vector of weight $\mu$ into $F_{\mu-\Lambda}$.

(Derived here.)

*Needs:* §4.1; Tau Ceti complete reducibility for reductive Lie algebras whose centre acts diagonalisably.

**Check.** For $F$ the natural module of $\mathfrak{gl}_ m$ the possible weights are
$\Lambda+\varepsilon_i$, each with multiplicity at most one.

### 4.3 Kac modules

Let $\Lambda\in D_+$. Let $L_+$ act on $V_0(\Lambda)$ by zero, put it in even degree and define

$$
\bar V(\Lambda)=U(L)\otimes_{U(L_0\oplus L_+)}V_0(\Lambda).
$$

Prove $\bar V(\Lambda)\simeq\Lambda(L_-)\otimes V_0(\Lambda)$ as graded $L_0$-modules, where
$\Lambda(L_-)$ is the ordinary exterior algebra. Prove $\dim \bar V(\Lambda)=2^d\dim V_0(\Lambda)$ with
$d=\dim L_-$, and that $L_-$ acts by exterior multiplication. Define level $k$ as
$\Lambda^k(L_-)\otimes V_0(\Lambda)$. It is the eigenspace of $E$ for the eigenvalue
$\Lambda(E)-k$, and it has parity $k$ modulo $2$. Prove that $L_+$ maps level $k$ to level $k-1$
and that every subspace stable under $E$ is the sum of its intersections with the levels.
Construct the projection to level zero as an $L_0$-homomorphism that vanishes on $L_-\bar V(\Lambda)$.

(Kac 1978, pp. 612–613, for the module and Proposition 2.1(c), p. 610, for its dimension. The levels
are treated in Zhang–Gould 1990, (3)–(4), p. 1890.)

*Needs:* §§2.1–2.3, §3.6, §4.1; Mathlib exterior powers and diagonalisable endomorphisms.

**Check.** For $\mathfrak{gl}(1|1)$ let $w=E_{\bar11}v$. Then $E_{1\bar1}w=(\lambda+\omega)v$.

### 4.4 The simple quotient and the classification

Prove that $\bar V(\Lambda)$ has a unique maximal submodule: a proper submodule does not meet level zero,
so the sum of all proper submodules is proper. Let $V(\Lambda)$ be the simple quotient, with the
induced levels.

Prove the classification. Every finite-dimensional simple $L$-module is isomorphic to exactly one of
the modules $V(\Lambda)$ and $\Pi V(\Lambda)$ with $\Lambda\in D_+$. To find $\Lambda$, take an
eigenvalue $c$ of $E$ such that $c+1$ is not an eigenvalue. It exists because $E$ has
at least one and only finitely many eigenvalues and $K$ has characteristic zero. The eigenspace for $c$
is graded, stable under $L_0$ and killed by $L_+$, which maps it to the eigenspace for $c+1$. Choose a
homogeneous simple $L_0$-submodule and apply the adjunction of §2.3. Prove that
$V(\Lambda)$ contains, up to a scalar, exactly one vector killed by $L_+$ and by all $x_\alpha$ with
$\alpha\in\Phi_0^+$, and that its weight is $\Lambda$.

For $\mathfrak{gl}(m|n)$ prove $V(\Lambda)\otimes\chi_s\simeq V(\Lambda')$ with
$\Lambda'=(\lambda_1+s,\dots,\lambda_m+s\mid\omega_1-s,\dots,\omega_n-s)$, and prove that the pullback
of $V(\Lambda')$ along the isomorphism $\theta$ of §3.1 is $V(\Lambda)$ up to parity if
$\Lambda'=(-\omega_n,\dots,-\omega_1\mid-\lambda_m,\dots,-\lambda_1)$.

(Kac 1978, Propositions 2.2 and 2.3, p. 611, and Proposition 2.4, p. 613, and Kac 1977,
Theorem 8(c), p. 84, for the basic classical Lie superalgebras. The passage to $\mathfrak{gl}(m|n)$,
the parity of the highest weight vector, and the statements on $\chi_s$ and $\theta$ are derived
here. In Lean the classification is `exists_gl_simple`, `GlAction.Simple.exists_highest`,
`GlAction.Simple.iso_of_highest` and `GlAction.Simple.highest_unique`, with the corresponding
statements for `OspAction`.)

*Needs:* §1.3, §2.3, §§3.1–3.2, §3.6, §4.1, §4.3; Mathlib eigenvalues over algebraically closed fields.

**Check.** For $\mathfrak{gl}(1|1)$ the module $V(\lambda\mid\omega)$ has dimension $1$ if
$\lambda+\omega=0$ and dimension $2$ otherwise.

### 4.5 Highest and lowest components

Let $V=V(\Lambda)$ have levels $V_0,\dots,V_e$ with $V_e\ne0$. Prove
$V_0=\lbrace v:L_+v=0\rbrace$ and $V_e=\lbrace v:L_-v=0\rbrace$, and that both are simple
$L_0$-modules. If $W$ is a simple $L_0$-submodule at level $k$ that is killed by $L_+$, then
$V=\Lambda(L_-)W$ has no levels below $k$, so $k=0$ and $W=V_0$. The other case is symmetric.

Let $\overline\Lambda$ be the highest weight of the $L_0$-module $V_e$. Prove that the dual of
$V(\Lambda)$ is, up to parity, $V(\Lambda^{\ast})$, where $\Lambda^{\ast}$ is the highest weight of the
dual of $V_0(\overline\Lambda)$, which is given in §4.1.

(Kac 1977, Proposition 5.2.5(a), p. 82, for the highest component. The statement on the dual is
derived here.)

*Needs:* §1.4, §2.2, §3.6, §§4.1–4.4; Mathlib dual spaces.

**Check.** The natural module of $\mathfrak{gl}(m|n)$ with $m\ge2$ is $V(1,0,\dots,0\mid0,\dots,0)$.
Its lowest component has highest weight $(0,\dots,0\mid1,0,\dots,0)$, and its dual has highest weight
$(0,\dots,0\mid0,\dots,0,-1)$.

## Layer 5: typical weights

### 5.1 The chain of odd root vectors

Let $v$ be a highest weight vector of $V_0(\Lambda)\subseteq \bar V(\Lambda)$ and use the order
$\beta_1,\dots,\beta_d$ of §3.6. Put $w_0=v$ and $w_r=x_{-\beta_r}w_{r-1}$. Prove by induction that
$w_r$ is killed by all $x_\alpha$ with $\alpha\in\Phi_0^+$ and that $x_{\beta_r}w_{r-1}=0$. The
first claim holds because $[x_\alpha,x_{-\beta_s}]$ is a multiple of an earlier $x_{-\beta_q}$,
which then occurs twice in the product. The second holds because $[x_{\beta_r},x_{-\beta_q}]$ is for
$q\lt r$ a multiple of a positive even root vector. Deduce

$$
x_{\beta_r}w_r=\Bigl(\Lambda-\sum_{q\lt r}\beta_q,\beta_r\Bigr)w_{r-1}=(\Lambda+\rho,\beta_r)w_{r-1},
\qquad
x_{\beta_1}\cdots x_{\beta_d}w_d=\prod_{\beta\in\Phi_1^+}(\Lambda+\rho,\beta)v.
$$

(The chain is derived here. The product is, up to a nonzero factor, (14) in Gould 1989, p. 1213, and
the polynomial in the proof of Proposition 2.9 in Kac 1978, pp. 617–618.)

*Needs:* §3.6, §4.3; Mathlib finite products.

**Check.** For $\mathfrak{gl}(2|1)$ the two factors are $\lambda_2+\omega$ and
$\lambda_1+\omega+1$. For $\mathfrak{osp}(2|2)$ they are $-\lambda-\omega$ and $\lambda-\omega+2$.

### 5.2 The simplicity criterion

Let $T_-$ span $\Lambda^d(L_-)$. Prove that every nonzero subspace of $\bar V(\Lambda)$ that is stable
under $L_-$ and $[L_0,L_0]$ contains $T_-\otimes V_0(\Lambda)$. Take a nonzero vector, its nonzero
component of lowest level $k$ and an element of $\Lambda^{d-k}(L_-)$ that pairs nontrivially with
it. The result is a nonzero vector of $T_-\otimes V_0(\Lambda)$, which is simple for $[L_0,L_0]$.

Prove that $\bar V(\Lambda)$ is simple iff $(\Lambda+\rho,\beta)\ne0$ for all $\beta\in\Phi_1^+$. If the
product in §5.1 is nonzero, every nonzero submodule contains $v$. If it is zero, consider the
submodule generated by $T_-\otimes V_0(\Lambda)$. By §2.2 its component at level zero is the image of the
$L_0$-homomorphism $\Lambda^d(L_+)\otimes(T_-\otimes V_0(\Lambda))\to V_0(\Lambda)$ between simple
modules. This map is zero because it kills a nonzero vector. So the submodule is proper.

Call $\Lambda$ typical if the criterion holds. Deduce that for typical $\Lambda$ the module
$V(\Lambda)$ has $d+1$ levels, the lowest component $V_0(\Lambda-2\rho_1)$, dimension
$2^d\dim V_0(\Lambda)$ and superdimension zero. For other $\Lambda$ it has at most $d$ levels.

(Kac 1978, Proposition 2.9, p. 617, for the criterion, Theorem 1, pp. 615–616, for equivalent
conditions, and Proposition 2.10, p. 619, for the dimension and superdimension; Gould 1989, Lemma 1,
p. 1213, and Theorem 1, p. 1214, for the first statement and a proof close to the one here. The Lean
form is `GlAction.Simple.finrank_eq_iff` and `OspAction.Simple.finrank_eq_iff`.)

*Needs:* §2.2, §3.6, §§4.3–4.5, §5.1; Mathlib exterior algebras and top exterior powers.

**Check.** For $m\ge2$ the natural module of $\mathfrak{gl}(m|n)$ is not typical, since
$(\Lambda+\rho,\alpha_s)=0$.

### 5.3 Restriction to the special linear Lie superalgebra

Let $m,n\ge1$, including $m=n$. Prove that the dual of $\bar V(\Lambda)$ is isomorphic to a Kac module up
to parity. The dual of level $d$, the space $T_-\otimes V_0(\Lambda)$, is killed by $L_+$. It
generates the dual of $\bar V(\Lambda)$ over $\Lambda(L_-)$, because the products
$\Lambda^k(L_-)\times\Lambda^{d-k}(L_-)\to\Lambda^d(L_-)$ are nondegenerate pairings. Compare
dimensions. By §5.2, $\bar V(\Lambda)$ and its dual have unique minimal nonzero
$\mathfrak{sl}(m|n)$-submodules. Dualise to show that $\bar V(\Lambda)$ has a unique maximal
$\mathfrak{sl}(m|n)$-submodule. Let $g$ be multiplication by $2^k$ on level $k$. For $X$ in $L_0$, $L_+$
or $L_-$ the operator $gXg^{-1}$ is a nonzero multiple of $X$, so $g$ permutes the
$\mathfrak{sl}(m|n)$-submodules, and by uniqueness it preserves the maximal one. The eigenvalues $2^k$
are distinct, so this submodule is the sum of its intersections with the levels. Hence it is stable
under $E$, and it equals the maximal $\mathfrak{gl}(m|n)$-submodule. Deduce that $V(\Lambda)$ is simple
for $\mathfrak{sl}(m|n)$.

Prove that every finite-dimensional simple $\mathfrak{sl}(m|n)$-module is the restriction of some
$V(\Lambda)$ or $\Pi V(\Lambda)$, and that $V(\Lambda)$ and $V(\Lambda')$ have isomorphic
restrictions iff $\Lambda'-\Lambda$ is a multiple of $(1,\dots,1\mid-1,\dots,-1)$. The vectors
killed by $L_+$ form a nonzero module for the even part of $\mathfrak{sl}(m|n)$. Take a homogeneous
simple submodule of it, extend it to $\mathfrak{gl}_ m\oplus\mathfrak{gl}_ n$ and use the adjunction
of §2.3. By §2.2 the restriction of $\bar V(\Lambda)$ is the module induced from the sum of $L_+$
and the even part of $\mathfrak{sl}(m|n)$. For the last statement compare the components
$\lbrace v:L_+v=0\rbrace$.

For $n\ge2$ deduce that the finite-dimensional simple modules of $\mathfrak{psl}(n|n)$ are, up to
parity, the $V(\Lambda)$ with $\sum_i\lambda_i+\sum_\mu\omega_\mu=0$, since this sum is the scalar
by which the identity matrix acts.

(Derived here.)

*Needs:* §1.4, §§2.2–2.3, §3.3, §3.6, §§4.1–4.5, §5.2; Mathlib dual annihilators.

**Check.** For $\mathfrak{sl}(1|1)$ the identity matrix acts on $V(\lambda\mid\omega)$ by
$\lambda+\omega$. This number determines the restriction.

### 5.4 The Casimir element on the even components

Prove that $C$ acts on $\bar V(\Lambda)$, and hence on $V(\Lambda)$, by $(\Lambda,\Lambda+2\rho)$. Write
$C$ in dual bases of root vectors and move the vectors for positive roots to the right. This gives
$C=\sum_kh_kh^k+2h_\rho+2\sum_\alpha x_{-\alpha}x_\alpha$, where $(h_k)$, $(h^k)$ are dual bases of
$H$, $\alpha$ runs over all positive roots and $(x_\alpha,x_{-\alpha})=1$.

Put $\Gamma=\sum_{\beta\in\Phi_1^+}x_{-\beta}x_\beta$. Prove that $\Gamma$ commutes with $L_0$ and that
it acts on every $L_0$-submodule of $\bar V(\Lambda)$ or $V(\Lambda)$ isomorphic to $V_0(\mu)$ by

$$
\tfrac12(\Lambda-\mu,\Lambda+\mu+2\rho).
$$

For $\mu=\Lambda-\beta$ with $\beta\in\Phi_1^+$ this is $(\Lambda+\rho,\beta)$. Prove that if
$V_0(\Lambda-\beta)$ occurs in level one of $\bar V(\Lambda)$, then it occurs in $V(\Lambda)$ iff
$(\Lambda+\rho,\beta)\ne0$. If it survives, then $\Gamma$ is not zero on it: $\Gamma$ is the
composition of $u\mapsto\sum_\beta x_{-\beta}\otimes x_\beta u$ and the multiplication
$L_-\otimes V_0(\Lambda)\to V(\Lambda)$, and the component has multiplicity one in
$L_-\otimes V_0(\Lambda)$ by §4.2.

(Kac 1978, Proposition 2.5, p. 614, for the eigenvalue of $C$ in the form
$(\Lambda+\rho,\Lambda+\rho)-(\rho,\rho)$; Zhang–Gould 1990, p. 1892, for the eigenvalue of $\Gamma$
in the case of $\mathfrak{osp}(2|2n)$. The statement on level one is derived here.)

*Needs:* §2.4, §3.6, §§4.1–4.5; Mathlib finite sums.

**Check.** For $\mathfrak{gl}(1|1)$ the element $\Gamma$ acts on level one of $\bar V(\lambda\mid\omega)$ by
$\lambda+\omega$.

### 5.5 Simple modules as submodules

For $\mu\in D_+$ let $L_-$ act on $V_0(\mu)$ by zero and put
$\bar V^-(\mu)=U(L)\otimes_{U(L_0\oplus L_-)}V_0(\mu)$. Let $T_+$ span $\Lambda^d(L_+)$. Prove for all
$\Lambda\in D_+$ that the submodule of $\bar V^-(\Lambda-2\rho_1)$ generated by
$T_+\otimes V_0(\Lambda-2\rho_1)$ is isomorphic to $V(\Lambda)$ up to parity. The argument of §5.2 with
$L_+$ and $L_-$ exchanged shows that it is simple. Its generating component is killed by $L_+$ and
has highest weight $\Lambda$.

(Gould 1989, (15) and Theorem 2, p. 1214.)

*Needs:* §2.3, §3.6, §4.1, §§4.4–4.5, §5.2; Mathlib top exterior powers.

### 5.6 Weight multiplicities and the modules of a small example

For typical $\Lambda$ prove that the generating function of the weight multiplicities of
$V(\Lambda)$ is $\prod_{\beta\in\Phi_1^+}(1+e^{-\beta})$ times that of $V_0(\Lambda)$. With signs for
the parity, the factors are $1-e^{-\beta}$.

Determine all simple modules of $\mathfrak{gl}(2|1)$. Let $\Lambda=(\lambda_1,\lambda_2\mid\omega)$ and
$j=\lambda_1-\lambda_2\in\mathbb N$. If $\lambda_2+\omega$ and $\lambda_1+\omega+1$ are both nonzero, the
dimension is $4(j+1)$. If $\lambda_2+\omega=0$, the module has two levels, and its dimension is
$2j+1$. If $\lambda_1+\omega+1=0$, it has two levels, and its dimension is $2j+3$. The exception is
$j=0$, $\lambda_2+\omega=0$, where only one level occurs.

(Kac 1978, Proposition 2.8, p. 617, for the characters of typical modules. The list for
$\mathfrak{gl}(2|1)$ is derived here.)

*Needs:* §3.6, §§4.1–4.5, §§5.2–5.4; Mathlib finitely supported functions.

**Check.** The adjoint module of $\mathfrak{sl}(2|1)$ is the restriction of $\Pi V(1,0\mid-1)$, since
its highest weight vector $E_{1\bar1}$ is odd. It has
levels of dimensions $2,4,2$ and total dimension $8=4\cdot2$.

## Worked examples

- $\mathfrak{gl}(1|1)$. All simple modules, with parity, and the module $\bar V(\lambda\mid-\lambda)$ with
  a submodule that has no complement. This uses §§4.3–4.4 and §5.2.
- *The natural module of* $\mathfrak{osp}(2|2n)$. It is $V(0,\dots,0\mid1)$ with levels of dimensions
  $1,2n,1$, spanned by $e_+$, the $f_i$ and $e_-$. Its highest weight is not typical, since
  $(\Lambda+\rho,\delta-\varepsilon_2)=0$ for $n\ge2$. For $n=1$ it is typical, and the module is
  $\bar V(0\mid1)$, of dimension $4$. This uses §3.5, §4.4 and §5.2.
- *A family on a fixed space.* The weight $(0,\dots,0\mid\omega)$ of $\mathfrak{osp}(2|2n)$ is
  typical iff $\omega$ is not one of the integers $0,\dots,2n$ other than $n$. For typical $\omega$
  the module $V(0,\dots,0\mid\omega)$ is $\Lambda(K^{2n})$ as an
  $\mathfrak{sp}_ {2n}$-module, and the action of $\mathfrak{sp}_ {2n}$ does not depend on $\omega$.
  In the basis of §4.3 the $\phi_i$ do not depend on $\omega$ either, and only $\Omega$ and the
  $\psi_i$ vary. This uses §3.6 and §5.2.
- *A coincidence in low rank.* Prove that $\mathfrak{osp}(2|2)\cong\mathfrak{sl}(2|1)$ by
  $\psi_i\mapsto E_{i\bar1}$, $\phi_i\mapsto2E_{\bar1i}$,
  $a_{ij}\mapsto2E_{ij}-\delta_{ij}(E_{11}+E_{22})$ and
  $\Omega\mapsto-(E_{11}+E_{22}+2E_{\bar1\bar1})$. This uses §3.3 and §3.5.
- $\mathfrak{gl}(2|1)$. The complete list in §5.6, including the natural module $(1,0\mid0)$, its
  dual $(0,0\mid-1)$ and the module $(1,0\mid-1)$.

## Downstream consumers

UnitaryLieSuperalgebras uses the presentations of §3.2 and §3.5, the common structure of §3.6, the
classification of §4.4, the highest and lowest components of §4.5, the restriction theorem of §5.3
and the Casimir values of §5.4. The Poincaré–Birkhoff–Witt theorem and the induced modules of Layer 2
serve every highest-weight theory of Lie superalgebras and make no use of Layers 3 to 5.

## Scope and ownership

This roadmap owns Lie superalgebras as graded vector spaces with a bracket, their modules, their
enveloping algebras, the algebras of Layer 3, and the finite-dimensional simple modules of
$\mathfrak{gl}(m|n)$, $\mathfrak{sl}(m|n)$ and $\mathfrak{osp}(2|2n)$. The gradings are internal
gradings on ordinary vector spaces, and signs appear in the formulas.

MonoidalSupercategories owns the symmetric monoidal category of superspaces, in its §0.1, and
superalgebras and supercategories over it. The present §0.3 owns only the formulas on internally
graded spaces that the modules of Layer 1 use: the exchange, the action of $S_N$ on tensor powers, and
the bases of $S^N(V)$ and $\Lambda^N(V)$. The present §1.7 compares the two descriptions, and it is the
only section here that uses MonoidalSupercategories. That roadmap does not use this one.

RepresentationTheory/LieHighestWeight owns the representation theory of ordinary semisimple and
reductive Lie algebras. UnitaryLieSuperalgebras owns star operations, Hermitian forms and
positivity. It also owns the list of simple constituents of tensor powers of the natural module,
which follows there from positivity.

The following subjects lie outside this roadmap: Kac's classification of the simple Lie
superalgebras, the exceptional algebras and the algebras $P(n)$, $Q(n)$ and of Cartan type; the
roots and the finite-dimensional modules of $\mathfrak{osp}(M|2n)$ for $M\ne2$; systems of positive roots
other than the one in §3.6; Weyl's formulas for the characters and dimensions of the modules
$V_0(\Lambda)$; the characters of simple modules
with highest weights that are not typical; the characterisation of the Lie superalgebras for which
all finite-dimensional modules are completely reducible; quantised enveloping algebras; and Lie
supergroups.

## Exact supplier contracts

### From Mathlib

- `Submodule`, `DirectSum`, `LinearMap.trace`, `Module.Dual`, `TensorProduct`, `TensorAlgebra`,
  `SymmetricAlgebra`, `ExteriorAlgebra` and `Module.Basis` supply the linear algebra. The
  grading on the enveloping algebra and the bases in §0.3 and §2.2 are targets here.
- `TensorProduct.gradedComm` and `TensorProduct.gradedComm_symm`, in
  `LinearAlgebra/TensorProduct/Graded/External.lean`, supply the exchange of §0.3 and the fact that its square
  is one, for direct sums of families indexed by `ZMod 2`. `GradedTensorProduct`, in
  `LinearAlgebra/TensorProduct/Graded/Internal.lean`, is the tensor product of graded algebras with the
  signed product, which is the rule for $(X\otimes Y)(X'\otimes Y')$ in §0.3. The transport to an internal
  grading, the action of $S_N$ and the other signs are targets here.
- `LieAlgebra`, `LieModule`, `LieSubmodule`, `UniversalEnvelopingAlgebra` and `Matrix.single` supply the
  ordinary theory on $L_0$. `LieAlgebra.Orthogonal.so` and `LieAlgebra.Symplectic.sp` are the
  models for the two summands in §3.4.
- `IsSimpleModule.lsmul_surjective_of_isAlgClosed` is Burnside's theorem, used in §1.6.
- `LieAlgebra.hasCentralRadical_and_of_isIrreducible_of_isFaithful` gives the reductivity in §3.7.

### From Tau Ceti

Paths are relative to `TauCeti/`.

- `Algebra/Module/GradedModule/Internal.lean` supplies `TauCeti.InternalGrading`, used with index type
  `ZMod 2`. Its Koszul signs and those of `LinearAlgebra/SignedSymmetricAlgebra` are for
  $\mathbb Z$-gradings. `TauCeti.InternalGrading.ofParity` in
  `Algebra/Module/GradedModule/Coarsen.lean` connects the two.
- `Algebra/WordFiltration/Basic.lean` and `Algebra/WordFiltration/AssociatedGraded.lean` supply
  `TauCeti.Algebra.wordFiltration` and its associated graded algebra for §2.2. The ordinary theorem is
  `Module.Basis.pbwBasis` in `Algebra/Lie/UniversalEnveloping/PBW/Basis.lean`.
- `LinearAlgebra/TensorProduct/Balanced/Extension.lean` supplies `TauCeti.BalancedExtension` with
  `includeRight` and `lift` for the adjunction in §2.3.
- `LinearAlgebra/TensorProduct/Balanced/Basis.lean` supplies `Module.Basis.balancedTensorProductEquiv`
  for §2.3: a basis of $U(L)$ as a right $U(M)$-module gives coordinates in $B$ on the balanced tensor
  product, without assuming that $B$ is free over $U(M)$. The identification with the module used for
  the adjunction, the resulting $K$-basis and the grading are targets here.
- `Algebra/Lie/GeneralLinear/HighestWeight.lean` supplies `TauCeti.IsGlDominantIntegral` and
  `TauCeti.IsGlHighestWeightVector`, and `Algebra/Lie/GeneralLinear/Classification.lean` supplies
  `TauCeti.existsUnique_isGlDominantIntegral_and_nonempty_lieModuleEquiv_glIrreducible`. They are
  applied to the two blocks separately.
- `Algebra/Lie/GeneralLinear/Carrier.lean` supplies the simple module `TauCeti.glIrreducible` with
  `TauCeti.isGlHighestWeightVector_glIrreducibleGenerator`. For $\mathfrak{gl}_ {2n}$ it is the module
  that §4.1 restricts to the symplectic Lie algebra.
- `Algebra/Lie/HighestWeight/Existence.lean` supplies
  `TauCeti.existsUnique_isDominantIntegral_highestWeight_of_finiteDimensional_irreducible`, and
  `Algebra/Lie/HighestWeight/FiniteDimensional.lean` supplies
  `TauCeti.finiteDimensional_irreducibleQuotient_of_isDominantIntegral` and
  `TauCeti.exists_isDominantIntegral_nonempty_lieModuleEquiv_irreducibleQuotient`. They give the
  classification for $\mathfrak{sp}_ {2n}$ in §4.1 once its Cartan subalgebra, base and dominant weights are
  identified.
- `Algebra/Lie/Weights/WeylInvariance.lean` supplies `TauCeti.finrank_weightSpace_weylGroup_smul`, and
  `Algebra/Lie/HighestWeight/Dual.lean` supplies `TauCeti.exists_isHighestWeightVector_dual`, for the
  weight multiplicities and the duals in §4.1.
- `Algebra/Lie/Symplectic/IsSimple.lean` supplies `LieAlgebra.Symplectic.isSimple_sp`, and
  `Algebra/Lie/HighestWeight/CompleteReducibility.lean` supplies `TauCeti.exists_isCompl_of_isKilling`.
- `Algebra/Lie/Reductive/CompleteReducibility.lean` supplies
  `TauCeti.complementedLattice_lieSubmodule_of_isSemisimple_center` for §4.2.

### From other roadmaps

- MonoidalSupercategories §0.1 supplies the symmetric monoidal category of superspaces, there called
  `SuperModuleCat`, its braiding with the sign, and the object given by an internally graded module.
  Only §1.7 uses it.

## Prior formalization

This section is secondary. It records existing Lean developments and prescribes nothing. Both
repositories are licensed under Apache-2.0, and a proof adapted from them keeps the attribution. Each
statement is to be compared with the target here before it is used.

- [formal-papers](https://github.com/google-deepmind/formal-papers), commit `2cc8a2f`, directory
  `PaperLib/Algebra/LieSuperalgebra/`. Its README says that the formalizations are generated by AI
  systems and that mistakes in definitions and statements are to be expected.
  - [`Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/Basic.lean): the class `LieSuperalgebra`, over a commutative
    ring, has the axioms of `SuperBracket` (§1.1). It is stated for a family of submodules with
    `DirectSum.Decomposition` and not for `TauCeti.InternalGrading`.
  - [`EnvelopingAlgebra.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/EnvelopingAlgebra.lean) and
    [`EnvelopingPBW.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/EnvelopingPBW.lean): the
    enveloping algebra with its grading and universal property (§2.1), and `pbwUnifiedBasis`, the basis
    of §2.2 for any linearly ordered homogeneous basis. The theorem assumes characteristic zero, and
    §2.2 asks for characteristic not 2 or 3. The places where the file invokes the assumption
    explicitly need only that 2 and 3 are nonzero, so the proof may carry over.
    The associated graded algebra of §2.2 is not there.
  - [`RelativeEnvelopingPBW.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/RelativeEnvelopingPBW.lean):
    the factorisation of $U(L)$ for two complementary subalgebras, and induction from a character.
    §2.3 induces from any module, as the Kac modules of §4.3 require.
  - [`UniversalEnveloping.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/UniversalEnveloping.lean): the
    quadratic Casimir element of an invariant form and its centrality (§2.4).
  - [`Morphism.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/Morphism.lean): homomorphisms,
    $\mathfrak{gl}(m|n)$ and $\mathfrak{sl}(m|n)$ as block matrices, and $\mathfrak{osp}$ as the
    endomorphisms that preserve a bilinear form (§3.1, §3.3 and §3.4).
  - [`HighestWeight.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/HighestWeight.lean) and
    [`IrreducibleQuotient.lean`](https://github.com/google-deepmind/formal-papers/blob/2cc8a2f46a70c94aab71b4035c9d1f336232800d/PaperLib/Algebra/LieSuperalgebra/IrreducibleQuotient.lean):
    graded modules (§1.3), Verma modules for a triangular decomposition, and their simple quotients,
    which are determined by the highest weight and the parity. The finite-dimensional classification of
    §4.4, Kac modules and typical weights are not there.
- [string-diagrams-lean](https://github.com/apellis/string-diagrams-lean), commit `4cce11c`:
  [`SVec.lean`](https://github.com/apellis/string-diagrams-lean/blob/4cce11c56712c41a58a7bcca016645ae6938bf87/StringDiagrams/Super/SVec.lean) and
  [`SVecBraided.lean`](https://github.com/apellis/string-diagrams-lean/blob/4cce11c56712c41a58a7bcca016645ae6938bf87/StringDiagrams/Super/SVecBraided.lean)
  construct the supercategory of superspaces and its symmetric braiding, with the hexagon identities.
  An object is a module with the projection onto its odd part, so the formulas are those of §0.3.
  MonoidalSupercategories uses this repository as a source, and §1.7 is stated for the category of that
  roadmap.

## References

- V. G. Kac, *Lie superalgebras*, Advances in Mathematics **26** (1977), 8–96. The general theory,
  the families of Layer 3 and the two types.
- V. G. Kac, *Representations of classical Lie superalgebras*, in: Differential Geometrical Methods in
  Mathematical Physics II, Lecture Notes in Mathematics **676**, Springer, 1978, 597–626. Kac modules
  and typical weights.
- M. Scheunert, *The Theory of Lie Superalgebras*, Lecture Notes in Mathematics **716**, Springer, 1979.
  The Poincaré–Birkhoff–Witt theorem and the graded linear algebra.
- M. D. Gould, *Atypical representations for type-I Lie superalgebras*, Journal of Physics A **22**
  (1989), 1209–1221. The construction in §5.5.
- R. B. Zhang and M. D. Gould, *Classification of star and grade-star representations of* $C(n+1)$,
  Journal of Mathematical Physics **31** (1990), 1889–1897. The generators in §3.5.
- S.-J. Cheng and W. Wang, *Dualities and Representations of Lie Superalgebras*, Graduate Studies in
  Mathematics **144**, American Mathematical Society, 2012. Further reading. No statement here is taken
  from it.
- I. M. Musson, *Lie Superalgebras and Enveloping Algebras*, Graduate Studies in Mathematics **131**,
  American Mathematical Society, 2012. Further reading. No statement here is taken from it.
