-- symmetry sigma of the Fermat eightfold exchanging P1 and P2 at X1 (exact)
p = 0;
load "/home/claude/agent_exp/engine.m2";
piL = {0, 5, 4, 3, 2, 1, 6, 7, 9, 8}; cs = {0, 2, 1, 0, 2, 1, 0, 0, 0, 2};
w3 = z^2;
-- points: y_{pi(i)} = w3^{cs_i} x_i. Pull-back of a polynomial g (on y-space) : (sigma^* g)(x) = g(M x)
Mx = apply(10, j -> (i := position(piL, a -> a == j); w3^(cs#i) * x_i));   -- y_j as a function of x
sigStar = map(S, S, Mx);      -- g |-> g(Mx)
-- inverse: x_i = w3^(-cs_i) y_{pi(i)}
Minv = apply(10, i -> w3^(-(cs#i)) * x_(piL#i));
sigInvStar = map(S, S, Minv); -- g |-> g(M^{-1} y)
I1 = fermatLinearSpaceIdeal(S, P1sp); I2 = fermatLinearSpaceIdeal(S, X1sp);
F0 = sum(10, i -> x_i^3);
print("Fermat invariant:", sigInvStar F0 == F0);
-- image of plane P under M is the zero set of sigInvStar(I(P))
print("M(P1) = P2:", sigInvStar I1 == I2, "  M(P2) = P1:", sigInvStar I2 == I1);
print("M^2 on x:", apply(10, i -> sigInvStar sigInvStar x_i));
-- functional equation check at lambda = 2 (and 3): arc T at lambda, sigma-arc at 1/lambda
Bc = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 15, 17, 20, 22, 24, 26, 28, 31, 33, 35, 39, 40, 41, 44};
LamB = sub(value get "/home/claude/agent_exp/out/an_p0.txt", K);
L1 = fermatFirstOrderMatrix PP1; L2 = fermatFirstOrderMatrix PP2;
TV = fmKernel(L1 || L2);
-- action on forms: Q |-> sigStar Q = Q(Mx) (a scalar times a squarefree quadric)
for lam in {2_K, 3_K} do (
  D := setupLam(lam); D#"Bcols" = Bc;
  r := analyze(D, D#"tau" + kap, false);
  T := r#"T";
  Ds := setupLam(1/lam); Ds#"Bcols" = Bc;
  Ts := apply(T, sigInvStar);
  -- decomposition of sigma T_1 in ker L(1/lam) = <tau(1/lam)> + TV
  A := vec(Ds#"tau") | TV;
  co := fmSolve(A, vec(Ts#0));
  cc := co_(0,0);
  print("lam", toString lam, "sigma T_1 in ker L(1/lam):", zeroQ((Ds#"L") * vec(Ts#0)), " coefficient c of tau(1/lam):", cc);
  -- c-vectors: compare c'_n[Q] (class delta_{1/lam}, arc sigma T) with c_n[sigStar Q] (class delta_lam, arc T)
  for n from 1 to 5 do (
    En := arcE(D, T, n); Ens := arcE(Ds, Ts, n);
    cn := cvec(D, En); cns := cvec(Ds, Ens);
    -- transformed: for each form Q_i, sigStar Q_i = s_i * Q_{j(i)}
    tr := apply(45, i -> (g := sigStar(forms#i); mm := leadMonomial g; j := position(forms, q -> q == mm); (j, leadCoefficient g)));
    rat := unique select(apply(45, i -> if cns_(i,0) == 0 and cn_((tr#i)#0, 0) == 0 then null else if cn_((tr#i)#0,0) == 0 then "inf" else cns_(i,0) / ((tr#i)#1 * cn_((tr#i)#0, 0))), a -> a =!= null);
    print("  order", n, "ratios c'_n[Q] / c_n[sigma^*Q]:", rat));
  -- obstruction of the sigma-arc at 1/lam directly
  rs := analyze(Ds, Ts#0, false);
  print("  sigma-arc at 1/lam: solvable4", rs#"order4solvable", "values", flatten entries(LamB * rs#"c5"));
  print("  kappa-arc at lam: values", flatten entries(LamB * r#"c5")));
