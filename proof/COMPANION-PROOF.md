# Q3643 companion: two-sided positive approximation on a generating cone

**Scope.** This is a partial result on the optional reverse-limit variant, not a new numbered solve. It does not revise the forward-only compact counterexample. It rules out a two-sided counterexample with a generating target cone, even when the reverse convergence is only weak operator convergence and J is not compact. The optional variant for general nongenerating cones remains open here.

**Source.** Arora–Glück–Schwenninger, *The lattice structure of negative Sobolev and extrapolation spaces*, [version of record, Open Problems 5.1, pp. 24–25](https://link.springer.com/content/pdf/10.1007/s11856-026-2934-3.pdf#page=24); [author v4, p. 15](https://arxiv.org/pdf/2404.02116v4#page=15). The exact phrase introducing the stronger hypothesis is:

> (If it is helpful, one might also want to assume that, in addition, RₙJ → idₓ strongly.)

Subscripts and arrow are transcribed in Unicode. Theorem 2.8 supplies the modulus approximation and order-limit argument under order continuity of X, which is not assumed here.

## Statement

Let X be a real Banach lattice and Z a real Banach space with a closed, proper, normal cone C. Suppose J:X→Z and R_n:Z→X are bounded positive linear maps, JR_n→I_Z strongly, and R_nJ→I_X in the weak operator topology. Write E=C−C with norm

    d(z)=inf{||a||+||b||: a,b∈C, z=a−b},

and let D be the d-closure of JX in E. Every z∈D has a least upper bound of z and −z in all of Z, and this bound belongs to D. In particular D is a vector lattice with an equivalent Banach lattice norm. If C generates Z, then D=Z. The source's positive bounded bijection S:Z→X implies normality, since 0≤u≤v gives ||u||≤||S⁻¹|| ||Su||≤||S⁻¹|| ||S|| ||v||.

## Proof

For any closed cone in a Banach space E is complete for d: for a series with sum of d-norms finite, choose positive decompositions with summably small excess, separately sum the two positive series in Z, then use their tail bounds to obtain convergence in d. Also ||z||≤d(z). The operator J maps X boundedly into E since d(Jx)≤||J||( ||x⁺||+||x⁻|| )≤2||J|| ||x||.

First replace the R_n by a net P_i of finite convex combinations from their tails. Direct the indices i=(N,F,k) by increasing N and k and inclusion of finite F⊂X. The tuple (R_n Jx)_{x∈F} tends weakly to (x)_{x∈F} in the finite product of copies of X. By separation, this limit belongs to the norm closure of the convex hull of each tail. Choose P_i from the n≥N tail with max_{x∈F} ||P_iJx−x||<1/k. This ensures P_iJ→I_X strongly. Positivity is preserved, JP_i→I_Z strongly by the tail estimates for JR_n, and ||JP_i||≤B:=sup_n ||JR_n||<∞ by uniform boundedness. If the original reverse convergence is strong, simply use P_i=R_i.

Set F_i(z)=J|P_i z| for z∈E. If z−w=a−b with a,b∈C, put h=JP_i(a+b). The lattice inequality

    −P_i(a+b) ≤ |P_i z|−|P_i w| ≤ P_i(a+b),

gives −h≤F_i(z)−F_i(w)≤h. If −h≤e≤h, the two pieces (h+e)/2 and (h−e)/2 lie between zero and h. Hence d(e)≤2M||h|| for a normality constant M of C. Taking the infimum over a and b gives

    d(F_i(z)−F_i(w))≤2MB d(z−w).

On JX, F_i(Jx) tends in d to J|x|, by strong P_iJ convergence, continuity of lattice modulus on X, and boundedness of J into E. The uniform Lipschitz bound and d-density of JX in D imply that F_i(z) is Cauchy for every z∈D. As each value lies in JX and D is complete, the limit m belongs to D.

For each i, ±JP_i z≤F_i(z). For any u in Z with u≥±z, positivity gives F_i(z)≤JP_i u. Taking limits in Z, using closedness of C, gives ±z≤m≤u. Thus m is the least upper bound in Z, not merely within D. In particular J preserves moduli of its image elements for the ambient order, with no density requirement on E. The identity z∨w=(z+w+|z−w|)/2 yields the lattice operations on D.

An explicit equivalent lattice norm on D is

    q(z)=inf{||h||: h∈C∩D, −h≤z≤h}.

It is subadditive by addition of order bounds, absolutely homogeneous, and monotone in the lattice modulus because the admissible h are exactly those dominating |z|. For each such h we have d(z)≤2M||h||. Conversely, taking w=0 in the Lipschitz bound and passing to the limit gives q(z)≤||m||≤d(m)≤2MB d(z). This proves equivalence and completeness. Finally, if C generates Z, the Klee–Andô decomposition theorem makes d equivalent to ||·||. Then JR_n→I_Z strongly implies d-density of JX in Z, hence D=Z.

## Literature and limitations

[Theorem 2.8 and Remark 2.7](https://arxiv.org/html/2404.02116v4#S2) use the same ordered comparison for approximating moduli, with order continuity or reflexivity providing compactness in the relevant parts. The different step here is the uniform bound in d combined with density and convexification of the reverse limit. [Andô's decomposition theorem](https://msp.org/pjm/1962/12-4/pjm-v12-n4-p01-s.pdf) is used only for generating cones. [Related admissibility paper, Theorem 2.5 and Example 2.11](https://arxiv.org/html/2404.01275v3#S2) treats a face property, which is stronger than the image modulus statement and is not claimed here. Targeted searches did not locate the exact scope above. This is not a priority certification. No Lean certificate is claimed.

The counterexample already delivered is a generating-cone target, so no replacement of its positive J and R_n can make both limits hold on that same target. In the nongenerating case, ambient density of JX follows from the forward limit but does not itself give d-density of JX in E.
