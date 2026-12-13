# Blind check 31 -- REPORT (type (6;1;1;3), sextic surfaces)

AI-written (Claude, independent checker for Timothy Seifert), unreviewed. Nothing here bears on the Hodge
conjecture (for surfaces every Hodge class is algebraic). c1_dimension.m2 and its outputs were not opened.
Scripts: check31.m2, hess31.m2, kcheck31.m2; logs in logs/. Instances: package seeds 1, 2 mod 32003; seed 1 mod 10007.

## Own computations (MOD p, all three instances identical)
- F = f M h + p s, deg M = 4. dim S_6 = 84; dim (fM,hM,fh,p,s)_6 = 72; rank of the differential of
  (f,h,M,p,s) -> fMh+ps is 72 (same space by Leibniz); dim (fh,p)_6 = 51 = 84 - (36-3) (sextics through
  Y1 u Y2, consistent with dim V_Z = 21 + 51 = 72 by a parameter count). codim V_Z = 12. [MOD p]
- First-order map, own code: c1 = det Jac(f,p,Mh,s), c2 = det Jac(h,p,Mf,s) (Villaflor-type CI class
  polynomials, LIT), L_lambda(T) = T(c1 + lambda c2) in R_14 = (S/J)_14 (dual to R_2 = S_2 via the socle in degree
  16). For lambda in {2,-2,5/3,3,1,-1}: rank L = 9, dim ker = 75, T V_Z in ker. [MOD p]
- (a) The package's excess vectors G_lambda(N) = H2 + (lambda0/lambda) H1 (N in E' = A_2, dim 3) lie in my ker L
  and T V_Z + G_lambda(E') = ker L (dim 75) for every lambda tested; N*M itself is in ker only at lambda = 1.
  fh (the package's K, dim 1) annihilates the image of L_lambda (fh*c_lambda in J); 10 - 9 = 1, so the package's K
  is the whole cokernel K_lambda. Normalisation: c1 + c2 is proportional in R_8 to the class polynomial of
  W = V(p, fh) = Y1 u Y2 (rank{c1+c2, cW} = 1), so lambda0 = 1 is the CI class [W]. My map agrees with the package. [MOD p]
- Second order: NOT recomputed independently. Package quadric (same for all four lambda, as the "law" predicts):
  my own Hessian of it has rank 3 (det 11706, -12111 mod 32003; 4675 mod 10007), commonZeroLocusDim 1 (a smooth
  conic). [MOD p, package residues]
- (e) lambda = 1: ker L_1 = (p,s,fh,M)_6, dim 75, codim 9, = tangent space of the locus of sextics containing a
  (2,3) complete intersection; that locus lies in NL([W]) and has dim >= 75, so NL([Y1]+[Y2]) is smooth of codim 9 at
  F0 and equals the (2,3)-CI locus there; package verdict ALL SURVIVE. [MOD p + ARG; LIT: CI loci smooth/reduced]

## Assessment of the ARG
- codim <= 10: correct (locus = 10 = h^{2,0} holomorphic equations on a ball in S_6; Krull) [LIT/ARG]. With
  codim V_Z = 12, V_Z is not a component for any lambda -- this part needs only dim V_Z = 72 and irreducibility.
- (b) g in I_{V_Z}^2: legitimate, but the reason should be stated: rank L_v is lower semicontinuous and F0 is
  generic, so rank L_v = 9 for v in V_Z near F0; then the Zariski tangent space of {g=0} in N at v has dim 75 =
  dim N, so dg_v|N = 0, and g|V_Z = 0; V_Z smooth at F0 (generic point). Also needed: the Hessian of g on T N at F0
  is kappa o (second-order term), the correction from the eliminated equations drops because kappa kills im L;
  it descends to E' because g in I^2. Fine.
- (c) Parametrised Morse lemma (holomorphic, g = y^T A(v,y) y with A(F0) invertible): applies. Conclusion
  V_Z x (cone over smooth conic), irreducible, codim 10, singular exactly along V_Z near F0: correct GIVEN the
  package's second-order quadric is right (paper 3 Lemma 2.1 formulas; not independently checked here).
- (d) General version correct but tautological: codim V_Z - e_tau + dim K = rank L + dim K_lambda = number of
  period equations. It needs dim K = full cokernel K_lambda (not the package K when (S) fails) and e_tau = actual
  dim ker L / T V_Z at a smooth generic point of V_Z. Then "dim K < e_tau" is just "codim V_Z > #equations".
- Side observation (weak): Q does not vanish on l^2 (l linear) in the package's E' coordinates, so the conic is
  not the "squares" conic of A_2 = k[L]_2. Geometric identification of the codim-10 branch: OPEN.

Verdict: numbers confirmed (dim 84/72, codim 12, rank 9, ker = T V_Z + 3, dim K = 1, quadric rank 3, lambda=1 codim 9)
MOD p at 3 instances; ARG sound, with the caveats above (second-order quadric relies on the package; char 0 by
genericity, evidence not proof).
