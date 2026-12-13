-- blind check 31: own first-order computation (Jacobian ring, Villaflor-type class polynomials)
needsPackage("HodgeLociCI", FileName => "/home/claude/HodgeLociCI/M2/HodgeLociCI.m2");
runOne = (sd, kk) -> (
  D := randomCyclePair(6, {1}, {1}, {3}, Seed => sd, CoefficientRing => kk);
  S := D#"ring"; f := D#"f"#0; h := D#"h"#0; p := D#"p"#0; s := D#"s"#0; M := (D#"M")_(0,0);
  F := D#"F"; g := M*h; q := M*f;
  << "== seed " << sd << " field " << toString kk << endl;
  << "F == f M h + p s: " << (F == f*M*h + p*s) << ", deg M = " << first degree M << endl;
  B6 := basis(6, S); n6 := numColumns B6;
  -- T V_Z own
  sp := (I, e) -> (if e < 0 then 0 else numColumns mingens image (gens I * 0 | 0) ); -- unused
  dimDeg := (L, e) -> numColumns basis(e, module ideal L);
  dTVZ := dimDeg({f*M, h*M, f*h, p, s}, 6);
  << "dim S_6 = " << n6 << ", dim (fM,hM,fh,p,s)_6 = " << dTVZ << ", codim = " << n6 - dTVZ << endl;
  dCont := dimDeg({f*h, p}, 6);
  << "dim (fh,p)_6 (sextics containing Y1 u Y2) = " << dCont << endl;
  -- parametrisation differential: (f',h',M',p',s') -> f'Mh+fM'h+fMh'+p's+ps' ; same span by construction; compute rank directly
  par := flatten entries basis(1,S) / (u -> u*M*h) | flatten entries basis(1,S) / (u -> f*M*u)
       | flatten entries basis(4,S) / (u -> f*u*h) | flatten entries basis(3,S) / (u -> u*s) | flatten entries basis(3,S)/(u -> p*u);
  cm := (L) -> sub(last coefficients(matrix{L}, Monomials => B6), kk);
  << "rank of differential of (f,h,M,p,s) -> fMh+ps: " << rank cm par << endl;
  J := ideal jacobian matrix{{F}};
  GJ := gb J;
  << "Hilbert function of R=S/J at 2,8,14,16,17: " << apply({2,8,14,16,17}, e -> hilbertFunction(e, S/J)) << endl;
  c1 := det jacobian matrix{{f, p, g, s}};
  c2 := det jacobian matrix{{h, p, q, s}};
  cW := det jacobian matrix{{p, f*h, s, M}};
  B14 := basis(14, S);
  nf14 := (L) -> sub(last coefficients(matrix{L} % GJ, Monomials => B14), kk);
  Ls := flatten entries B6;
  spanL := (L, e) -> flatten apply(L, u -> apply(flatten entries basis(e - first degree u, S), m -> m*u));
  TV := spanL({f*M,h*M,f*h,p,s}, 6);
  -- excess N for E' = A_2, A = S/(f,h,p,s); G_lambda(N) per package formula from N M = H1 + H2
  -- (computed only to compare with my kernel): H1 in (f,p,s), H2 in (h)
  Nb := flatten entries super basis(2, S/ideal(f,h,p,s));
  Nb = apply(Nb, u -> lift(u, S));
  res := new MutableHashTable;
  for lam in {2, -2, 5/3, 3, 1, -1} do (
     cl := c1 + (lam_kk)*c2;
     A := nf14 apply(Ls, u -> u*cl);
     rk := rank A;
     KA := gens ker A;  -- kernel in coordinates of B6
     ATV := nf14 apply(TV, u -> u*cl);
     tvIn := (ATV == 0);
     -- G_lambda(N): N M = a*f + b*p + c*s + e*h ; get decomposition via lifting
     Gs := apply(Nb, N -> (
         I1 := ideal(f, p, s, h);
         co := (matrix{{N*M}} // gens I1);  -- coefficients
         H1 := f*co_(0,0) + p*co_(1,0) + s*co_(2,0); H2 := h*co_(3,0);
         H2 + (1/(lam_kk))*H1));  -- lambda0 = 1
     AG := nf14 apply(Gs, u -> u*cl);
     NMin := nf14 apply(Nb, N -> N*M*cl);
     W := cm(TV | apply(Gs, u -> sub(u,S)));
     << "lambda = " << lam << ": rank L = " << rk << ", dim ker = " << n6 - rk << ", TVZ in ker: " << tvIn
        << ", G_lambda(N) in ker: " << (AG == 0) << ", N*M in ker: " << (NMin == 0)
        << ", dim(TVZ + G_lambda(E')) = " << rank W << endl;
     );
  -- lambda = 1 check vs CI (2,3) locus (p, s, fh, M)_6
  dCI := dimDeg({p, s, f*h, M}, 6);
  TCI := spanL({p,s,f*h,M}, 6);
  ACI := nf14 apply(TCI, u -> u*(c1+c2));
  << "ker L_1 == (p,s,fh,M)_6: " << (rank cm(TCI) == n6 - rank nf14 apply(Ls,u->u*(c1+c2))) << endl;
  AW := nf14 apply(Ls, u -> u*cW);
  << "dim (p,s,fh,M)_6 = " << dCI << " (codim " << n6-dCI << "); contained in ker L_1: " << (ACI == 0)
     << "; ker of cW-map dim " << n6 - rank AW << endl;
  -- c1, c2 independence in R_8
  B8 := basis(8,S); nf8 := L -> sub(last coefficients(matrix{L} % GJ, Monomials => B8), kk);
  << "rank of {c1,c2,cW} in R_8: " << rank nf8 {c1,c2,cW} << ", rank{c1+c2, cW}: " << rank nf8 {c1+c2,cW} << ", rank {c1-c2,cW}: " << rank nf8 {c1-c2,cW} << endl;
  -- package data
  ex := excessFromData D;
  << "package: eTau = " << ex#"eTau" << ", codimVZ = " << ex#"codimVZ" << ", codimNLAtLambda0 = " << ex#"codimNLAtLambda0" << endl;
  for lam in {2, -2, 5/3, 3} do (
     so := secondOrderObstruction(D, lam);
     Qs := so#"quadrics";
     myRanks := apply(Qs, Q -> rank sub(jacobian jacobian matrix{{Q}}, coefficientRing ring Q));
     << "package lambda=" << lam << ": verdict " << so#"verdict" << ", excess " << so#"excess" << ", dimK " << so#"dimK"
        << ", rankOfQuadrics " << so#"rankOfQuadrics" << ", #quadrics " << #Qs << ", my Hessian ranks " << myRanks << endl;
     if lam == 2 then (
        << "  quadric: " << toString Qs << endl;
        -- test discriminant interpretation: Q(l^2) for random linear l, in the basis excessDirections mod (f,h)
        Ed := apply(so#"excessDirections", u -> lift(u, S));
        A2 := S/ideal(f,h); B2 := basis(2, A2);
        co := L -> sub(last coefficients(sub(matrix{L}, A2), Monomials => B2), kk);
        CE := co Ed;
        vals := apply(5, i -> ( l := random(1,S); v := (inverse CE) * co({l^2});
             Q := first Qs; R := ring Q; sub(Q, matrix{apply(numgens R, j -> sub(v_(j,0), R))})));
        << "  Q(l^2) for 5 random linear l: " << toString vals << endl;
        );
     );
  );
runOne(1, ZZ/32003);
runOne(2, ZZ/32003);
runOne(1, ZZ/10007);
