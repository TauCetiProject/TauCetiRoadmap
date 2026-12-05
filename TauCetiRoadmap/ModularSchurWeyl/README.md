# Roadmap: Schur algebras and modular Schur–Weyl duality

**Summary.** Let $R$ be a commutative ring and $d,n\geq 0$. The Schur algebra,
the dual of the degree-$n$ polynomial coordinates on $d\times d$ matrices, acts on
$T=(R^d)^{\otimes n}$. This action identifies it with the centralizer of place permutations
and commutes with arbitrary change of scalars. Conversely the place permutations span the
full commutant of the Schur algebra, over every commutative ring when $d\geq n$ and over
every field when $d<n$. In general the kernel of the place action is the ideal spanned by
the elements of Murphy's signed basis whose shape has first row longer than $d$
(Härterich's lemma). For $d\geq n$ and a field $k$, the multilinear weight space
gives an exact functor $F$ from homogeneous polynomial representations of degree $n$ to
$k\mathfrak S_n$-modules. In characteristic $p>0$ it takes the costandard module
$\nabla(\lambda)$ to the row Specht module $S^\lambda$, the Weyl module $\Delta(\lambda)$
to the dual Specht module $S_\lambda$, and the simple $L(\lambda)$ to $D_\lambda$ for
$p$-restricted $\lambda$ and to zero otherwise. The columns of the Schur decomposition
matrix at the restricted weights thus give the lower-labelled symmetric-group decomposition matrix.

ReductiveGroups supplies the polynomial category, its highest weights and its induced
modules. IntegralRepresentationsOfGeneralLinearGroups supplies the integral minor models of
the costandard modules. SymmetricGroupBlocks supplies the Specht modules and their simple
constituents. TypeAHeckeAlgebras supplies Murphy's basis of the group algebra, and
LanglandsParameterStacks the good filtrations behind the dimension count for $d<n$.

Layer 0 identifies the Schur algebra with the centralizer and proves the reverse commutant
for $d\geq n$. Layer 1 constructs the multilinear idempotent and the Schur functor. Layer 2
identifies the minor models with the induced modules and determines the images of
costandard, Weyl and simple modules. Layer 3 proves Härterich's lemma and the reverse
commutant for $d<n$.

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
- Tableaux have entries $1,\ldots,n$. The row-reading tableau $t^\lambda$ and the
  permutation $d(t)$ of a standard tableau $t$ are those of TypeAHeckeAlgebras §1.2. At
  $q=1$, transported along `groupAlgebraEquiv`, its basis element
  $T_{d(s)}^*x_\lambda T_{d(t)}$ is $x_{st}=d(s)^{-1}x_\lambda d(t)$, where $x_\lambda$ is
  the sum of the row stabilizer $\mathfrak S_\lambda$ of $t^\lambda$. Put
  $y_\lambda=\sum_{w\in\mathfrak S_\lambda}\operatorname{sgn}(w)\,w$ and
  $y_{st}=d(s)^{-1}y_\lambda d(t)$. Write $t'$ for the transpose of $t$, $a^*$ for the
  anti-involution induced by $w\mapsto w^{-1}$, and $\langle a,b\rangle$ for the
  coefficient of $1$ in $ab^*$. For standard tableaux $s,u$ with $n$ entries, $s\unlhd u$
  means that for every $j$ the shape of the entries at most $j$ of $u$ dominates that of $s$.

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

For $d\geq n$, identify $\operatorname{End}_{S_R(d,n)}(T)$ with the image of the right
place action of $R\mathfrak S_n$, over every commutative ring $R$. Put
$w=(1,\ldots,n)$. Its letters are distinct, so $(I,w)$ and $(J,w)$ have the same
letter-pair counts only when $I=J$. The dual monomial of the counts of $(J,w)$ therefore
sends $v_w$ to $v_J$, and $T=S_R(d,n)v_w$. The dual monomial of
$\prod_{a\leq n}x_{aa}$ is the projector onto the span of the words $w\circ\sigma$ with
$\sigma\in\mathfrak S_n$. An endomorphism $\varphi$ commuting with $S_R(d,n)$ commutes
with this projector, so $\varphi(v_w)=v_wa$ for some $a\in R\mathfrak S_n$. Then
$\varphi$ and the right action of $a$ commute with $S_R(d,n)$ and agree on the generator
$v_w$, hence everywhere. The words $w\circ\sigma$ are distinct, so the coordinates of
$v_wa$ at those words recover every coefficient of $a$. Thus the place action is faithful
for $d\geq n$ and $\operatorname{End}_{S_R(d,n)}(T)\cong(R\mathfrak S_n)^{\mathrm{op}}$.
For a nonzero ring $R$, faithfulness also implies $d\geq n$.
Layer 3 treats $d<n$ over fields. The two centralizer signatures use the native dual
monomial and tensor bases. [Suggested.lean](Suggested.lean)

**Checks.** For $n=0$ the empty word and the monomial $1$ identify $\Phi_R$ with
scalar multiplication on $R$. For $d=2,n=1$ the functional dual to $x_{12}$ sends
$v_2$ to $v_1$ and kills $v_1$, as in the degree-one matrix algebra comparison. The
transposed index order $f(x_{J,I})$ would send $v_1$ to $v_2$, and gives only an
anti-isomorphism. For $k=\mathbb F_2$ and $d=n=2$ there are ten degree-two monomials in
four matrix entries, so the centralizer of the place permutations has dimension ten.
The six elements of $GL_2(\mathbb F_2)$ span a space of dimension exactly six on $T$,
and their commutant has dimension three. The reverse commutant of the Schur algebra has
basis the identity and the switch of the two tensor factors. Thus over a finite field
the span of the rational-point action can be a proper subalgebra of the Schur algebra.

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

Transport the corner functor $F(M)=eM$ along this isomorphism. Prove that $F$ is exact
and induces a map on Grothendieck groups of finite-dimensional modules. Establish the
idempotent correspondence. For a simple $S$-module $L$, $eL$ is zero or simple.
For a simple corner module $U$, form $N=Se\otimes_{eSe}U$. Here $eN=U$ generates
$N$ over $S$, so every proper submodule of $N$ is killed by $e$. Their sum is
the unique maximal submodule. The simple quotient is the unique simple $L$ up to
isomorphism with $eL\cong U$.

**Check.** At $n=3$ the corner element of $\pi=(12)$ permutes letters. It sends
$v_{132}=v_w(23)$ to $v_w((12)(23))=v_{231}$, whereas the right place action of $(12)$
sends $v_{132}$ to $v_{312}$. The place action of $(12)$ does not commute with that of
$(23)$, so it is not in the corner.

## Layer 2: Weyl modules, simple labels and decomposition numbers

Let $k$ be a field and $\lambda$ a partition of $n$ with at most $d$ parts. With
$V=\mathbb Z^d$, realize the integral costandard module of shape $\lambda$ as the image of
the Schur map

$$
\bigotimes_j \bigwedge^{\lambda'_j} V
   \longrightarrow \bigotimes_i \operatorname{Sym}^{\lambda_i} V .
$$

Alternate each column in top-to-bottom order and multiply in each row. Identify the
copy of $v_a$ in row $i$ with the entry $y_{ai}$ of a generic $d\times d$ matrix $y$.
Then a column wedge of height $h$ maps to its minor in the first $h$ columns. For
$A=\mathbb Z$ or $k$, write $P_A(\lambda)$ for the $A$-span of the products with one
such minor for each column of $\lambda$. Each column of height $d$ contributes a
determinant factor. The basis of products in IntegralRepresentations §1.2 identifies
$P_{\mathbb Z}(\lambda)\otimes k$ with $P_k(\lambda)$, the image of the Schur map over $k$.

Identify $P_A(\lambda)$ with the induced module from the lower Borel $B^-$.
For $d=0$ the empty partition gives the trivial line on both sides. For $d>0$,
each $p\in P_A(\lambda)$ satisfies $p(yb)=\lambda(b)p(y)$ for upper triangular $b$,
where $\lambda(b)=\prod_i b_{ii}^{\lambda_i}$. The left action is
$(a\cdot p)(y)=p(a^{\mathsf T}y)$. Send $p$ to the regular function
$F_p(g)=p(g^{-\mathsf T})$ on $GL_d$. The coordinate-ring identities
$F_p(gb^-)=\lambda(b^-)^{-1}F_p(g)$ for $b^-\in B^-$ and
$F_{a\cdot p}(g)=F_p(a^{-1}g)$ give the equivariance and left translation of
ReductiveGroups §§1.1 and 10B.

Conversely, for an induced function $F$, write $F(y^{-\mathsf T})=Q(y)/\det(y)^r$
with $Q$ polynomial and $r\geq0$. Then $Q(yb)=\lambda(b)\det(b)^r Q(y)$ for upper
triangular $b$. This is a polynomial identity since localization at $\det(y)$ and the
diagonal entries of the generic $b$ is injective. The weight $\lambda+r(1,\ldots,1)$
adds $r$ full-height columns, so §1.2(d) of IntegralRepresentations gives
$Q=\det(y)^r p$ for a unique $p\in P_A(\lambda)$. Thus $F=F_p$. This identification
commutes with $\mathbb Z\to k$ on each basis polynomial, giving
$P_{\mathbb Z}(\lambda)\otimes k\cong\nabla(\lambda)$ over every field. Its formal
character is the Schur polynomial of $\lambda$ in $d$ variables by §1.2(c).

For the rest of this layer, $k$ has characteristic $p>0$ and $d\geq n$.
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

Composition multiplicities are Tau Ceti's `TauCeti.jordanHolderMultiplicity`.

**Checks.** For $d=1$ and $\lambda=(1)$, the minor $y$ maps to $F(g)=g^{-1}$.
Left translation by $a$ sends $F$ to $aF$, giving the natural weight $1$.

The multilinear part of $\bigwedge^n k^d$ is the sign line, in agreement
with $D_{(1^n)}\cong D^{(n)}\otimes\operatorname{sgn}$ in positive degree.
At $n=p$, $L(p)$ is the Frobenius twist of the natural module. Its weights are $p$
times the coordinate weights, so its multilinear space vanishes.

At $n=p=3$, $F(\nabla(2,1))$ is the sum-zero plane of the three-point permutation
module. It contains the constant line, with sign quotient. The $(-1)$-eigenlines
of $(12)$ and $(23)$ are distinct, so the extension is nonsplit. Its dual
$F(\Delta(2,1))$ has sign socle and trivial head. Thus $F(L(2,1))$ is the trivial
line $D_{(2,1)}=D^{(3)}$, and $F(L(1^3))$ is the sign line. In particular
$[\nabla(2,1):L(1^3)]=1$ and $[\nabla(1^3):L(2,1)]=0$.

At $p=3$ and $n=5$, with neither label self-transpose,
$[\nabla(4,1):L(3,2)]=[S^{(4,1)}:D_{(3,2)}]=[S^{(2,1,1,1)}:D^{(2,2,1)}]=1$. The mixed
forms $[S^{(4,1)}:D^{(3,2)}]$, $[S^{(4,1)}:D^{(2,2,1)}]$, $[S^{(2,1,1,1)}:D_{(3,2)}]$ and
$[S^{(2,1,1,1)}:D_{(2,2,1)}]$ are all zero.

## Layer 3: Härterich's lemma and the reverse commutant for $d<n$

Let $R$ be a commutative ring. The sign automorphism $w\mapsto\operatorname{sgn}(w)\,w$
of $R\mathfrak S_n$ commutes with $*$ and sends $x_{st}$ to
$\operatorname{sgn}(d(s))\operatorname{sgn}(d(t))\,y_{st}$. So the $y_{st}$, over pairs
of standard tableaux of a common shape, form a cellular basis with the cell order of
TypeAHeckeAlgebras §1.2. For every set of partitions closed under passing to dominating
partitions, the span of the $y_{st}$ with shape in that set is a two-sided ideal.
Explicitly, $x_{st}$ is the sum of the permutations carrying each row of $t$ onto the
same row of $s$, and $y_{st}$ is $\operatorname{sgn}(d(s))\operatorname{sgn}(d(t))$ times
the signed sum over the same permutations.

Prove Murphy's pairing lemma. Let $s,t$ be standard of shape $\lambda$ and $u,v$
standard of shape $\mu$. If $\langle x_{st},y_{u'v'}\rangle\neq0$ then $s\unlhd u$ and
$t\unlhd v$, and $\langle x_{st},y_{s't'}\rangle=\pm1$. By the row description,
$\langle x_{st},y_{u'v'}\rangle$ is, up to sign, the signed count of the permutations
carrying each row of $t$ onto the same row of $s$ and each column of $v$ onto the same
column of $u$. For $(u,v)=(s,t)$ such a permutation sends the entry in each box of $t$
to the entry in the same box of $s$, so there is exactly one. Murphy's Lemma 4.16
gives the dominance condition over $\mathbb Z$. The pairings over $R$ are the images
of these integer coefficients. Transposition of standard tableaux reverses $\unlhd$.

Prove Härterich's lemma over every commutative ring. Let $P$ be the set of partitions
$\lambda$ of $n$ with $\lambda_1>d$, which is closed under passing to dominating
partitions. The kernel of the place action $R\mathfrak S_n\to\operatorname{End}_R(T)$ is
the two-sided ideal $A[P]$ spanned by the $y_{st}$ with shape in $P$. For the inclusion
of $A[P]$, $y_\lambda$ is a multiple of the alternating sum over the first row of
$t^\lambda$. That sum kills every basis tensor: the $\lambda_1>d$ letters in those places
cannot all differ, and the transposition of two equal ones pairs off the terms with
opposite signs. Hence every $y_{st}=d(s)^{-1}y_\lambda d(t)$ with shape in $P$ kills $T$.
For the converse it suffices to show that no nonzero $b=\sum b_{st}y_{st}$ with
$b_{st}=0$ for all shapes in $P$ lies in the kernel. Suppose one does, and choose $(s_0,t_0)$ with
$b_{s_0t_0}\neq0$ such that no other pair $(s,t)$ with $b_{st}\neq0$ has $s\unlhd s_0$
and $t\unlhd t_0$. The shape $\lambda_0$ of $s_0'$ has at most $d$ parts. The
coefficient of $1$ in $x_{\lambda_0}d(s_0')\,b\,d(t_0')^{-1}$ is
$\langle x_{t_0's_0'},b^*\rangle=\sum b_{st}\langle x_{t_0's_0'},y_{ts}\rangle$. By the
pairing lemma only $(s_0,t_0)$ contributes, with $\pm b_{s_0t_0}\neq0$. Hence $b$ does
not annihilate the right ideal $x_{\lambda_0}R\mathfrak S_n$. That ideal is isomorphic to
the weight space of $T$ of content $\lambda_0$, a contradiction. The images of the
$y_{st}$ of shapes with $\lambda_1\leq d$ form an $R$-basis of the place image.
For $R\ne0$ its rank is
$\sum_{\lambda_1\leq d}(f^\lambda)^2=\sum_{\ell(\lambda)\leq d}(f^\lambda)^2$, where
$f^\lambda$ is the number of standard tableaux of shape $\lambda$.

Let $k$ be a field and $d<n$. Identify $\operatorname{End}_{S_k(d,n)}(T)$ with the image
of the right place action. If $d=0$, then $n>0$ and $T=0$, so both sides are zero.
Assume $0<d<n$. The place image lies in the commutant and has the dimension above,
independent of $k$. Show that $\dim_k\operatorname{End}_{S_k(d,n)}(T)$ is independent
of $k$ as well. Through ReductiveGroups §10D, $T$ is the polynomial $GL_d$-module
$V^{\otimes n}$ with $V=\nabla(1)$ by Layer 2, and its $S_k(d,n)$-endomorphisms are
its endomorphisms as a rational $GL_d$-module. By tensor stability of good filtrations
in LanglandsParameterStacks §4.1, $T$ has a good filtration. The bilinear form $\beta$
with orthonormal basis $v_I$ satisfies $\beta(gv,v')=\beta(v,g^{\mathsf T}v')$, so
$T$ is isomorphic to its transpose dual. Dualizing its good filtration by
ReductiveGroups §10B gives a Weyl filtration with the same multiplicities.
LanglandsParameterStacks §4.1 computes
$H^i(GL_d,\nabla(\lambda)\otimes\nabla(\mu))$, and through
$\Delta(\lambda)^*\cong\nabla(-w_0\lambda)$ this gives
$\operatorname{Hom}(\Delta(\lambda),\nabla(\mu))=\delta_{\lambda\mu}k$ and
$\operatorname{Ext}^1(\Delta(\lambda),\nabla(\mu))=0$. Induction along the two
filtrations gives $\dim_k\operatorname{End}_{GL_d}(T)=\sum_\lambda(T:\nabla(\lambda))^2$.
By Layer 2 the formal characters of the $\nabla(\lambda)$ are the Schur polynomials.
Their expansions in the monomial symmetric functions are unitriangular for dominance
over $\mathbb Z$. Thus $\operatorname{ch}T=(x_1+\cdots+x_d)^n$ determines the
multiplicities independently of $k$.

Over $\mathbb Q$ the two dimensions agree. A polynomial vanishing on all rational
matrices is zero, so $\Phi_{\mathbb Q}(S_{\mathbb Q}(d,n))$ is spanned by the operators
$f^{\otimes n}$ with $f$ a rational $d\times d$ matrix. Tau Ceti's
`TauCeti.toSubmodule_range_tensorPowerRep_asAlgebraHom_eq_span_range_map_const` replaces
them by the $g^{\otimes n}$ with $g\in GL_d(\mathbb Q)$, and
`TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom` identifies
their commutant with the image of the place action. Over every field both dimensions
therefore equal their common value over $\mathbb Q$, and the image of the place action
is the whole commutant. [Suggested.lean](Suggested.lean)

**Checks.** Over $\mathbb Z$ at $d=1$ and $n=2$ the kernel of the place action is spanned by
$y_{(2)}=1-(12)$. The unsigned $x_{(2)}=1+(12)$ acts by $2$, and the condition
$\ell(\lambda)>d$ in place of $\lambda_1>d$ would select $y_{(1,1)}=1$.

For $\lambda=(3,1)$ and $t=t^\lambda=123/4$, the transpose $t'=14/2/3$ has
$d(t')=(234)$, so $y_{t't'}=1-(14)$ and $\langle x_\lambda,y_{t't'}\rangle=1$. With
$d(t')$ replaced by its inverse the element would be $1-(13)$, whose pairing with
$x_\lambda$ is $0$.

At shape $(3,2)$, $u=123/45$ strictly dominates $s=135/24$. Each row of $s$ meets
each column of $u$ at most once, so only the identity contributes to
$\langle x_{ss},y_{u'u'}\rangle=1$. In the reverse pairing the transposition $(12)$
preserves the rows of $u$ and the columns of $s$, giving $\langle x_{uu},y_{s's'}\rangle=0$.

For $d=2$ the place image and the commutant both have dimension $5$ at $n=3$ and $14$
at $n=4$, over every field. Over $\mathbb F_2$ with $d=2$ and $n=3$, the commutant of
$GL_2(\mathbb F_2)$ on $T$ has dimension $11$.

## Scope and ownership

This roadmap supplies the coefficient-dual Schur algebra's action on tensor space and
its identification with the centralizer of place permutations over every commutative
ring, the reverse commutant, Härterich's lemma with Murphy's pairing lemma at $q=1$, the
identification of the integral minor models with the induced modules of $GL_d$ over
every field, the multilinear Schur functor and its effect on decomposition numbers.
StratifiedAlgebras §S8.2 takes the identification of Layer 0 for its characteristic-two
Schur algebra example. It treats the recognition of Weyl modules as standards from
projective Weyl flags and the basic algebra of $S_k(2,2)$. Young modules, tilting
modules, the right adjoint of the Schur functor and its derived functors are not part
of this roadmap. [StratifiedAlgebras §S8.2](https://github.com/TauCetiProject/TauCetiRoadmap/blob/489f6892ac44f5e02fb66333aeb4da34fd7c6dcc/TauCetiRoadmap/RepresentationTheory/StratifiedAlgebras/README.md?plain=1#L304) · [Scope agreement](https://github.com/TauCetiProject/TauCetiRoadmap/pull/3393#issuecomment-7392894901)

## Exact supplier contracts

### From Tau Ceti

Use `TauCeti.SchurAlgebra`, `SchurAlgebra.basis` and `SchurAlgebra.equivMatrix`
for the convolution dual, its dual monomial basis and the degree-one comparison.
`TauCeti.Comodule.convolutionAction` gives the dual algebra action on a right comodule.
Use `TauCeti.tensorPowerBasis` and `TauCeti.permTensorActionAlgHom` for the word basis
and left place action. `TauCeti.permTensorActionAlgHom_injective_of_le` gives
faithfulness for $n\le d$ over every commutative ring. The converse in
`TauCeti.permTensorActionAlgHom_injective_iff` assumes `[Nontrivial R]`.
[SchurAlgebra.lean](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Algebra/AlgebraicGroup/MatrixMonoid/SchurAlgebra.lean) · [Comodule.Convolution](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Algebra/Coalgebra/Comodule/Convolution.lean) · [TensorAction.Basic](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/Basic.lean) · [TensorAction.Faithful](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/Faithful.lean)

Layer 1 specializes `IsIdempotentElem.cornerFunctor` to the multilinear idempotent.
Composition multiplicities in Layer 2 are `TauCeti.jordanHolderMultiplicity`.
[Morita.Corner](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/Morita/Corner.lean) · [CompositionSeries.Multiplicity](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/CompositionSeries/Multiplicity.lean)

For the integral character calculation use `TauCeti.schurPolyBasis`. For the comparison
over $\mathbb Q$, apply `TauCeti.toSubmodule_range_tensorPowerRep_asAlgebraHom_eq_span_range_map_const`
with arguments `ℚ d n` and `TauCeti.centralizer_range_tensorPowerRep_eq_range_permTensorActionAlgHom`
with `(k := ℚ) (n := d) (d := n)`. Both use infinitude of $\mathbb Q$, and the latter also
uses `NeZero (n.factorial : ℚ)`.
[Schur.Basis](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RingTheory/MvPolynomial/Symmetric/Schur/Basis.lean) · [ClassicalGroups.TensorPower](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/ClassicalGroups/TensorPower.lean) · [TensorAction.GeneralLinear](https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/RepresentationTheory/Symmetric/TensorAction/GeneralLinear.lean)

### From ReductiveGroups

§1.1 supplies cotensor induction and its description by equivariant functions over
the base ring. §10B fixes the lower Borel and left translation for induced modules,
and supplies the simple highest weights, Weyl heads, induced socles, highest-weight
bound on constituents and transpose duality for split $GL_d$. §10D identifies
homogeneous polynomial representations through their matrix coefficient coalgebras
and finite duals over every field.
[§1.1](../ReductiveGroups/README.md#11-rational-cohomology-and-algebraic-induction) · [§10B](../ReductiveGroups/README.md#10b-induction-weyl-modules-and-simple-heads) · [§10D](../ReductiveGroups/README.md#10d-algebraic-peterweyl-and-polynomial-monoid-actions)

### From IntegralRepresentationsOfGeneralLinearGroups

§1.1 supplies the one-colour minor model, its right upper-triangular weight and the
Weyl module dual to the polynomial model. §1.2 gives the basis of products of minors
over every commutative ring and its Schur character. In §1.2(d), adding $r$ full-height
columns multiplies each basis polynomial by $\det^r$.
[§1.1](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md#11-the-polynomial-model) · [§1.2](../ShortGRH/IntegralRepresentationsOfGeneralLinearGroups/README.md#12-a-basis-of-products-of-minors-over-every-ring-and-its-character)

### From SymmetricGroupBlocks

§§1.1–1.2 supply the signed column map, the Specht lattice and its transpose
duality. §§1.3–1.5 supply dominance for constituents, decomposition numbers
and the exhaustive lower labels, with $D_\lambda=\operatorname{soc}S^\lambda$
for restricted $\lambda$.
[§1.1](https://github.com/TauCetiProject/TauCetiRoadmap/blob/7abd9354918ba5ec8dd10376a2caf1a034b8451c/TauCetiRoadmap/SymmetricGroupBlocks/README.md#11-integral-basis-and-coefficient-change) · [§1.5](https://github.com/TauCetiProject/TauCetiRoadmap/blob/7abd9354918ba5ec8dd10376a2caf1a034b8451c/TauCetiRoadmap/SymmetricGroupBlocks/README.md#15-dual-specht-modules-and-restricted-labels)

### From TypeAHeckeAlgebras

§1.1 supplies `TauCeti.TypeAHeckeAlgebra.groupAlgebraEquiv`, used at $q=1$. §1.2
supplies Murphy's cellular basis over every commutative ring, its cell order and the
permutations $d(t)$.
[§1.1](../TypeAHeckeAlgebras/README.md#11-the-finite-and-infinite-hecke-algebras) · [§1.2](../TypeAHeckeAlgebras/README.md#12-split-semisimplicity-and-the-specht-modules)

### From LanglandsParameterStacks

§4.1 supplies, for split reductive groups over a field, the cohomology of
$\nabla(\lambda)\otimes\nabla(\mu)$ and tensor stability of good filtrations. Its
induced and Weyl modules are those of ReductiveGroups §10B.
[§4.1](../LanglandsParameterStacks/README.md#41-highest-weight-modules-and-good-filtrations)

### From GrothendieckEulerForms

§2.2 supplies the map induced by an exact functor (`TauCeti.ExactK0.map`). §4.1
supplies the Grothendieck group of finite-dimensional modules over a finite-dimensional
algebra and its basis of simple classes.
[§2.2](../GrothendieckEulerForms/README.md#22-exact-k) · [§4.1](../GrothendieckEulerForms/README.md#41-the-two-groups)

## References

- J. A. Green, *Polynomial Representations of GLₙ*, Theorem (2.6c) for the tensor
  comparison and §6 for the idempotent functor. [§2](https://doi.org/10.1007/978-3-540-46959-9_2) · [§6](https://doi.org/10.1007/978-3-540-46959-9_6)
- D. Benson and S. Doty, *Schur–Weyl duality over finite fields*, §3, (2) and (3),
  for the coefficient-dual comparison over commutative rings and the reverse commutant
  over every field. [Article](https://arxiv.org/abs/0805.1235)
- S. Doty, *Schur–Weyl duality in positive characteristic*, Lemmas 9–10, Proposition 11
  and Corollary 12 for Murphy's pairing and Härterich's lemma at $q=1$ over integral
  domains, and Propositions 14–15 for the dimension count over infinite fields.
  [Article](https://arxiv.org/abs/math/0610591)
- G. E. Murphy, *The representations of Hecke algebras of type Aₙ*, J. Algebra 173
  (1995), 97–121, Lemma 4.16, for the pairing of the two Murphy bases.
  [Article](https://doi.org/10.1006/jabr.1995.1079)
- M. Härterich, *Murphy bases of generalized Temperley–Lieb algebras*, Arch. Math. 72
  (1999), 337–345, Lemma 3, for the kernel of the place action.
  [Article](https://doi.org/10.1007/s000130050341)
- K. Akin, D. A. Buchsbaum and J. Weyman, *Schur functors and Schur complexes*,
  for the integral exterior-to-symmetric construction. [Article](https://doi.org/10.1016/0001-8708(82)90039-1)
- A. Kleshchev and D. Nakano, *On comparing the cohomology of general linear and
  symmetric groups*, §§1.2 and 2.1, for the images of simple, Weyl and costandard
  modules over an algebraically closed field of positive characteristic.
  [Article](https://doi.org/10.2140/pjm.2001.201.339)
