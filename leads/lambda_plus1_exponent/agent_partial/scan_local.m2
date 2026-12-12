-- usage: M2 --script scan.m2 <label> <p> <lam1> <lam2> ...   (lam as M2 expressions in z, e.g. 1/2, -3, z)
-- writes out/<label>_p<p>.txt lines:  lam => {values of the 19 invariant functionals on c_5, checks}
-- resumable: skips lam already present.
cl = scriptCommandLine;
label = cl#1; p = value cl#2; lamStrs = drop(cl, 3);
load "/home/claude/HodgeLociCI/leads/lambda_plus1_exponent/agent_partial/engine_local.m2";
Bc = {0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 11, 13, 15, 17, 20, 22, 24, 26, 28, 31, 33, 35, 39, 40, 41, 44};
L1 = fermatFirstOrderMatrix PP1; L2 = fermatFirstOrderMatrix PP2;
Lfix = fmLeftKernel(L1 | L2);
-- invariant functionals: fixed once from kappa at lambda = 2 (file), see test2; recomputed here
anFile = "/home/claude/HodgeLociCI/leads/lambda_plus1_exponent/agent_partial/out/an_p" | toString p | ".txt";
if not fileExists anFile then (D0 := setupLam(2_K); D0#"Bcols" = Bc; r0 := analyze(D0, D0#"tau" + kap, false); an0 := fmLeftKernel(Lfix * (r0#"dc4" | r0#"dc5N")); anFile << toExternalString(an0 * Lfix) << close);
LamB = sub(value get anFile, K);
-- direction w
KU = sub(value get ("/home/claude/HodgeLociCI/leads/lambda_plus1_exponent/agent_partial/keru_" | toString 0 | ".txt"), K);
dg = apply(mons, m -> degree(x_6, m) + degree(x_7, m));
setRandomSeed 12345;
rnd = n -> matrix(K, apply(n, i -> {(random(-5,5))_K}));
gradeSub = g -> KU * fmKernel(KU^(positions(dg, a -> a != g)));
w = (if label == "kappa" then kap
    else if label == "wA" then x_0*x_6*x_8 + (1-z)*x_1*x_7*x_8 + (1-z)*x_2*x_7*x_8 - x_3*x_7*x_8 - x_4*x_7*x_8 + z*x_5*x_7*x_8
    else if label == "wB" then x_0*x_1*x_6 + z*x_3*x_4*x_7 - z*x_2*x_5*x_7
    else if label == "wC" then x_0*x_6*x_7
    else if label == "kapA" then kap + x_0*x_6*x_8 + (1-z)*x_1*x_7*x_8 + (1-z)*x_2*x_7*x_8 - x_3*x_7*x_8 - x_4*x_7*x_8 + z*x_5*x_7*x_8
    else if label == "gen1" then (B := gradeSub 1; vpoly(B * rnd numcols B))
    else if label == "gen0" then (B := gradeSub 0; vpoly(B * rnd numcols B))
    else if label == "genall" then vpoly(KU * rnd numcols KU)
    else error "unknown label");
outFile = "/home/claude/HodgeLociCI/leads/lambda_plus1_exponent/agent_partial/out/" | label | "_p" | toString p | ".txt";
done = if fileExists outFile then apply(select(lines get outFile, l -> #l > 0), l -> first separate(" => ", l)) else {};
for ls in lamStrs do (
    if member(ls, done) then (print("skip " | ls); continue);
    lam := (value ls) + 0_K;
    t0 := cpuTime();
    D := setupLam(lam); D#"Bcols" = Bc;
    r := analyze(D, D#"tau" + w, false);
    chk := {r#"order2OnKernel", r#"y2zero", r#"y3zero", r#"rankM", r#"order4solvable"};
    vals := if r#"order4solvable" then (
        inv := zeroQ(LamB * (r#"dc4" | r#"dc5N"));
        chk = chk | {r#"y4zero", r#"rankV", inv};
        flatten entries(LamB * r#"c5")) else {};
    (openOutAppend outFile) << ls << " => " << toExternalString({chk, vals}) << endl << close;
    print(ls, chk, cpuTime() - t0));
