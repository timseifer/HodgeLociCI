# Blind check 28 -- pre-registration (written before any computation)

AI-written (Claude), unreviewed. Independent of leads/third_order/* (only ../PREREG.md read, for the statements)
and of the package functions residueFunctional / grothendieckResidue. All residue code here is new, in Singular 4.3.2.

## Own residue code (res28.lib)
For a homogeneous regular sequence g_1..g_n in n variables over ZZ/p, socle degree sigma = sum deg g_i - n:
Res[P/g] := (prod deg g_i) * c(P)/c(det Jac g), c(.) = coefficient of the unique standard monomial of degree sigma
in the fully reduced normal form modulo a reduced Groebner basis (dp order). Res = 0 on other degrees.
This is the Grothendieck residue normalised by Res[Jac/g] = dim S/(g) = prod deg g_i (LIT: Griffiths-Harris ch. 5.1).
Sanity checks run first (N0): Res[x^(a-1)/(x^a)] = 1; Res[x^(a-1)/(c x^a)] = 1/c in one variable; transformation law
Res[P/g] = Res[P det C/(C g)] for random homogeneous C (n = 3, 4); the integration-by-parts identity
Res[d_i A / g^b] = sum_j b_j Res[A d_i g_j / g^(b+e_j)]. If any sanity check fails, the code is wrong; nothing below counts.
Sequence order everywhere: (phi_0^., psi_0^., phi_1^., psi_1^., ...) (interleaved). Both claims are invariant under a
consistent reordering (global sign).

## B1 test
R_(m+1)(sum A_i dF/dx_i) vs R_m(sum dA_i/dx_i), k = 1,2,3, d = 3,4, m = 0..3 (4 where cheap), p = 32003, 31991,
random F; A dense random when the degree space is small, otherwise random sparse (monomial basis elements suffice by
linearity). Negative controls: (c1) weight prod a_nu! replaced by 1 in both R's; (c2) drop one term from R_(m+1).
Outcomes: all equal and controls fail generically -> B1 CONFIRMED (MOD p) at the tested instances. Any genuine
inequality (with sanity checks passing) -> NOT CONFIRMED, record the instance. Controls equal too -> the test does not
discriminate; no conclusion from that case.

## B2 test
Taylor coefficients of r(e) = Res[P/(phi_nu + e a_nu, psi_nu + e b_nu)] computed by
 M1: Groebner basis in ZZ/p[x, e] of (g + e h, e^3) (global product order), so the quotient is free of rank 1 over
     ZZ/p[e]/(e^3) in degree sigma; solve NF(P) = c(e) NF(Jac_e), r = prod deg * c(e) mod e^3 (direct, all cases);
 M2: residue over the fraction field ZZ/p(e), Taylor-expand num/den (small cases only, cross-check of M1);
 M3: the expansion sum_c (-e)^|c| Res[P h^c / g^(c+1)] (cross-check of M1; this is also the basis of a possible proof).
Compare with -R_1(P G1) and (1/2) R_2(P G1^2) - R_1(P G2); dense and sparse P; controls: drop the 1/2, flip the sign
of R_1(P G2). Outcomes: all agree with controls failing -> CONFIRMED (MOD p) at those instances; e^1 disagree -> bug
or wrong statement (it is the known order); e^2 disagree with e^1 agreeing -> NOT CONFIRMED for the socle formula;
M1 and M2/M3 disagree -> my code has a bug, no conclusion until resolved. I will also count how many predictions are
nonzero (agreement of zeros is weak evidence).

## ARG
I will try to prove B1 by "Res of an exact form = 0" (integration by parts for residues) and B2 by the perturbative
expansion; labels PROVED (AI, unreviewed) only if every step is checked, otherwise ARG.
