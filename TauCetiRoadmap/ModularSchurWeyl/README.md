# Roadmap: Schur algebras and modular Schur–Weyl duality

**Summary.** Let $R$ be a commutative ring, $d\geq 1$, and $n\geq 0$. The Schur algebra,
the dual of the degree-$n$ polynomial coordinates on $d\times d$ matrices, acts on
$T=(R^d)^{\otimes n}$. This action identifies it with the centralizer of place permutations
and commutes with arbitrary change of scalars. Over every field $k$, the place permutations
span the full commutant of the Schur algebra. For $d\geq n$ the multilinear weight space
gives an exact functor $F$ from homogeneous polynomial representations of degree $n$ to
$k\mathfrak S_n$-modules. In characteristic $p>0$ it takes the costandard module
$\nabla(\lambda)$ to the row Specht module $S^\lambda$, the Weyl module $\Delta(\lambda)$
to the dual Specht module $S_\lambda$, and the simple $L(\lambda)$ to $D_\lambda$ for
$p$-restricted $\lambda$ and to zero otherwise. The columns of the Schur decomposition
matrix at the restricted weights thus give the lower-labelled symmetric-group decomposition matrix.

SchurWeyl supplies the tensor actions and their characteristic-zero comparison.
ReductiveGroups supplies the polynomial category and its highest weights.
IntegralRepresentationsOfGeneralLinearGroups supplies the integral Weyl and costandard
models. SymmetricGroupBlocks supplies the Specht modules and their simple constituents.

Layer 0 identifies the two commutants. Layer 1 constructs the multilinear idempotent
and the Schur functor. Layer 2 determines the images of costandard, Weyl and simple modules.

## Conventions

- Write $v_I=v_{I_1}\otimes\cdots\otimes v_{I_n}$ for the basis tensor of a word
  $I:\{1,\ldots,n\}\to\{1,\ldots,d\}$. The right place action is
  $v_I\sigma=v_{I\circ\sigma}$, with $\sigma\tau=\sigma\circ\tau$. The native left
  action sends $v_I$ to $v_{I\circ\sigma^{-1}}$. Inversion identifies their images in
  $\operatorname{End}_R(T)$. The Schur algebra acts on the left.
- Put $C_R(d,n)=R[x_{ab}]_n$, with comultiplication induced by matrix multiplication,
  and $S_R(d,n)=C_R(d,n)^*$ with convolution. A degree-$n$ polynomial representation
  is a right $C_R(d,n)$-comodule. Over a field the simple polynomial highest weights are
  partitions of $n$ with at most $d$ parts. Use the upper triangular positive Borel.
  The Weyl module $\Delta(\lambda)$ has head $L(\lambda)$ and its transpose dual
  $\nabla(\lambda)$ has socle $L(\lambda)$.
- In characteristic $p>0$, the upper label $D^\mu$ denotes the simple head of the row
  Specht module $S^\mu$ when each positive part of $\mu$ occurs fewer than $p$ times.
  Write $S_\lambda=(S^\lambda)^*$ with the contragredient action. A partition is
  $p$-restricted if $\lambda_i-\lambda_{i+1}<p$ for all $i$, using trailing zeros.
  For such $\lambda$ the socle $D_\lambda$ of $S^\lambda$ is isomorphic to
  $D^{\lambda'}\otimes\operatorname{sgn}$, where $\lambda'$ is the transpose.
  Write $\mu\unlhd\lambda$ when $\lambda$ dominates $\mu$.

## Layer 0: Tensor space and its two centralizers

Construct the algebra isomorphism $\Phi_R:S_R(d,n)\to\operatorname{End}_{R\mathfrak S_n}(T)$
by its matrix in the word basis. Put
$x_{I,J}=\prod_{t=1}^n x_{I_t,J_t}$. Then

$$
\Phi_R(f)v_J=\sum_I f(x_{I,J})v_I .
$$

The identity $\Delta x_{I,J}=\sum_K x_{I,K}\otimes x_{K,J}$ gives matrix
multiplication, and the counit gives the identity matrix. Two pairs of words are in
the same simultaneous place-permutation orbit exactly when their matrices of letter-pair
counts agree. The functional dual to the monomial of exponent matrix $m$ therefore
acts by the indicator matrix of that orbit. Commuting with every place permutation
says exactly that the entries are constant on these orbits. The indicators form an
integral basis, so the comparison and its inverse commute with extension along every
$R\to R'$. Transport the equivalence between right $C_R(d,n)$-comodules and left
modules over its finite free dual across $\Phi_R$. Explicitly, if $\xi_m$ is dual to
the monomial $x^m$, recover the coaction from a left module by
$v\mapsto\sum_m \xi_m v\otimes x^m$.

For every field $k$, identify $\operatorname{End}_{S_k(d,n)}(T)$ with the image of the
right place action of $(k\mathfrak S_n)^{\mathrm{op}}$. For infinite $k$ the operators
$g^{\otimes n}$ with $g\in GL_d(k)$ span $\Phi_k(S_k(d,n))$ by density of the
invertible matrices. For the reverse inclusion, Doty's Corollary 12 and Propositions
14–15 compute the dimensions of the place image and of the $GL_d(k)$-commutant
by comparison with their complex dimensions. These are equal by SchurWeyl §8.1.
For finite $k$, extend to $k(t)$. Commuting with the orbit
matrices is a finite system of linear equations. Its kernel and the image of the place
action both extend to those over $k(t)$, so the equality descends. The place action
of the group algebra is faithful exactly when $d\geq n$. The two centralizer
signatures use the native dual monomial and tensor bases. [Suggested.lean](Suggested.lean)

**Checks.** For $n=0$ the empty word and the monomial $1$ identify $\Phi_R$ with
scalar multiplication on $R$. For $d=2,n=1$ the functional dual to $x_{12}$ sends
$v_2$ to $v_1$ and kills $v_1$, as in the degree-one matrix algebra comparison.
For $k=\mathbb F_2$ and $d=n=2$ there are ten degree-two monomials in four
matrix entries. The six elements of $GL_2(\mathbb F_2)$ span a space of dimension
at most six on $T$, while the centralizer of the place permutations has dimension ten.
The reverse commutant has basis the identity and the switch of the two tensor factors.

## Layer 1: The exact Schur functor

For each weak composition $\alpha$ of $n$ into $d$ parts, take the basis element
$e_\alpha$ dual to $\prod_a x_{aa}^{\alpha_a}$. Its orbit matrix is the diagonal
projector onto words of content $\alpha$. Prove that these idempotents are pairwise
orthogonal and sum to one. On any homogeneous polynomial module $M$, restriction of
the coaction to diagonal matrices identifies $e_\alpha M$ with the torus weight
space of weight $\alpha$, also over a finite field.

Fix a field $k$ and $d\geq n$, and abbreviate $S=S_k(d,n)$. Put $e=e_{(1^n,0^{d-n})}$
and $w=(1,\ldots,n)$. The map $a\mapsto v_w a$ identifies the right regular
$k\mathfrak S_n$-module with $eT$. Restriction to $eT$ identifies $eSe$ with
$\operatorname{End}_{k\mathfrak S_n}(eT)$, with inverse given by extension by zero
on $(1-e)T$. Left multiplication on the right regular module now gives
$k\mathfrak S_n\cong eSe$. Under this isomorphism $\pi\in\mathfrak S_n$ permutes
the first $n$ letters and takes $v_w\sigma$ to $v_w(\pi\sigma)$.

Construct the exact functor $F(M)=eM$ with this left $\mathfrak S_n$-action and the
induced map on Grothendieck groups of finite-dimensional modules. Prove the
idempotent correspondence. For a simple $S$-module $L$, $eL$ is zero or simple.
For a simple corner module $U$, form $N=Se\otimes_{eSe}U$. Here $eN=U$ generates
$N$ over $S$, so every proper submodule of $N$ is killed by $e$. Their sum is
the unique maximal submodule. The simple quotient is the unique simple $L$ up to
isomorphism with $eL\cong U$.

## Layer 2: Weyl modules, simple labels and decomposition numbers

Let $k$ have characteristic $p>0$ and $d\geq n$. With $V=\mathbb Z^d$, realize
the integral costandard module of shape $\lambda$ as the image of the Schur map

$$
\bigotimes_j \bigwedge^{\lambda'_j} V
   \longrightarrow \bigotimes_i \operatorname{Sym}^{\lambda_i} V .
$$

Alternate each column in top-to-bottom order and multiply in each row. Identifying
the copy of $v_a$ in row $i$ with the polynomial variable $y_{ai}$ sends a column
wedge of height $h$ to its minor in the first $h$ columns. Products of these minors
span the integral polynomial model of $\nabla(\lambda)$, with each column of height
$d$ contributing a determinant factor. Use its integral basis to identify this
image after base change to $k$.

On multilinear vectors the source is the signed column permutation module and the
target is the row tabloid module. The column wedges for a tableau $t$ map to the
polytabloid $\sum_{c\in C_t}\operatorname{sgn}(c)\{ct\}$. Its coefficient on $\{t\}$
is one since the row and column stabilizers meet trivially. Taking the multilinear
part preserves the image, giving $F(\nabla(\lambda))\cong S^\lambda$. Matrix transpose
fixes $e$ and restricts to inversion on permutation matrices, so transpose duality
induces ordinary contragredient duality on the corner. Thus $F(\Delta(\lambda))\cong S_\lambda$.

For each $p$-restricted $\nu$, the idempotent correspondence gives a unique
$L(\lambda)$ with $F(L(\lambda))\cong D_\nu$. Its inclusion in $\nabla(\lambda)$ puts
$D_\nu$ in $S^\lambda$, so $\nu\unlhd\lambda$ by the Specht constituent bound.
Conversely $D_\nu$ occurs in $S^\nu=F(\nabla(\nu))$. Applying $F$ to a composition
series of $\nabla(\nu)$ shows that $L(\lambda)$ occurs in $\nabla(\nu)$, since it
is the unique simple with that image. The highest-weight bound gives
$\lambda\unlhd\nu$, hence $\lambda=\nu$. The $D_\nu$ exhaust the corner simples,
so $F(L(\lambda))$ is zero for all other $\lambda$. By exactness, for every $\lambda$
and every restricted $\mu$ prove

$$
[\nabla(\lambda):L(\mu)]
   =[S^\lambda:D_\mu]
   =[S^{\lambda'}:D^{\mu'}].
$$

**Checks.** The multilinear part of $\bigwedge^n k^d$ is the sign line, in agreement
with $D_{(1^n)}\cong D^{(n)}\otimes\operatorname{sgn}$ in positive degree.
At $n=p$, $L(p)$ is the Frobenius twist of the natural module. Its weights are $p$
times the coordinate weights, so its multilinear space vanishes.

At $n=p=3$, $F(\nabla(2,1))$ is the sum-zero plane of the three-point permutation
module. It contains the constant line, with sign quotient. The $(-1)$-eigenlines
of $(12)$ and $(23)$ are distinct, so the extension is nonsplit. Its dual
$F(\Delta(2,1))$ has sign socle and trivial head. Thus $F(L(2,1))$ is the trivial
line $D_{(2,1)}=D^{(3)}$, and $F(L(1^3))$ is the sign line. In particular
$[\nabla(2,1):L(1^3)]=1$ and $[\nabla(1^3):L(2,1)]=0$.

## Scope and ownership

This roadmap supplies the coefficient-dual Schur algebra's action on tensor space,
the reverse commutant over fields, the multilinear Schur functor and its effect on
decomposition numbers. StratifiedAlgebras §S8.2 treats recognition of Weyl modules
as standards from projective Weyl flags and the characteristic-two basic algebra of
$S_k(2,2)$. [StratifiedAlgebras §S8.2](https://github.com/TauCetiProject/TauCetiRoadmap/blob/489f6892ac44f5e02fb66333aeb4da34fd7c6dcc/TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/README.md?plain=1#L304)

## Exact supplier contracts

### From Tau Ceti

Use `TauCeti.SchurAlgebra`, `SchurAlgebra.basis` and `SchurAlgebra.equivMatrix`
for the convolution dual, its dual monomial basis and the degree-one comparison.
[SchurAlgebra.lean](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean)

### From SchurWeyl

Layer 8 and §8.1 give the ordinary tensor comparison. Use `TauCeti.tensorPowerBasis`
and `TauCeti.permTensorActionAlgHom` for the word basis and left place action, and
`TauCeti.permTensorActionAlgHom_injective_iff` for the faithfulness threshold.
[§8.1](../RepresentationTheory/SchurWeyl/README.md#81-the-simultaneous-decomposition) · [TensorAction.Basic](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/Basic.lean) · [TensorAction.Faithful](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/Faithful.lean)

### From ReductiveGroups

§10B supplies the simple highest weights, the Weyl heads and induced socles, the
highest-weight bound on constituents and transpose duality for split $GL_d$.
§10D identifies homogeneous polynomial representations through their matrix
coefficient coalgebras and finite duals over every field.
[§10B](../ReductiveGroups/README.md#10b-induction-weyl-modules-and-simple-heads) · [§10D](../ReductiveGroups/README.md#10d-algebraic-peterweyl-and-polynomial-monoid-actions)

### From IntegralRepresentationsOfGeneralLinearGroups

§1.1 supplies the one-colour minor model, the determinant twist for full-height
columns and the Weyl module dual to the polynomial model. §1.2 gives the integral basis of products
of minors and its validity after base change.
[§1.1](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md#11-the-polynomial-model) · [§1.2](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md#12-a-basis-of-products-of-minors-over-every-ring-and-its-character)

### From SymmetricGroupBlocks

§§1.1–1.2 supply the signed column map, the Specht lattice and its transpose
duality. §§1.3–1.5 supply dominance for constituents, decomposition numbers
and the exhaustive lower labels, with $D_\lambda=\operatorname{soc}S^\lambda$
for restricted $\lambda$.
[§1.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/ab2bee90deb49039a529e0aa2d6e3e808071b350/TauCetiRoadmap/SymmetricGroupBlocks/README.md#11-integral-basis-and-coefficient-change) · [§1.5](https://github.com/TauCetiProject/TauCetiRoadmap/blob/ab2bee90deb49039a529e0aa2d6e3e808071b350/TauCetiRoadmap/SymmetricGroupBlocks/README.md#15-dual-specht-modules-and-restricted-labels)

## References

- J. A. Green, *Polynomial Representations of GLₙ*, Theorem (2.6c) for the tensor
  comparison and §6 for the idempotent functor. [§2](https://doi.org/10.1007/978-3-540-46959-9_2) · [§6](https://doi.org/10.1007/978-3-540-46959-9_6)
- D. Benson and S. Doty, *Schur–Weyl duality over finite fields*, §3, (2) and (3),
  for the coefficient-dual comparison over commutative rings and the reverse commutant
  over every field. [Article](https://arxiv.org/abs/0805.1235)
- S. Doty, *Schur–Weyl duality in positive characteristic*, Theorem 1, for the two
  commutants of the group actions over infinite fields. [Article](https://arxiv.org/abs/math/0610591)
- K. Akin, D. A. Buchsbaum and J. Weyman, *Schur functors and Schur complexes*,
  for the integral exterior-to-symmetric construction. [Article](https://doi.org/10.1016/0001-8708(82)90039-1)
- A. Kleshchev and D. Nakano, *On comparing the cohomology of general linear and
  symmetric groups*, §§1.2 and 2.1, for the images of simple, Weyl and costandard
  modules over an algebraically closed field of positive characteristic.
  [Article](https://doi.org/10.2140/pjm.2001.201.339)
