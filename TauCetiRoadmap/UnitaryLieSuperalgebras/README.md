# Roadmap: unitary representations of Lie superalgebras

**Summary.** A finite-dimensional representation of a complex Lie superalgebra is unitary if it has a
positive definite Hermitian form for which the adjoint of each operator is prescribed by a
conjugate-linear operation $X\mapsto X^{\ast}$ on the algebra. Unitary modules are direct sums of
simple ones, and tensor products of unitary modules are unitary. For Lie superalgebras this property
is restrictive. For an odd element $X$ the operator $[X,X^{\ast}]=XX^{\ast}+X^{\ast}X$ is positive
semidefinite, so the weights of a unitary module satisfy inequalities.

The roadmap determines all finite-dimensional simple unitary modules of $\mathfrak{gl}(m|n)$ and of
$\mathfrak{osp}(2|2n)$, for $m,n\ge1$ and for two adjoint operations on each of these algebras. For
$\mathfrak{gl}(m|n)$ with the ordinary Hermitian adjoint of matrices, the simple module with real
dominant highest weight $(\lambda_1,\dots,\lambda_m\mid\omega_1,\dots,\omega_n)$ is unitary exactly
when

$$
\lambda_m+\omega_n\gt n-1
\qquad\text{or}\qquad
\lambda_m+\omega_n=\mu-1\ \text{ and }\ \omega_\mu=\omega_{\mu+1}=\dots=\omega_n
\ \text{ for some }\mu\in\lbrace1,\dots,n\rbrace.
$$

So for equal $\omega_\mu$ the number $\lambda_m+\omega_n$ takes the values $0,1,\dots,n-2$ and all
real values from $n-1$ on. The second natural adjoint operation differs from the first by a sign on
odd elements, and there are analogous theorems for it and for $\mathfrak{osp}(2|2n)$. For
$\mathfrak{osp}(M|2n)$ with $M\ne2$ and for $\mathfrak{psl}(n|n)$ with $n\ge2$ the only simple
unitary modules are trivial, whatever adjoint operation is chosen.

The simple modules, their highest weights and the simplicity criterion for induced modules come from
LieSuperalgebras. Compact real forms of ordinary semisimple Lie algebras enter through one
conjugacy theorem, which Layer 0 derives from results that the library already contains.

Layer 0 studies adjoint operations on Lie superalgebras and shows that each of the two families has
exactly two compact ones, up to automorphisms that preserve the two halves of the odd part and the
invariant form. Layer 1
develops unitary modules and proves the theorems on
trivial modules. Layer 2 constructs the invariant Hermitian form on every simple module with real
highest weight and gives a criterion for its positivity. Layer 3 proves the classification for
$\mathfrak{gl}(m|n)$ and describes the simple constituents of tensor powers of the natural module.
Layer 4 treats $\mathfrak{osp}(2|2n)$, and Layer 5 the special linear Lie superalgebras.

## Conventions

All Lie superalgebras are complex and finite-dimensional, and the results of LieSuperalgebras are
used for $K=\mathbb C$. Notation for the families, their weights, the sets $D_+$ and $\Phi_1^+$, the
odd simple root $\alpha_s$, the root vectors $x_{\pm\beta}$, the forms $(\ ,\ )$, the vector $\rho$,
Kac modules $\bar V(\Lambda)$ and simple modules $V(\Lambda)$ is that of LieSuperalgebras.
The words semisimple and reductive have the meaning fixed there.

A Hermitian form $\langle\ ,\ \rangle$ is conjugate-linear in the first argument and linear in the
second. Hermitian forms on graded spaces are even, which means $\langle V_0,V_1\rangle=0$.

The adjoint $X^{\ast}$ carries no sign from the grading. For operators this is the usual adjoint,
$(XY)^{\ast}=Y^{\ast}X^{\ast}$, also if $X$ and $Y$ are odd.

*Sources.* A paragraph in parentheses before a *Needs:* line gives the place of the results in the
works under References, by author and year. Gould–Zhang (1990a), (1990b) and (1990c) are the papers on
$gl(m|n)$, on $gl(n|1)$ and on basic classical Lie superalgebras. Derived here means that the statement is not
quoted from one of these works. The types (1) and (2) are numbered as in the papers of Gould and Zhang.

A weight is real if all its coordinates are real. A simple module and the same module with opposite
parity are unitary at the same time, so parity is not mentioned in the classification.

## Layer 0: star operations

### 0.1 Star operations, duals and real forms

A star operation on $L$ is a conjugate-linear map $X\mapsto X^{\ast}$ with $L_p^{\ast}=L_p$,
$(X^{\ast})^{\ast}=X$ and $[X,Y]^{\ast}=[Y^{\ast},X^{\ast}]$. Prove that it extends uniquely to a
conjugate-linear involution of $U(L)$ with $(uv)^{\ast}=v^{\ast}u^{\ast}$.

Prove that $X^{\diamond}=(-1)^{[X]}X^{\ast}$ is again a star operation, called the dual one. Put
$\mathfrak u_0=\lbrace X\in L_0:X^{\ast}=-X\rbrace$ and
$\mathfrak u_1=\lbrace X\in L_1:X^{\ast}=\mathrm iX\rbrace$. Prove that $\mathfrak u_0\oplus\mathfrak u_1$
is a real Lie superalgebra and that $L$ is its complexification. The dual operation has the same
$\mathfrak u_0$, and $\mathrm i\mathfrak u_1$ in place of $\mathfrak u_1$.

(Scheunert–Nahm–Rittenberg 1977, Definition 1, p. 147, where a star operation is called an adjoint
operation. The dual operation and the real form are derived here.)

*Needs:* LieSuperalgebras §§1.1–1.2, LieSuperalgebras §2.1, LieSuperalgebras §3.1; Mathlib conjugate-linear maps, real structures on complex vector spaces.

**Check.** On $\mathfrak{gl}(m|n)$ the conjugate transpose satisfies the axioms. The map
$X\mapsto-\overline X$ satisfies the bracket rule for two even elements but not for two odd ones.

### 0.2 The star operations of the two families

On $\mathfrak{gl}(m|n)$ define the star operation of type (1) by $E_{ab}^{\ast}=E_{ba}$, and on
$\mathfrak{osp}(2|2n)$ by $a_{ij}^{\ast}=a_{ji}$, $\Omega^{\ast}=\Omega$, $\psi_i^{\ast}=\phi_i$ and
$\phi_i^{\ast}=\psi_i$. Prove the axioms on generators. In the matrix model of $\mathfrak{osp}(2|2n)$
prove $X^{\ast}=gX^{\dagger}g^{-1}$, where $g$ is $-1$ on $e_+$ and $1$ on the other basis vectors.
The operation of type (2) is the dual of the one of type (1).

Prove in both families $E^{\ast}=E$, $h^{\ast}=h$ for the basis elements $E_{aa}$, or $a_{ii}$ and
$\Omega$, of $H$, and $x_\beta^{\ast}=\sigma x_{-\beta}$ for $\beta\in\Phi_1^+$, with
$\sigma=1$ for type (1) and $\sigma=-1$ for type (2).

Prove that the isomorphism $\theta:\mathfrak{gl}(m|n)\to\mathfrak{gl}(n|m)$ of LieSuperalgebras §3.1
satisfies $\theta(X^{\diamond})=\theta(X)^{\ast}$, where both stars are of type (1).

(Gould–Zhang 1990c, (2), pp. 222–223, for $\mathfrak{gl}(m|n)$, and Zhang–Gould 1990, (5)–(7),
p. 1891, for $\mathfrak{osp}(2|2n)$, both as conditions on the form of a module. The matrix formula
and the statement on $\theta$ are derived here.)

*Needs:* §0.1; LieSuperalgebras §3.1, LieSuperalgebras §§3.5–3.6; Mathlib conjugate transpose.

**Check.** For $E_{i\mu}$ both sides of the last equation are $-E_{\tilde\imath\tilde\mu}$.

### 0.3 Star operations and invariant forms

Let $(\ ,\ )$ be a nondegenerate even invariant supersymmetric form on $L$ with

$$
(X^{\ast},Y^{\ast})=(-1)^{[X]}\overline{(X,Y)}.
$$

Prove this identity for the forms of LieSuperalgebras §3.6 with the star operations of type (1) and (2).
For simple $L$ and an arbitrary star operation prove that a multiple of the form by a number of modulus one
satisfies it: the form $(-1)^{[X]}\overline{(X^{\ast},Y^{\ast})}$ is invariant and hence
proportional to $(X,Y)$.

Assume the identity. Prove that $H(X,Y)=(X^{\ast},Y)$ is a nondegenerate Hermitian form on $L$ with
$H([Z,X],Y)=H(X,[Z^{\ast},Y])$, and that $H(X^{\ast},Y^{\ast})=-H(Y,X)$ for odd $X,Y$. Prove that the
Casimir element satisfies $C^{\ast}=C$.

(Derived here.)

*Needs:* §§0.1–0.2; LieSuperalgebras §0.4, LieSuperalgebras §1.5, LieSuperalgebras §2.4, LieSuperalgebras §3.6; Mathlib sesquilinear forms.

**Check.** For $\mathfrak{gl}(1|1)$ and type (1), $H$ is $1$ on $E_{\bar11}$ and $-1$ on $E_{1\bar1}$.

### 0.4 Star operations with the same even part

Let $\ast$ and $\sharp$ be star operations on $L$ that agree on $L_0$. Then
$\varphi(X)=(X^{\sharp})^{\ast}$ is an automorphism of $L$ that is the identity on $L_0$. Prove the
following statements.

- Let $L_1$ be a simple $L_0$-module with $[L_1,L_1]\ne0$. Then $\varphi=\pm1$ on $L_1$, and
  $\sharp$ is $\ast$ or its dual.
- Let $L_1=L_+\oplus L_-$ with nonisomorphic simple $L_0$-modules $L_\pm$, $[L_+,L_-]\ne0$ and
  $[L_+,L_+]=[L_-,L_-]=0$. For $a\in\mathbb C^{\times}$ let $\theta_a$ be the automorphism that is $1$
  on $L_0$, $a$ on $L_+$ and $a^{-1}$ on $L_-$. Then for some $a$ the star operation
  $X\mapsto\theta_a((\theta_a^{-1}X)^{\ast})$ is $\sharp$ or its dual.

In the second case Schur's lemma gives $\varphi=c$ on $L_+$ and $\varphi=c^{-1}$ on $L_-$. If $\ast$
exchanges $L_+$ and $L_-$, then $c$ is real, and $a=|c|^{-1/2}$ works, with the dual occurring for
$c\lt0$. If $\ast$ preserves them, then $|c|=1$, and $a$ with $a^2=\bar c$ gives $\sharp$.

(Scheunert–Nahm–Rittenberg 1977, §3, pp. 149–151, for the classical simple Lie superalgebras, with
the one-parameter families in (3.31)–(3.34). The statement under the hypotheses above is derived
here.)

*Needs:* §0.1; LieSuperalgebras §§1.1–1.3; Mathlib Schur's lemma, complex square roots.

### 0.5 Compact star operations

Let $L$ be $\mathfrak{gl}(m|n)$, or $\mathfrak{sl}(m|n)$ with $m\ne n$, for $m,n\ge1$, or
$\mathfrak{osp}(2|2n)$. Call a star operation compact if $X\mapsto-X^{\ast}$ is a compact conjugation
of the semisimple Lie algebra $[L_0,L_0]$ and $h^{\ast}=h$ for all $h$ in the centre of $L_0$ that have
real eigenvalues in the natural module. The star operations of type (1) and (2) are compact, also after
restriction to $\mathfrak{sl}(m|n)$.

Prove that two compact conjugations $\tau,\tau'$ of a semisimple complex Lie algebra are related by
an automorphism $\exp(\mathrm{ad}\thinspace X)$. After such an automorphism they commute. On the
$-1$ eigenspace of $\tau\tau'$ one has $\tau'=-\tau$, so positivity of both Hermitian Killing forms
makes it zero.

Prove that every compact star operation on $L$ is carried to the one of type (1) or to the one of type
(2) by an automorphism of $L$ that preserves $L_+$, $L_-$ and the form $(\ ,\ )$. Since
$\exp(\mathrm{ad}\thinspace X)$ with $X\in L_0$ acts on $L$, one can assume that the operation
agrees with that of type (1) on $L_0$, and then §0.4 applies. Prove that $(x,x^{\ast})$ is positive
for all nonzero $x\in L_+$ in the first case and negative in the second, so that only one of the two
cases occurs. Prove that the two types are exchanged by an automorphism that exchanges $L_+$ and
$L_-$: for the linear families $X\mapsto-X^{T}$, and for $\mathfrak{osp}(2|2n)$

$$
a_{ij}\mapsto a_{ij},\qquad\Omega\mapsto-\Omega,\qquad
\psi_i\mapsto\eta_i\phi_{\bar\imath},\qquad\phi_i\mapsto-\eta_i\psi_{\bar\imath}.
$$

(Scheunert–Nahm–Rittenberg 1977, §4, pp. 151–153, and §6, pp. 153–154, for the two classes of star
operations with a compact even part. The definition of compact used here, which includes the
condition on the centre, and the uniqueness up to automorphisms that preserve $L_\pm$ and the form
are derived here. For the conjugacy of compact conjugations see also Knapp, *Lie Groups Beyond an
Introduction*, Chapter VI, §2.)

*Needs:* §§0.2–0.4; LieSuperalgebras §3.1, LieSuperalgebras §3.3, LieSuperalgebras §§3.5–3.6; Mathlib exponentials of nilpotent and bounded endomorphisms; Tau Ceti compact conjugations.

**Check.** For $m=n$ the isomorphism $\theta$ of §0.2 is an automorphism of $\mathfrak{gl}(n|n)$
that preserves $L_+$ and exchanges the two types. It changes the sign of the supertrace form. The
operation $X\mapsto gX^{\dagger}g^{-1}$ on $\mathfrak{gl}(2|1)$ with $g=\mathrm{diag}(1,-1,1)$ is a
star operation that is not compact.

## Layer 1: unitary modules

### 1.1 Contravariant forms

Let $\ast$ be a star operation on $L$. A Hermitian form on an $L$-module $V$ is contravariant if
$\langle Xv,w\rangle=\langle v,X^{\ast}w\rangle$ for all $X\in L$ and $v,w\in V$, and $V$ is unitary
if it has a positive definite contravariant form. The dimension of $V$ is arbitrary in this
definition. Prove the following statements.

- Submodules and quotients of finite-dimensional unitary modules are unitary, the orthogonal complement
  of a submodule is a submodule, and finite-dimensional unitary modules are direct sums of simple ones.
- On a finite-dimensional simple module two nondegenerate contravariant forms differ by a nonzero real
  factor, which is positive if both forms are positive definite.
- Let $V$ be unitary. For odd $X$, $\langle v,[X,X^{\ast}]v\rangle$ is the sum of the squared norms
  of $Xv$ and $X^{\ast}v$. So $[X,X^{\ast}]$ is positive semidefinite, and it kills $v$ iff $X$ and
  $X^{\ast}$ do.
- If $V$ is unitary and $h^{\ast}=h$, then the eigenvalues of $h$ on $V$ are real. In particular the
  weights of a unitary module for the star operations of §0.2 are real.
- If $V$ is unitary for a star operation $\ast$ of $L'$ and $\kappa:L\to L'$ is an isomorphism, then the
  pullback of $V$ is unitary for the star operation $X\mapsto\kappa^{-1}(\kappa(X)^{\ast})$ of $L$.

(Scheunert–Nahm–Rittenberg 1977, Definition 3 and Proposition 1, p. 148, for unitary modules, which
are called star representations there, and their complete reducibility. The other statements are
derived here.)

*Needs:* §§0.1–0.2; LieSuperalgebras §1.3; Mathlib inner products, orthogonal complements and positive operators.

**Check.** For $\mathfrak{gl}(1|1)$ and type (1) the vectors of a unitary module satisfy
$\langle v,(E_{11}+E_{\bar1\bar1})v\rangle\ge0$.

### 1.2 Tensor products and duals

For finite-dimensional unitary modules $V,W$ of the same star operation prove that $V\otimes W$ is unitary
for it, with the product form. By LieSuperalgebras §1.4 an odd $X$ acts by the operator that is
$X\otimes1+P\otimes X$ in terms of the ordinary tensor product of linear maps, without signs. Its adjoint is
$X^{\ast}\otimes1+P\otimes X^{\ast}$, because the parity involution $P$ is selfadjoint.

Prove that the dual of a finite-dimensional unitary module is unitary for the dual star operation
$\diamond$, with the form for which $v\mapsto\langle v,\cdot\rangle$ is antiunitary. For
$f_v=\langle v,\cdot\rangle$ one has $Xf_v=-(-1)^{[X][v]}f_{X^{\ast}v}$, and the sign gives the factor
$(-1)^{[X]}$ in the adjoint.

(Scheunert–Nahm–Rittenberg 1977, (2.20)–(2.21), p. 148, for tensor products; Gould–Zhang 1990a,
Proposition 1, p. 2553, and Zhang–Gould 1990, Proposition 1, p. 1891, for duals.)

*Needs:* §0.1, §1.1; LieSuperalgebras §1.4; Mathlib inner products on tensor products and the Riesz representation.

**Check.** For type (1) the natural module of $\mathfrak{gl}(1|1)$ and its dual have weights with
$\lambda+\omega=1$ and $\lambda+\omega=-1$, so the dual is unitary for the other type only.

### 1.3 Lines and modules of both types

For $s\in\mathbb C$ prove that the module $\chi_s$ of $\mathfrak{gl}(m|n)$, on which $X$ acts by
$s\thinspace\mathrm{str}(X)$, is unitary of type (1) iff $s$ is real, and likewise for type (2). Deduce
that tensoring with $\chi_s$ for real $s$ preserves unitarity of each type. Prove that the natural
module is unitary of type (1) with $e_1,\dots,e_{\bar n}$ as an orthonormal basis.

Let $V$ be a finite-dimensional module of $\mathfrak{gl}(m|n)$ or $\mathfrak{osp}(2|2n)$ which is unitary of
type (1) for one form and of type (2) for another. Prove that $L_1$ acts on $V$ by zero. For
$\beta\in\Phi_1^+$ the element $h_\beta=[x_\beta,x_{-\beta}]$ has only nonnegative eigenvalues in the first
case and only nonpositive ones in the second. So $h_\beta=0$ on $V$, and §1.1 applies.

(Derived here.)

*Needs:* §§0.2–0.3, §§1.1–1.2; LieSuperalgebras §3.2, LieSuperalgebras §3.6; Mathlib finite-dimensional spectral theorem.

### 1.4 Lie superalgebras without unitary modules

Let $\ast$ be a star operation on $L$ and suppose that $L_0=[L_0,L_0]$. Prove that $L_1$ acts by zero on
every finite-dimensional unitary module $V$. For odd $X$ the ordinary trace of $[X,X^{\ast}]$ on $V$ is
twice the trace of $X^{\ast}X$. It is zero, because $[X,X^{\ast}]$ is a sum of commutators of even
operators.

Deduce that every finite-dimensional unitary module is a direct sum of trivial modules and their parity
reversals in the following cases: $L=\mathfrak{osp}(M|2n)$ with $M\ne2$ and $n\ge1$;
$L=\mathfrak{psl}(n|n)$ with $n\ge2$; and every $L$ of type II in the sense of
LieSuperalgebras §3.7.

Let $L$ be of type II. Prove that $L$ has no star operation for which $L_1$ has a positive definite
Hermitian form that is contravariant for $L_0$. The form $H$ of §0.3 would be a real multiple of it
on the simple module $L_1$, but $H(X^{\ast},X^{\ast})=-H(X,X)$. Deduce that no star operation on
$\mathfrak{osp}(M|2n)$ with $M\ne2$ gives a compact conjugation of $L_0$. By §0.5 an inner
automorphism of $L_0$ carries such a conjugation to $X\mapsto-X^{\dagger}$, for matrices in an
orthonormal basis of $\mathbb C^M$ and a symplectic basis of $\mathbb C^{2n}$. The product of the
standard inner products on $\mathbb C^M\otimes\mathbb C^{2n}\cong L_1$ would then be a contravariant
form.

Let $L$ be $\mathfrak{sl}(m|n)$ with $m\ne n$ or $\mathfrak{osp}(2|2n)$ and let $\ast$ be a star
operation for which $L$ has a finite-dimensional unitary module that is not a sum of trivial ones.
Prove that $\ast$ is compact. The trace form of the module gives compactness on $[L_0,L_0]$. The star
operation preserves the centre of $L_0$. This is spanned by $E'=\Omega$ for $\mathfrak{osp}(2|2n)$ and by
$E'=\sum_iE_{ii}-\frac m{m-n}I$ for $\mathfrak{sl}(m|n)$, where $I$ is the identity matrix, and
$\mathrm{ad}(E')$ is $\pm1$ on $L_\pm$. Apply the star operation to $[E',x]=\pm x$ to see that
$E'^{\ast}=\pm E'$. If $E'^{\ast}=-E'$, then
$[x,x^{\ast}]=0$ for $x\in L_+$, so $L_+$ acts by zero. This statement is not claimed for
$\mathfrak{gl}(m|n)$, whose centre admits further star operations.

(Gould–Zhang 1990c, pp. 221 and 228, state that the basic classical Lie superalgebras of type II
have no finite-dimensional unitary representations of these types. Scheunert–Nahm–Rittenberg 1977,
p. 152 and p. 154, find no star operation with compact even part on $\mathfrak{osp}(M|2n)$ for
$M\ne2$. The proofs, the case of $\mathfrak{psl}(n|n)$ and the last two paragraphs are derived
here.)

*Needs:* §0.3, §0.5, §§1.1–1.2; LieSuperalgebras §§1.2–1.3, LieSuperalgebras §§3.3–3.7; Mathlib traces and trace forms; Tau Ceti compact conjugations.

**Check.** In $\mathfrak{sl}(n|n)$ the sum of $[E_{i\bar\imath},E_{\bar\imath i}]$ over
$i=1,\dots,n$ is the identity matrix. So $\mathfrak{sl}(n|n)$ has the unitary natural module, but on
a unitary module on which the identity acts by zero the odd units $E_{i\bar\imath}$ act by zero.

## Layer 2: the invariant form of a simple module

In this layer $L$ is $\mathfrak{gl}(m|n)$ with $m,n\ge1$ or $\mathfrak{osp}(2|2n)$ with $n\ge1$, with
the star operation of type (1) ($\sigma=1$) or type (2) ($\sigma=-1$).

### 2.1 The even components

For real $\Lambda\in D_+$ prove that $V_0(\Lambda)$ has a positive definite Hermitian form that is
contravariant for $L_0$, and that it is unique up to a positive factor.

For $\mathfrak{gl}_ m$ let $\kappa$ be a decreasing sequence of natural numbers, $N=\sum_i\kappa_i$
and $p\ge\kappa_1$. The basis wedges are an orthonormal basis of
$\Lambda^N(\mathbb C^m\otimes\mathbb C^p)$ for a form with $E_{ij}^{\ast}=E_{ji}$. The wedge over
the boxes of the diagram of $\kappa$ is a highest weight vector, and it generates a simple module.
For real $\lambda$ take $\kappa_i=\lambda_i-\lambda_m$ and tensor with the line
$\lambda_m\mathrm{tr}$. Take the product form for two blocks. For $\mathfrak{osp}(2|2n)$ restrict
the form for $\mathfrak{gl}_ {2n}$ to $\mathfrak{sp}_ {2n}$, where $a_{ij}^{\ast}=a_{ji}$, and let
$\Omega$ act by the real number $\omega$.

(Ordinary representation theory. The construction in exterior powers is derived here.)

*Needs:* §0.2, §1.1; LieSuperalgebras §§3.5–3.6, LieSuperalgebras §4.1; Mathlib exterior powers and orthonormal bases; Tau Ceti highest weight vectors in exterior powers.

**Check.** For $\mathfrak{gl}_ 2$ and $\kappa=(1,0)$ the module is $\mathbb C^2$ with its standard
inner product.

### 2.2 The induced form

Let $\Lambda\in D_+$ be real. Prove that $\bar V(\Lambda)$ has a unique even contravariant sesquilinear
form that extends the form of §2.1 on level zero, and that it is Hermitian. Prove that different
levels are orthogonal, and that the radical of the form is the maximal submodule. Deduce that
$V(\Lambda)$ has a nondegenerate contravariant Hermitian form, unique up to a real factor, and that
$V(\Lambda)$ is unitary iff the form that is positive on level zero is positive definite.

For a finite-dimensional module $W$ let $W^{\vee}$ be the space of conjugate-linear functionals with
the action $(Xf)(v)=f(X^{\ast}v)$ and the parity involution $f\mapsto f\circ P$. Prove that it is a
module. Even contravariant sesquilinear forms on $W$ are the same as homomorphisms $W\to W^{\vee}$,
which are even by convention. For $w\in V_0(\Lambda)$ the functional
$v\mapsto\langle\pi_0v,w\rangle_0$, where $\pi_0$ is the projection of $\bar V(\Lambda)$ to level zero,
is killed by $L_+$. The adjunction for induced modules gives the form and its uniqueness. The form
$\overline{\langle w,v\rangle}$ has the same restriction to level zero, so uniqueness shows that the
form is Hermitian.

(Gould–Zhang 1990b, Lemmas 1 and 2, p. 1526, for $\mathfrak{gl}(n|1)$, and Zhang–Gould 1990,
pp. 1890–1891, for $\mathfrak{osp}(2|2n)$. The proof by the adjunction is derived here.)

*Needs:* §0.2, §1.1, §2.1; LieSuperalgebras §2.3, LieSuperalgebras §§4.3–4.4; Mathlib sesquilinear forms and conjugate-linear functionals.

**Check.** For $\mathfrak{gl}(1|1)$, type (1) and a highest weight vector $v$ of norm one the
vectors $v$ and $E_{\bar11}v$ are orthogonal, with squared norms $1$ and $\lambda+\omega$.

### 2.3 The positivity criterion

Let $\Lambda\in D_+$ be real. Prove that $V(\Lambda)$ is unitary iff

$$
\sigma(\Lambda-\mu,\Lambda+\mu+2\rho)\gt0
$$

for all $\mu\ne\Lambda$ such that $V_0(\mu)$ occurs in $V(\Lambda)$, and iff the weak
inequality holds for all these $\mu$.

By §0.2 the element $\Gamma$ of LieSuperalgebras §5.4 is
$\sigma\sum_{\beta\in\Phi_1^+}x_\beta^{\ast}x_\beta$. On the sum of all submodules isomorphic to
$V_0(\mu)$ at a level $k\ge1$ it acts by $\gamma_\mu=\frac12(\Lambda-\mu,\Lambda+\mu+2\rho)$. So

$$
\sigma\gamma_\mu\langle w,w\rangle=\sum_{\beta\in\Phi_1^+}\langle x_\beta w,x_\beta w\rangle ,
$$

and not all $x_\beta w$ vanish if $w\ne0$. Use induction on the level. Components for different
$\mu$ are orthogonal.

(Gould–Zhang 1990a, Proposition 3, p. 2553, for $\mathfrak{gl}(m|n)$ and type (1). The form for both
types and both families is derived here in the same way.)

*Needs:* §§0.2–0.3, §1.1, §2.2; LieSuperalgebras §§4.1–4.2, LieSuperalgebras §4.5, LieSuperalgebras §5.4; Mathlib induction on finite types.

**Check.** For $\mathfrak{gl}(2|1)$ with $\Lambda=(1,0\mid-1)$ the values for $\mu$ in level one are $2$ and
$-2$. So $V(\Lambda)$ is not unitary for either type.

## Layer 3: the general linear Lie superalgebra

Throughout $m,n\ge1$ and $\Lambda=(\lambda_1,\dots,\lambda_m\mid\omega_1,\dots,\omega_n)$. Put

$$
c_\mu=(\Lambda+\rho,\varepsilon_m-\delta_\mu)=\lambda_m+\omega_\mu+1-\mu .
$$

In particular $c_1=(\Lambda+\rho,\alpha_s)=(\Lambda,\alpha_s)$.

Call real $\Lambda$ admissible of type (1) if $c_n\gt0$ or there is a $\mu$ with $c_\mu=0$ and
$\omega_\mu=\omega_n$. This is the condition in the summary.

### 3.1 Necessity

Let $V$ be a unitary module of type (1), of any dimension, and $v\ne0$ a vector of weight $\Lambda$
killed by all $E_{ab}$ with $a\lt b$. Suppose that $\omega_1\ge\dots\ge\omega_n$. Prove that
$\Lambda$ is admissible of type (1). No simplicity or integrality is assumed.

Put $v_0=v$ and $v_\mu=E_{\mu m}v_{\mu-1}$. For $\nu\ge\mu$ prove $E_{m\nu}v_{\mu-1}=0$ and

$$
\lVert E_{\nu m}v_{\mu-1}\rVert^2=(\lambda_m+\omega_\nu-\mu+1)\lVert v_{\mu-1}\rVert^2 .
$$

If all $c_\mu$ are positive, the first condition holds. Otherwise let $\mu$ be the first index with
$c_\mu\le0$. Then $v_{\mu-1}\ne0$, so $c_\mu=0$ from $\nu=\mu$, and $\omega_n\ge\omega_\mu$ from $\nu=n$.

(Gould–Zhang 1990c, pp. 223–224, and Gould–Zhang 1990a, Proposition 4, p. 2555, for simple modules.
The statement without simplicity or integrality is derived here.)

*Needs:* §§0.2–0.3, §1.1; LieSuperalgebras §3.2, LieSuperalgebras §3.6; Mathlib finite induction.

**Check.** For $\mathfrak{gl}(1|2)$, $\Lambda=(x\mid0,0)$ with $0\lt x\lt1$ and $v$ of norm one the vector
$E_{\bar21}E_{\bar11}v$ would have the negative squared norm $x(x-1)$.

### 3.2 The open half-line

Let $\Lambda\in D_+$ be real with $c=c_n\gt0$. Prove that $\Lambda$ is typical and that $V(\Lambda)$ is
unitary of type (1).

Typicality follows from $(\Lambda+\rho,\varepsilon_i-\delta_\mu)\ge c+n-\mu$. By
LieSuperalgebras §4.2 every $\mu$ in §2.3 has the form $\Lambda-S$, where $S$ is the sum of a
nonempty set $\Theta\subseteq\Phi_1^+$. Let $k_i$ and $l_\nu$ be the numbers of roots in $\Theta$ that
contain $\varepsilon_i$ and $\delta_\nu$. Then

$$
\begin{aligned}
(\Lambda-\mu,\Lambda+\mu+2\rho)&=2\sum_{\beta\in\Theta}(\Lambda+\rho,\beta)-(S,S),\\
2\sum_{\beta\in\Theta}(\Lambda+\rho,\beta)&\ge2|\Theta|c+\sum_ik_i(k_i-1),\\
(S,S)=\sum_ik_i^2-\sum_\nu l_\nu^2&\le\sum_ik_i^2-\sum_ik_i,
\end{aligned}
$$

so the left side of the first line is at least $2|\Theta|c$.

(Gould–Zhang 1990a, Theorem 1, p. 2554.)

*Needs:* §2.3; LieSuperalgebras §3.6, LieSuperalgebras §§4.2–4.3, LieSuperalgebras §5.2; Mathlib finite sums and inequalities.

**Check.** For $\mathfrak{gl}(2|1)$ with $\Lambda=(c,c\mid0)$ and $\mu=\Lambda-S$, where $S$ is the
sum of both odd roots, the value is $4c+4$, and the bound is $4c$.

### 3.3 Highest weight vectors in tensor powers

Let $V=\mathbb C^{m|n}$. Let all $\lambda_i$ and $\omega_\mu$ be natural numbers, $\Lambda\in D_+$,
and suppose that at most $\lambda_m$ of the $\omega_\mu$ are nonzero. Put
$N=\sum_i\lambda_i+\sum_\mu\omega_\mu$, $\omega_\mu=0$ for $\mu\gt n$, and

$$
W=\bigotimes_{c=1}^{\lambda_1}\Lambda^{N_c}(V),\qquad
N_c=m+\omega_c\ \text{ for }c\le\lambda_m,\qquad
N_c=\lvert\lbrace i:\lambda_i\ge c\rbrace\rvert\ \text{ for }c\gt\lambda_m .
$$

This is a submodule of $V^{\otimes N}$. Prove that $W$ contains a nonzero vector of weight $\Lambda$ that
is killed by all $E_{ab}$ with $a\lt b$, and that its parity is that of $\sum_\mu\omega_\mu$. Deduce that
$V(\Lambda)$ or $\Pi V(\Lambda)$, according to this parity, is isomorphic to a submodule of
$V^{\otimes N}$, and that $V(\Lambda)$ is unitary of type (1).

By the bases of LieSuperalgebras §0.3, the elements of $\Lambda^{m+w}(V)$ in which all even labels
occur form a subspace that is killed by $L_+$. As an $L_0$-module it is the tensor product of the
line $\Lambda^m(\mathbb C^m)$ and the polynomials of degree $w$ in $n$ variables. For $c\gt\lambda_m$
use the antisymmetrisation of $e_1\otimes\dots\otimes e_{N_c}$ in $\Lambda^{N_c}(V)$, which is killed
by all $E_{ab}$ with $a\lt b$. So $W$ contains a subspace, killed by $L_+$ and by the $E_{ij}$ with
$i\lt j$, that is isomorphic to the space of polynomials in variables $z_{\mu c}$, for $\mu\le n$ and
$c\le\lambda_m$, that have degree $\omega_c$ in the variables with second index $c$. Here
$E_{\mu\nu}$ acts by $\sum_cz_{\mu c}\partial/\partial z_{\nu c}$. The vector is

$$
\prod_{r=1}^{\min(n,\lambda_m)}\Bigl(\det(z_{\mu c})_{1\le\mu,c\le r}\Bigr)^{\omega_r-\omega_{r+1}} .
$$

It has the right degrees, since $\sum_{r\ge c}(\omega_r-\omega_{r+1})=\omega_c$. The operators
$E_{\mu\nu}$ with $\mu\lt\nu$ are derivations which replace row $\nu$ by row $\mu$, so they kill
the leading minors. By complete reducibility the vector generates a simple module.

(The vector and its proof are derived here. In Gould–Zhang 1990a the corresponding step is part of
Theorem 3, p. 2556.)

*Needs:* §§1.1–1.3; LieSuperalgebras §0.3, LieSuperalgebras §1.4, LieSuperalgebras §3.2, LieSuperalgebras §4.4; Mathlib determinants and polynomial derivations; Tau Ceti polarisation of generic minors.

**Check.** For $\mathfrak{gl}(1|1)$ and $\Lambda=(1\mid2)$ the module $W$ is $\Lambda^3(V)$, and the
vector is $z^2$. For $\mathfrak{gl}(1|2)$ and $\Lambda=(1\mid1,1)$ the hypothesis fails, and
$\lambda_1+\omega_2=2\gt1$ shows that $V(\Lambda)$ is nevertheless unitary by §3.2. Only this Check uses
§3.2.

### 3.4 Classification for type (1)

Let $\Lambda$ be a real tuple. Prove that there is a finite-dimensional simple module that is
unitary of type (1) and has highest weight $\Lambda$ iff $\Lambda\in D_+$ and $\Lambda$ is admissible
of type (1). Prove that the highest weight of every finite-dimensional simple module that is unitary
of type (1) is real.

For the case $c_\mu=0$, $\omega_\mu=\omega_n$ tensor with $\chi_s$ for $s=\omega_n$. This replaces
$\Lambda$ by a weight with $\omega_\mu=\dots=\omega_n=0$ and $\lambda_m=\mu-1$, to which §3.3
applies.

Deduce the following statements.

- $\Lambda$ is typical in the case $c_n\gt0$ and not typical in the other case.
- For $\mathfrak{gl}(m|1)$ the condition is $\lambda_m+\omega_1\ge0$, that is $(\Lambda,\alpha_s)\ge0$.
- For $\omega_1=\dots=\omega_n$ the condition is
  $\lambda_m+\omega_n\in\lbrace0,1,\dots,n-2\rbrace\cup[n-1,\infty)$.

(Gould–Zhang 1990a, Theorem 1, p. 2554, for $c_n\gt0$ and Theorem 3, p. 2556, for the other case;
both cases are in the Theorem of Gould–Zhang 1990c, (3)–(4), p. 223. In Lean this is
`gl_unitary_one_iff` and `exists_gl_unitary_one_iff`.)

*Needs:* §1.1, §1.3, §§3.1–3.3; LieSuperalgebras §§4.4–4.5, LieSuperalgebras §5.2; Mathlib real numbers and finite order.

**Check.** The natural module has $\lambda_m+\omega_n=0$ and $\mu=1$ for $m\ge2$, and
$\lambda_1+\omega_n=1$ and $\mu=2$ for $m=1$, $n\ge2$.

### 3.5 Classification for type (2)

Let $\Lambda\in D_+$ be real. Prove that $V(\Lambda)$ is unitary of type (2) iff
$\lambda_1+\omega_1\lt1-m$, or there is a $k\in\lbrace1,\dots,m\rbrace$ with
$\lambda_1+\omega_1=k-m$ and $\lambda_1=\dots=\lambda_k$. In terms of roots the conditions are
$(\Lambda+\rho,\varepsilon_1-\delta_1)\lt0$, or
$(\Lambda+\rho,\varepsilon_k-\delta_1)=0$ and $\lambda_1=\lambda_k$. Prove that $\Lambda$ is typical in the
first case and not typical in the second.

Apply §3.4 to $\mathfrak{gl}(n|m)$ and transport the result along $\theta$, which maps $\Lambda$ to
$(-\omega_n,\dots,-\omega_1\mid-\lambda_m,\dots,-\lambda_1)$.

(Gould–Zhang 1990a, Theorem 2, p. 2555, for the first case and Theorem 4, p. 2558, for the second;
Gould–Zhang 1990c, (7)–(9), p. 225. The Lean form is `gl_unitary_two_iff`.)

*Needs:* §0.2, §1.1, §3.4; LieSuperalgebras §3.1, LieSuperalgebras §4.4; Mathlib real numbers and finite order.

**Check.** For the dual of the natural module, $\Lambda=(0,\dots,0\mid0,\dots,0,-1)$. If $n\ge2$, then
$\lambda_1+\omega_1=0$ and $k=m$.

### 3.6 Lowest components

Let $\Lambda\in D_+$ be real and admissible of type (1). Put $\mu_i=n$ if $c_n\gt0$, and
$\mu_i=\min(n,\mu-1+\lambda_i-\lambda_m)$ if $c_\mu=0$ and $\omega_\mu=\omega_n$. Prove that the
lowest component of $V(\Lambda)$ has highest weight

$$
\overline\Lambda=\Lambda-\sum_{i=1}^m\sum_{\nu=1}^{\mu_i}(\varepsilon_i-\delta_\nu)
$$

and that $V(\Lambda)$ has $1+\sum_i\mu_i$ levels.

For $c_n\gt0$ use typicality. In the other case start with the highest weight vector and apply
$E_{\nu i}$ for $i=m,\dots,1$ and, for each $i$, for $\nu=1,\dots,\mu_i$. Let $u$ be the vector before
such a step. Prove that $u$ is killed by the raising operators of $L_0$ and by $E_{i\nu}$, and

$$
\lVert E_{\nu i}u\rVert^2=\bigl(\lambda_i+\omega_\nu-\nu+1+r\bigr)\lVert u\rVert^2,\qquad
r=\lvert\lbrace i'\gt i:\mu_{i'}\ge\nu\rbrace\rvert .
$$

The factor is at least $1$ for $\nu\le\mu_i$. Let $u$ be the vector after the last step for $i$. The
same formula, with $\mu_i$ in place of $\nu-1$, shows $E_{\nu i}u=0$ for $\nu\gt\mu_i$, because the
factor is $\lambda_i+\omega_\nu-\mu_i=\lambda_m+\omega_n-\mu+1=0$. So the final vector is nonzero
and killed by $L_-$ and by the raising operators of $L_0$.

Transport the result along $\theta$ to obtain the lowest components and the numbers of levels of the
modules in §3.5.

(Gould–Zhang 1990a, (17), p. 2556, for the numbers $\mu_i$ in the case $c_\mu=0$ and Proposition 5,
p. 2557, for the lowest component and the number of levels; Gould–Zhang 1990c, (5)–(6), p. 224, for
both cases. The formula for the norms is derived here.)

*Needs:* §1.1, §§3.4–3.5; LieSuperalgebras §3.1, LieSuperalgebras §3.6, LieSuperalgebras §4.5, LieSuperalgebras §5.2; Mathlib finite induction.

**Check.** For the natural module with $m\ge2$ one gets $\mu_1=1$, $\mu_i=0$ for $i\ge2$ and
$\overline\Lambda=\delta_1$.

### 3.7 Tensor powers of the natural module

Let $V=\mathbb C^{m|n}$. Prove that $V^{\otimes N}$ is a direct sum of simple modules, and that up to parity
its simple submodules are exactly the $V(\Lambda_\kappa)$ for the partitions $\kappa$ of $N$ with
$\kappa_{m+1}\le n$, where

$$
\Lambda_\kappa=(\kappa_1,\dots,\kappa_m\mid\max(\kappa'_1-m,0),\dots,\max(\kappa'_n-m,0))
$$

and $\kappa'$ is the transposed partition. No multiplicities are claimed.

Every $\Lambda_\kappa$ satisfies the hypothesis of §3.3: exactly $\kappa_{m+1}\le\kappa_m$ of the
last $n$ coordinates are nonzero, and the sum of all coordinates is $N$. So $V(\Lambda_\kappa)$ occurs
in $V^{\otimes N}$ up to parity.

Conversely let $V(\Lambda)$ be a simple submodule. It is unitary, and all its
weights have natural coordinates with sum $N$. If $c_n\gt0$, then $\overline\Lambda$ has the
coordinate $\lambda_m-n\ge0$. If $c_\mu=0$ and $\omega_\mu=\omega_n$, then $\overline\Lambda$ has
the coordinate $\lambda_m-\mu+1=-\omega_n$, so $\omega_n=0$ and $\lambda_m=\mu-1$. In both cases at
most $\lambda_m$ of the $\omega_\nu$ are nonzero, and $\Lambda=\Lambda_\kappa$ for
$\kappa=(\lambda_1,\dots,\lambda_m,\omega'_ 1,\omega'_ 2,\dots)$.

Prove that $S^N(V)$ and $\Lambda^N(V)$ are simple up to the choice of parity. Their highest weights
are $\Lambda_\kappa$ for $\kappa=(N)$ and for $\kappa=(1^N)$. Both are completely reducible, each
level is a simple $L_0$-module, and $L_+$ kills no level except the highest one. So the vectors
killed by $L_+$ form a simple $L_0$-module. Prove that an admissible weight $\Lambda\in D_+$ of type
(1) is a twist of $\Lambda_\kappa$ by a real multiple of the supertrace, for some $N\ge0$ and some partition
$\kappa$ of $N$, iff $c_n$ is an integer.

Deduce that the simple submodules of $(V^{\ast})^{\otimes N}$ are, up to parity, the duals of the
$V(\Lambda_\kappa)$. Prove that a simple module that is unitary of type (2) with highest weight
$\Lambda$ is isomorphic, up to parity, to the tensor product of such a dual, for some $N\ge0$, with
some $\chi_s$, $s$ real, iff $\lambda_1+\omega_1$ is an integer.

(Sergeev 1985, Proposition 6 and Theorem 2 with Corollary 1, p. 425, for the constituents and their
highest weights, with $m$ and $n$ exchanged; Berele–Regev 1987, Theorem 3.20, p. 136, for the
condition $\kappa_{m+1}\le n$; Gould–Zhang 1990a, Proposition 7, p. 2558, for unitarity. The proof
and the two criteria in terms of integers are derived here.)

*Needs:* §§1.1–1.3, §§3.3–3.6; LieSuperalgebras §0.3, LieSuperalgebras §1.4, LieSuperalgebras §§4.4–4.5; Mathlib Young diagrams and partitions.

**Check.** For $m=n=1$ and $N\ge1$ the partitions are the hooks $(k,1^{N-k})$, with weights
$(k\mid N-k)$ and $k\ge1$. The weight $(0\mid N)$ of $e_{\bar1}\otimes\dots\otimes e_{\bar1}$ is not
a highest weight. For $k=1$ the module $W$ of §3.3 is $\Lambda^N(V)$, and for $k=N$ it is
$V^{\otimes N}$.

## Layer 4: the orthosymplectic family

Throughout $n\ge1$, $L=\mathfrak{osp}(2|2n)$ and
$\Lambda=(\lambda_1,\dots,\lambda_n\mid\omega)\in D_+$ is real.

### 4.1 Classification for type (1)

Prove that $V(\Lambda)$ is unitary of type (1) iff $\omega\le-\lambda_1$, that is
$(\Lambda,\alpha_s)\ge0$, and that $\Lambda$ is then typical iff $\omega\lt-\lambda_1$.

For a highest weight vector $v$ one has
$\lVert x_{-\alpha_s}v\rVert^2=(\Lambda,\alpha_s)\lVert v\rVert^2=(-\omega-\lambda_1)\lVert v\rVert^2$,
which gives necessity. For sufficiency let $V_0(\nu)$ occur at level $k\ge1$. Then $\Lambda-\nu$ is
a sum of $k$ different roots in $\Phi_1^+$, and by §2.3 it is enough to prove for all
$\beta\in\Phi_1^+$

$$
(\Lambda,\beta)\ge0,\qquad(\rho,\beta)\ge0,\qquad(\nu,\beta)\ge0 .
$$

For the last inequality write $\nu=(\nu_1,\dots,\nu_n\mid\omega-k)$. Only one root contains
$-\varepsilon_1$, so $\nu_1\le\lambda_1+1$ and $(\nu,\delta\pm\varepsilon_i)\ge k-\omega-\nu_1\ge0$.

(Zhang–Gould 1990, Theorem 1, p. 1893, with Lemmas 1 and 2, p. 1892, and Gould–Zhang 1990c, (12),
p. 227. The Lean form is `osp_unitary_one_iff`.)

*Needs:* §§0.2–0.3, §1.1, §2.3; LieSuperalgebras §3.6, LieSuperalgebras §§4.2–4.3, LieSuperalgebras §5.2; Mathlib finite sums and inequalities.

**Check.** For $n=1$ and $\Lambda=(0\mid\omega)$ with $\omega\lt0$ the module has dimension $4$. The
squared norms in the chain of LieSuperalgebras §5.1 have the factors $-\omega$ and $2-\omega$. Only this
Check uses that section.

### 4.2 Lowest components

Let $\omega\le-\lambda_1$. Prove that the lowest component of $V(\Lambda)$ has highest weight

- $(\lambda_1,\dots,\lambda_n\mid\omega-2n)$ if $\omega\lt-\lambda_1$,
- $(\lambda_1-1,\dots,\lambda_p-1,\lambda_{p+1},\dots,\lambda_n\mid\omega-2n+p)$ if
  $\omega=-\lambda_1\lt0$ and $p$ is the largest index with $\lambda_p=\lambda_1$,
- $0$ if $\Lambda=0$.

In the second case $x_{-(\delta-\varepsilon_i)}v=0$ for $i\le p$: this holds for $i=1$ by §4.1 and
for the other $i$ by commuting with the root vectors for $\varepsilon_i-\varepsilon_1$, which kill
$v$. Apply the remaining $2n-p$ odd lowering vectors in the order of LieSuperalgebras §3.6. The
proof of LieSuperalgebras §5.1 shows that the squared norms are multiplied by
$(\Lambda-\sum_{q\lt r}\beta_q,\beta_r)$, where the sum is over the roots used before. These numbers
are $\lambda_1-\lambda_i+i-p-1\ge1$ for $\delta-\varepsilon_i$ with $i\gt p$, and at least
$\lambda_1+\lambda_i\ge1$ for $\delta+\varepsilon_i$. The final vector is killed by $L_-$ and by the
raising operators of $L_0$.

(Gould–Zhang 1990c, (13)–(15), pp. 227–228. The norms are derived here.)

*Needs:* §1.1, §4.1; LieSuperalgebras §3.6, LieSuperalgebras §4.5, LieSuperalgebras §§5.1–5.2; Mathlib finite induction.

**Check.** For $\Lambda=(1,0,\dots,0\mid-1)$ one gets $p=1$ and $(0,\dots,0\mid-2n)$. The module has
$2n$ levels.

### 4.3 Classification for type (2)

Prove that $V(\Lambda)$ is unitary of type (2) iff one of the following conditions holds.

- $\omega\gt\lambda_1+2n$.
- There is a $j\in\lbrace1,\dots,n\rbrace$ with $\lambda_1=\dots=\lambda_j$ and
  $\omega=\lambda_1+2n+1-j$.
- $\Lambda=0$.

By §1.2 these modules are the duals of the modules in §4.1. The highest weight of the dual is
obtained from the lowest component in §4.2 by changing the sign of the last coordinate. Prove that
the three cases of §4.2 give the three conditions. In the second case the inverse map sends
$\Lambda$ and $j$ to
$(\lambda_1+1,\dots,\lambda_j+1,\lambda_{j+1},\dots,\lambda_n\mid-\lambda_1-1)$. Prove that
$\Lambda$ is typical in the first case and not typical in the other two, and that the lowest
component of $V(\Lambda)$ is the dual of the highest component of the corresponding module in §4.1.

(Gould–Zhang 1990c, (16)–(17) and case (iii), p. 228, in terms of the highest weight;
Zhang–Gould 1990, Theorem 2, p. 1893, in terms of the lowest weight. The Lean form is
`osp_unitary_two_iff`.)

*Needs:* §§1.1–1.2, §§4.1–4.2; LieSuperalgebras §3.6, LieSuperalgebras §4.5, LieSuperalgebras §5.2; Mathlib integers and finite order.

**Check.** The conditions with $\lambda=0$ give $\omega\in\lbrace0,n+1,n+2,\dots,2n\rbrace$ and all
$\omega\gt2n$. The natural module has $\omega=1$ and is unitary for neither type.

## Layer 5: special linear Lie superalgebras

### 5.1 Restriction of unitary modules

Let $m,n\ge1$, including $m=n$. The star operations of type (1) and (2) restrict to $\mathfrak{sl}(m|n)$.
Prove that a finite-dimensional simple $\mathfrak{sl}(m|n)$-module is unitary of type (1) iff it is
isomorphic, up to parity, to the restriction of $V(\Lambda)$ for some $\Lambda\in D_+$ that is real and
admissible of type (1). Prove that such a $\Lambda$ is unique up to addition of real multiples of
$(1,\dots,1\mid-1,\dots,-1)$. Prove the same for type (2) with the conditions of §3.5.

Let the simple module be the restriction of $V(\Lambda)$. If it is unitary, then
$\Lambda$ is real on the diagonal matrices of supertrace zero, so it can be changed to a real weight by
a multiple of the supertrace. The form of §2.2 on $V(\Lambda)$ and the given form are both
contravariant for $\mathfrak{sl}(m|n)$. They are proportional by §1.1.

(Derived here from §§3.4–3.5 and LieSuperalgebras §5.3.)

*Needs:* §1.1, §1.3, §2.2, §§3.4–3.5; LieSuperalgebras §§3.2–3.3, LieSuperalgebras §5.3; Mathlib real and complex vector spaces.

**Check.** The simple modules of $\mathfrak{sl}(1|1)$ are determined by the scalar $x$ by which the
identity matrix acts. They are unitary of type (1) iff $x$ is a nonnegative real number. For $m=n$ and
$x=0$ the restriction of a unitary $V(\Lambda)$ is trivial, in agreement with §1.4.

## Worked examples

- $\mathfrak{gl}(1|1)$. For real weights $V(\lambda\mid\omega)$ is unitary of type (1) iff
  $\lambda+\omega\ge0$ and of type (2) iff $\lambda+\omega\le0$. This uses §2.2.
- $\mathfrak{gl}(2|1)$. For real $\Lambda=(\lambda_1,\lambda_2\mid\omega)\in D_+$ the module is
  unitary of type (1) iff $\lambda_2+\omega\ge0$, and of type (2) iff $\lambda_1+\omega\le-1$ or
  $\lambda_1=\lambda_2=-\omega$. Derive this directly from the values
  $2(\lambda_1+\omega+1)$, $2(\lambda_2+\omega)$ and $2(\lambda_1+\lambda_2+2\omega+2)$ in §2.3 and compare
  with §§3.4–3.5.
- *The adjoint module of* $\mathfrak{sl}(2|1)$. Its highest weight is $(1,0\mid-1)$. It is typical and
  unitary for neither type.
- *A gap.* For $\mathfrak{gl}(m|2)$ and $\omega_1=\omega_2$ put $x=\lambda_m+\omega_2$. The module
  is unitary of type (1) for $x=0$ and for $x\ge1$, and not for $0\lt x\lt1$. If
  $\omega_1\gt\omega_2$, the condition is $x\ge1$.
- *Small modules.* Confirm the entries of the following table from Layers 3 and 4.

| algebra | highest weight | dimensions of the levels | unitary |
|---|---|---|---|
| $\mathfrak{gl}(2\vert1)$ | $(1,1\mid0)$ | $1,2,1$ | type (1) |
| $\mathfrak{gl}(2\vert1)$ | $(2,0\mid0)$ | $3,2$ | type (1) |
| $\mathfrak{gl}(2\vert2)$ | $(1,1\mid0,0)$ | $1,4,3$ | type (1) |
| $\mathfrak{gl}(2\vert2)$ | $(0,0\mid0,-1)$ | $2,2$ | type (2) |
| $\mathfrak{gl}(2\vert2)$ | $(1,0\mid0,-1)$ | $4,6,4$ | neither |
| $\mathfrak{osp}(2\vert2)$ | $(1\mid-1)$ | $2,1$ | type (1) |
| $\mathfrak{osp}(2\vert4)$ | $(1,0\mid-1)$ | $4,6,4,1$ | type (1) |
| $\mathfrak{osp}(2\vert4)$ | $(0,0\mid1)$ | $1,4,1$ | neither |

## Downstream consumers

The classifications of Layers 3 and 4 decide unitarity from the highest weight alone. They are the
input for the restriction of unitary modules from $\mathfrak{gl}(m|n)$ to $\mathfrak{gl}(m|n-1)$,
which is completely reducible by §1.1. The description of tensor powers in §3.7 is the starting
point for a double centraliser theorem with the signed action of the symmetric group.

## Scope and ownership

This roadmap owns star operations on Lie superalgebras, contravariant Hermitian forms on their modules,
and the classification of finite-dimensional simple unitary modules for the algebras named in the
summary. It also owns the list of simple constituents of tensor powers of the natural module of
$\mathfrak{gl}(m|n)$.

LieSuperalgebras owns the algebras, their modules without forms, and the highest-weight
classification. LieGroups owns compact real forms of Lie groups and of their Lie algebras. The conjugacy of
two compact conjugations of a semisimple Lie algebra, in §0.5, is a corollary of a theorem that Tau Ceti already has.
It is proved here so that this roadmap does not wait for the group-level theorem in LieGroups §7.10.

The following subjects lie outside this roadmap: adjoint operations with the sign rule
$[X,Y]^{\ddagger}=(-1)^{[X][Y]}[Y^{\ddagger},X^{\ddagger}]$ and their modules; the classification of
infinite-dimensional unitary modules, including those of noncompact real forms; the statement that
the listed algebras are the only simple ones of type I, which is part of Kac's classification;
multiplicities in tensor powers and characters of the modules that are not typical; branching rules
and bases of Gelfand–Tsetlin type; quantised enveloping algebras; and unitary representations of Lie
supergroups.

## Exact supplier contracts

### From Mathlib

- Semilinear maps over `starRingEnd ℂ`, `LinearMap.IsSymm`, `InnerProductSpace` and
  `Submodule.orthogonal` supply the Hermitian linear algebra. For a sesquilinear
  form `LinearMap.IsSymm` is Hermitian symmetry. Forms that are not known to be
  positive are sesquilinear maps, not inner products.
- `Matrix.conjTranspose` supplies the star operations of §0.2, and `MvPolynomial.pderiv` and
  `Matrix.mvPolynomialMinor` supply the operators and the minors in §3.3.
- `YoungDiagram` supplies diagrams and transposition for §3.7.

### From Tau Ceti

Paths are relative to `TauCeti/`.

- `Algebra/Lie/CompactRealForm/Basic.lean` supplies `TauCeti.IsLieConjugation` and
  `TauCeti.IsCompactConjugation`. `Algebra/Lie/CompactRealForm/Inner.lean` supplies
  `TauCeti.IsCompactConjugation.exists_exp_ad_commute`, which makes two compact conjugations commute.
  That commuting compact conjugations are equal is a target in §0.5, and conjugacy follows. LieGroups §7.10
  proves conjugacy of compact real forms of groups. Its proof contains a statement of the same kind for Lie
  algebras, with the automorphism realised in the group. If that statement is available first as a separate
  theorem, use it in §0.5.
- `Algebra/Lie/GeneralLinear/YoungWedge.lean` supplies
  `TauCeti.isGlHighestWeightVector_basisWedge_ofRowLens` for §2.1.
- `RingTheory/MvPolynomial/MinorPolarization.lean` supplies
  `Matrix.sum_polynomialOperator_mvPolynomialMinor`, the action of the operators
  $\sum_cz_{\mu c}\partial/\partial z_{\nu c}$ on minors, for §3.3.
- `Algebra/Lie/GeneralLinear/HighestWeight.lean` supplies `TauCeti.IsGlDominantIntegral`, applied to the
  two blocks separately.

### From LieSuperalgebras

- §§1.1–1.3 supply Lie superalgebras, ideals, simplicity criteria, modules and Schur's lemma, and §2.1 the
  enveloping algebra.
- §0.4 and §1.5 supply invariant forms, and §2.4 the Casimir element.
- §0.3 supplies the powers $\Lambda^N(V)$ and $S^N(V)$, and §1.4 the actions on tensor products and duals.
- §§3.3–3.4 supply $\mathfrak{sl}(m|n)$, $\mathfrak{psl}(n|n)$ and $\mathfrak{osp}(M|2n)$, and §3.7 the two
  types of simple Lie superalgebras.
- §3.1 supplies $\theta$, §3.2 the description of modules by matrix units, §3.5 the generators
  of $\mathfrak{osp}(2|2n)$, and §3.6 the roots, their order and the values of $\rho$.
- §2.3 supplies the adjunction for induced modules, §§4.3–4.5 the Kac modules, the classification and the
  highest and lowest components.
- §4.1 supplies the simple modules $V_0(\Lambda)$, and §4.2 the possible highest weights in
  $\Lambda^k(L_-)\otimes V_0(\Lambda)$.
- §5.1 supplies the chain of odd root vectors used in §4.2 here.
- §5.2 supplies the simplicity criterion, §5.3 the restriction to $\mathfrak{sl}(m|n)$ and §5.4 the
  values of $\Gamma$.

## References

- M. D. Gould and R. B. Zhang, *Classification of all star irreps of* $gl(m|n)$, Journal of
  Mathematical Physics **31** (1990), 2552–2559. Cited as 1990a. The theorems of §§3.4–3.5.
- M. D. Gould and R. B. Zhang, *Classification of all star and grade star irreps of* $gl(n|1)$, Journal of
  Mathematical Physics **31** (1990), 1524–1534. Cited as 1990b. The induced form of §2.2.
- R. B. Zhang and M. D. Gould, *Classification of star and grade-star representations of* $C(n+1)$,
  Journal of Mathematical Physics **31** (1990), 1889–1897. The theorems of Layer 4.
- M. D. Gould and R. B. Zhang, *Unitary representations of basic classical Lie superalgebras*, Letters
  in Mathematical Physics **20** (1990), 221–229. Cited as 1990c. The classifications in terms of
  the highest weight, without complete proofs.
- M. Scheunert, W. Nahm and V. Rittenberg, *Graded Lie algebras: Generalization of Hermitian
  representations*, Journal of Mathematical Physics **18** (1977), 146–154. Star operations.
- A. W. Knapp, *Lie Groups Beyond an Introduction*, 2nd edition, Birkhäuser, 2002. Compact real forms, for §0.5.
- A. N. Sergeev, *The tensor algebra of the identity representation as a module over the Lie
  superalgebras* $Gl(n,m)$ *and* $Q(n)$, Mathematics of the USSR-Sbornik **51** (1985), 419–427. The
  constituents in §3.7.
- A. Berele and A. Regev, *Hook Young diagrams with applications to combinatorics and to
  representations of Lie superalgebras*, Advances in Mathematics **64** (1987), 118–175.
