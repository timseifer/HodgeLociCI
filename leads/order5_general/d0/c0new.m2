-- control c0 of PREREG2.md: ../c0_fermat.m2 (agent O5G) run with the extended solver o5RunArc2 (T V part of T_1 free). O5D.
-- usage: M2 --script leads/order5_general/c0_fermat.m2 p lam1 lam2 ...   (resumable: one output line per lambda)
args = drop(scriptCommandLine, 1); MODE = "fermat"; p = value args#0; sd = 0; lamStrs = drop(args, 1);
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/o5point.m2"; load "leads/order5_general/o5engine.m2"; load "leads/order5_general/o5arc.m2"; load "leads/order5_general/d0/o5arc2.m2";
o5InitBases QsSel; Ls = o5Lmats(); T1FREE = lker(Ls#0 || Ls#1); o5SetJoint Ls;
pr = s -> (<< s << endl << flush);
-- monomials of S, defined before the certificate reader assigns x_i to its own ring
kap = (z-1)*(S_0*S_3*S_6 + S_0*S_4*S_6) + S_1*S_3*S_6 + S_1*S_4*S_6;
tmons = {S_0*S_1*S_8, S_0*S_2*S_8, S_0*S_3*S_8, S_0*S_4*S_8, S_1*S_3*S_8, S_2*S_4*S_8};
Dc = fermatReadCertificate(HodgeLociCI#"auxiliary files" | "data/x1_lam2_obstruction.txt", Prime => p);
Sc = Dc#"ring"; toS = map(S, Sc, gens S);
assert(Dc#"lambda" == 2);
fun = first Dc#"functionals";
LamC = matrix{apply(QsSel, Q -> (r := select(fun#0, u -> toS(u#0) == Q); if #r == 0 then 0_kk else promote(lift((first r)#1, ZZ), kk)))};
pr("certificate functional value Lambda.c_5 = " | toString(fun#1));
pr("LamC annihilates L1, L2: " | toString(isZeroM(LamC * Ls#0)) | ", " | toString(isZeroM(LamC * Ls#1)));
-- (A) engine on the certificate's own arc, H = -T
TsC = apply(Dc#"arc", t -> - toS t);
lam2 = 2_kk; L2m = Ls#0 + lam2 * Ls#1;
(Kc, Mc) = o5Pieces(TsC, {2,3,4,5}, {});
cv = n -> o5Comb(lam2, Kc, n) - (if n <= #TsC then L2m * toVec3(TsC#(n-1)) else 0);
pr("certificate arc: c_2..c_4 zero: " | toString apply({2,3,4}, n -> isZeroM cv n));
certH = Dc#"obstructionCoefficients";
cert5 = matrix transpose {apply(QsSel, Q -> (k := select(keys certH, u -> toS u == Q); if #k == 0 then 0_kk else promote(lift(certH#(first k), ZZ), kk)))};
c5 = cv 5; nz = select(45, i -> c5_(i,0) != 0);
const = cert5_(first nz, 0) / c5_(first nz, 0);
pr("certificate arc: c_5 proportional to certificate c_5: " | toString(cert5 == const * c5) | ", constant " | toString const | ", nonzero entries " | toString(#nz));
pr("certificate arc: LamC.c_5(engine) * constant = " | toString(const * (LamC * c5)_(0,0)) | " (certificate value " | toString(fun#1) | ")");
-- (B) solver: T_1 = -(tau_*(lam) + kappa), tau_* normalised by coefficient 1 at x2x4x8
outF = "leads/order5_general/d0/c0new_fermat_p" | toString p | ".out";
done = if fileExists outF then apply(select(lines get outF, l -> #l > 0), l -> first separate(" => ", l)) else {};
for ls in lamStrs do (
    if member(ls, done) then (pr("skip " | ls); continue);
    lam := promote(value ls, kk);
    L := Ls#0 + lam * Ls#1;
    Lt := L * (transpose matrix apply(tmons, m -> flatten entries toVec3 m));
    kt := lker Lt;
    if numcols kt != 1 then (pr("lambda " | ls | ": tau_* not unique, dim " | toString numcols kt); continue);
    tau := sum(6, i -> (kt_(i,0) / kt_(5,0)) * tmons#i);
    if ls == "2" then pr("tau_*(2) + kappa equals certificate T_1: " | toString(tau + kap == - TsC#0));
    t0 := cpuTime();
    res := o5RunArc2(lam, Ls, -(tau + kap), 5);
    scan(res#"log", s -> pr("  [" | ls | "] " | s));
    val := (LamC * res#"Ks"#5)_(0,0);
    inv := if res#"status" == "obstructed" then isZeroM(LamC * res#"VK") else "n/a";
    nf := if res#?"LamP" then numrows res#"LamP" else 0;
    line := ls | " => " | toExternalString {res#"status", res#"order", val, inv, nf};
    (openOutAppend outF) << line << endl << close;
    pr(line | "   cpu " | toString(cpuTime() - t0)));
pr "C0 DONE";
