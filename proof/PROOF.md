# Q3643: A positive compact approximation need not produce a vector lattice

**Result.** Both base questions in Open Problems 5.1 have negative answers. One can take a real Banach lattice X=c, a real ordered Banach space Z with a closed, normal, generating cone, a positive bounded linear bijection S:Z→X, a positive **compact** J:X→Z, and positive R_n:Z→X with JR_n→I_Z strongly, but span(Z_+) is not a vector lattice. The same example does not satisfy the optional additional condition R_nJ→I_X.

**Exact source.** Sahiba Arora, Jochen Glück and Felix L. Schwenninger, *The lattice structure of negative Sobolev and extrapolation spaces*, Israel Journal of Mathematics, version of record 8 October 2026, [§5, Open Problems 5.1(a)–(b), pp. 24–25](https://link.springer.com/content/pdf/10.1007/s11856-026-2934-3.pdf#page=24). The base target from (a) is:

> Does it follow that span(Z₊) is a vector lattice

and (b) asks:

> does it become positive if the mapping J is compact?

The subscript is rendered in plain text. The [latest author v4, p. 15](https://arxiv.org/pdf/2404.02116v4#page=15) agrees. The source explicitly presents reverse strong convergence as an extra, optional hypothesis, not part of the base assumptions. See [pinned Q3643](https://github.com/10m-u/open-problems-catalog/blob/ca8d4d44ba3db527f19f28928c240168f545ecfe/problems/mathematics/functional-analysis-operator-theory-part-1.md#q3643).

## 1. The spaces and the missing supremum

Use real convergent sequences X=c with their usual coordinatewise lattice order and sup norm. Let Z be the subspace of c consisting of (a,b,t₁,t₂,…) such that lim_j t_j=(a+b)/2, with the inherited norm and coordinatewise order. It is the kernel of the continuous linear functional that subtracts the average of the first two coordinates from the limit. Hence Z is Banach; its cone is closed, proper and normal. The all-ones vector belongs to Z, and every z is the difference (z+||z||∞1)−||z||∞1 of nonnegative vectors, so span(Z₊)=Z.

Define S(a,b,t₁,t₂,…)=(a,t₁,t₂,…). It is a positive bounded linear bijection: its inverse inserts b=2 lim_j t_j−a, which also shows ||S⁻¹||≤3. Inverse positivity is not asserted.

The two positive vectors u=(1,0,1/2,1/2,…) and v=(0,1,1/2,1/2,…) have no supremum in Z. Every upper bound has both first coordinates ≥1 and all tail coordinates ≥1/2. For each j, an upper bound w^(j) has both first coordinates 1, tail t_j=1/2 and every other tail coordinate 1. It belongs to Z because its tail converges to 1. A least upper bound would lie below all w^(j) and consequently have both first coordinates exactly 1 and all tail coordinates exactly 1/2. That sequence is not in Z.

## 2. One fixed compact operator

Partition the coordinates of X into consecutive disjoint blocks B_n of lengths n+2, n≥1, starting from coordinate 1. Let E_n:X→R^{n+2} extract block B_n, in its natural order. Let H_n:R^{n+2}→Z send (a,b,t₁,…,t_n) to the sequence with these first n+2 entries and constant remaining tail (a+b)/2. The maps are positive contractions for the sup norms. Set
```
J = Σ_{n≥1} 2^(−n) H_n E_n.
```
The series converges in operator norm, and the finite partial sums have finite rank and are positive. Thus J is positive, bounded and compact.

For n≥1 define R_n z by writing 2^n(a,b,t₁,…,t_n) on block B_n and zero elsewhere. Its range consists of finitely supported sequences, and it is positive, bounded and linear for every n. Disjointness gives E_mR_n=0 for m≠n, and E_nR_n is 2^n times extraction of the first n+2 coordinates of z. Consequently
```
JR_n(a,b,t₁,t₂,…) = (a,b,t₁,…,t_n,(a+b)/2,(a+b)/2,…).
```
The error has norm sup_{j>n}|t_j−(a+b)/2|, which goes to zero for each z∈Z. This is strong operator convergence; it is not asserted to be norm convergence. The norms of R_n need not be uniformly bounded in the question and equal 2^n here. Every R_nJ has support in B_n; for a nonzero coordinate vector x∈X it fails to converge to x, since eventually its value at the nonzero coordinate of x is zero. Thus the optional reverse condition is not settled.

## Prior-result check, 2026-11-29

The publisher's October version of record and author's June v4 were checked. Theorem 2.8 assumes order continuity of the norm of X, unlike c: the positive sequences with zeros through coordinate n and ones thereafter decrease to zero in the order but all have norm one. The positive compact examples discussed in the paper have lattice target spans, unlike the construction above. The role of the block coding is to obtain one fixed positive compact J, not a different factor map for each truncation. Targeted searches for later solutions and the combination of bijection, positive factorization and compactness did not find an earlier exact answer. This does not certify priority.
