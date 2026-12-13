# Blind check 31 -- PREREG (written before any computation)

Independent checker (Claude, for Timothy Seifert). AI-written, unreviewed. Standard: MOD p at random instances.
Forbidden and not opened: leads/local_hodge_locus/c1_dimension.m2 and its outputs.

Claim under check: leads/local_hodge_locus/PREREG.md addendum, type (6;1;1;3): dim S_6 = 84, dim T V_Z = 72
(codim 12), rank L_lambda = 9, ker L = T V_Z + 3, dim K = 1, quadric rank 3, at lambda in {2,-2,5/3,3};
at lambda_0 = 1 expected codim 9 smooth. ARG: codim <= 10 < 12, Morse lemma with parameters -> V_Z x cone over conic.

Plan (own code, Macaulay2 1.22, ZZ/32003 plus one other prime):
1. Data from randomCyclePair(6,{1},{1},{3}, Seed=>1,2) (only to get f,h,p,M,s,F; check F = f M h + p s).
2. T V_Z: my own computation. (i) the ideal (fM,hM,fh,p,s)_6 dimension; (ii) independently the tangent space of the
   incidence {(F; f,h,p,M,s)} image, i.e. span of f'Mh + fM'h + fMh' + p's + ps' -- same as (i) by Leibniz;
   compare with dimension of the configuration space count (dim of parameter family minus fibre).
3. First-order map, my own: Grothendieck residue functional on the Jacobian ring. For a complete-intersection
   curve Y=V(a1,a2) on X, the class pairing of P*T (deg 8 = top degree sigma = 4(d-2)=16? check) is computed via
   Carlson-Griffiths: <P T, [Y]> proportional to Res_{(a1,a2,b1,b2)} where F = a1 b1 + a2 b2 ... I will implement
   the residue as the Grothendieck residue of P*T*det(...) wrt the regular sequence (f, Mh, p, s) using a
   transformation-law/normal-form approach (socle of the CI ring C[x]/(f,Mh,p,s), degrees 1+1? etc.). Details fixed
   in scripts; sanity: T V_Z in ker L, and kernel at lambda_0 vs generic lambda; compare kernel with the package
   excess data (e_tau).
   Pass criterion for my functional: T V_Z subset ker L_lambda for all lambda and functional nonzero on J_6 dual.
4. Second order: use package secondOrderObstruction for dimK, quadric and its rank; I also compute the quadric rank
   myself from the returned quadrics (Hessian rank).
5. Assess ARG items (a)-(e) in REPORT.md.
Outcomes recorded as numbers vs. claim; any mismatch reported as such.
