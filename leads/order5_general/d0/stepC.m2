-- step C of PREREG2.md: arcs along the excess direction at a D = 0 point. MOD p. AI-written (agent O5D), unreviewed.
-- usage (repo root): M2 --script leads/order5_general/d0/stepC.m2 MODE p seed N lam1 lam2 ...   (resumable)
-- T_1 = tau(lambda) + w0 + k_1: tau(lambda) the excess vector normalised in a fixed coordinate complement of T V
-- (as in ../ts_arc.m2), w0 random in T V (fixed per point), k_1 in T V chosen by the solver (o5arc2.m2).
-- Output line per lambda: status, order, then for the fit: Lfix.K_n (Lfix = the lambda-independent functionals
-- annihilating im L1 + im L2) and a basis of the coefficient vectors c with (c Lfix) VK_n = 0.
args = drop(scriptCommandLine, 1); MODE = args#0; p = value args#1; sd = value args#2; NN = value args#3; lamStrs = drop(args, 4);
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/d0/d0point.m2"; load "leads/order5_general/o5engine.m2"; load "leads/order5_general/o5arc.m2";
load "leads/order5_general/d0/o5arc2.m2";
o5InitBases QsSel; Ls = o5Lmats();
pr = s -> (<< s << endl << flush);
TV = lker(Ls#0 || Ls#1); T1FREE = TV; o5SetJoint Ls;
Lfix = leftKer(Ls#0 | Ls#1);
Ccols = {}; cur = TV;
for j from 0 to 219 do (e := map(kk^220, kk^1, (i, c) -> if i == j then 1_kk else 0_kk); if rank(cur | e) > rank cur then (Ccols = append(Ccols, j); cur = cur | e));
EC = map(kk^220, kk^(#Ccols), (i, c) -> if i == Ccols#c then 1_kk else 0_kk);
setRandomSeed(1000 + sd);
w0 = if MODE == "fermat" then 0_S else toPoly3(TV * random(kk^(numcols TV), kk^1));
pr("POINT " | MODE | " p=" | toString p | " seed=" | toString sd | " N=" | toString NN | " #Lfix=" | toString numrows Lfix);
outF = "leads/order5_general/d0/stepC_" | MODE | "_p" | toString p | "_s" | toString sd | "_N" | toString NN | ".out";
done = if fileExists outF then apply(select(lines get outF, l -> #l > 0), l -> first separate(" => ", l)) else {};
for ls in lamStrs do (
    if member(ls, done) then (pr("skip " | ls); continue);
    lam := promote(value ls, kk); L := Ls#0 + lam * Ls#1;
    kc := lker(L * EC);
    if numcols kc != 1 then (pr("lambda=" | ls | ": excess direction not unique (" | toString numcols kc | ")"); continue);
    tau := toPoly3(EC * kc);
    t0 := cpuTime();
    res := o5RunArc2(lam, Ls, tau + w0, NN);
    scan(res#"log", u -> pr("  [" | ls | "] " | u));
    n := res#"order";
    fv := if res#"status" == "obstructed" then flatten entries(Lfix * res#"Ks"#n) else {};
    ann := if res#"status" == "obstructed" then entries leftKer(Lfix * (res#"VK" | L)) else {};
    nf := if res#?"LamP" then numrows res#"LamP" else 0;
    line := ls | " => " | toExternalString {res#"status", n, nf, fv, ann, if res#"status" == "obstructed" then rank res#"value" else 0};
    (openOutAppend outF) << line << endl << close;
    pr("lambda=" | ls | ": status " | res#"status" | ", order " | toString n | ", #functionals mod variations " | toString nf | "   cpu " | toString(cpuTime() - t0)));
pr "STEPC DONE";
