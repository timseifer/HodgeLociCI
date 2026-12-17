-- Decide whether the o5arc2 "ok through order 5" at X1, lambda given (default 2), is a real order-5 arc or a solver bug.
-- AI-written (agent O5D, 17 Dec 2026), unreviewed. MOD p.
-- usage (repo root): M2 --script leads/order5_general/d0/x1_verify.m2 p lam [ci]   (ci = also run ciPeriodSeries)
-- (0) o5arc2 with T1FREE empty must reproduce the old o5arc obstruction (consistency of the extension).
-- (1) o5arc2 with T1FREE = T V: write out T_1..T_5 (T_5 solved from L T_5 = K_5) to a file.
-- (2) degeneracy: change of T_1 (in T V? zero?), excess component kept, per-cycle first-order values,
--     certificate functional on the arc, order-3 term of the fixed-T_1 problem.
-- (3) independent check: ciPeriodSeries (leads/ci_periods/ciPeriods.m2) of the delta combination [P1] + lam [P2]
--     along the whole truncated arc, orders 1..5; also per cycle.
args = drop(scriptCommandLine, 1); MODE = "fermat"; p = value args#0; sd = 0; lamS = args#1; doCI = #args > 2;
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/o5point.m2"; load "leads/order5_general/o5engine.m2"; load "leads/order5_general/o5arc.m2";
load "leads/order5_general/d0/o5arc2.m2"; load "leads/ci_periods/ciPeriods.m2";
o5InitBases QsSel; Ls = o5Lmats(); TV = lker(Ls#0 || Ls#1); o5SetJoint Ls;
pr = s -> (<< s << endl << flush);
kap = (z-1)*(S_0*S_3*S_6 + S_0*S_4*S_6) + S_1*S_3*S_6 + S_1*S_4*S_6;
tmons = {S_0*S_1*S_8, S_0*S_2*S_8, S_0*S_3*S_8, S_0*S_4*S_8, S_1*S_3*S_8, S_2*S_4*S_8};
Dc = fermatReadCertificate(HodgeLociCI#"auxiliary files" | "data/x1_lam2_obstruction.txt", Prime => p);
Sc = Dc#"ring"; toS = map(S, Sc, gens S);
fun = first Dc#"functionals";
LamC = matrix{apply(QsSel, Q -> (r := select(fun#0, u -> toS(u#0) == Q); if #r == 0 then 0_kk else promote(lift((first r)#1, ZZ), kk)))};
lam = promote(value lamS, kk); L = Ls#0 + lam * Ls#1;
kt = lker(L * (transpose matrix apply(tmons, m -> flatten entries toVec3 m)));
tau = sum(6, i -> (kt_(i,0) / kt_(5,0)) * tmons#i);
T1c = -(tau + kap);
pr("X1 p=" | toString p | " lambda=" | lamS | "; T1 = certificate-type T_1; T1 in TV: " | toString(rank(TV | toVec3 T1c) == numcols TV));
-- (0)
T1FREE = map(kk^220, kk^0, 0);
r0 = o5RunArc2(lam, Ls, T1c, 5);
pr("(0) o5arc2 with T_1 FIXED: status " | r0#"status" | ", order " | toString r0#"order"
   | (if r0#"status" == "obstructed" then ", LamC.K_5 = " | toString((LamC * r0#"Ks"#5)_(0,0)) | ", LamC annihilates VK: " | toString isZeroM(LamC * r0#"VK") else ""));
-- (1)
T1FREE = TV;
r1 = o5RunArc2(lam, Ls, T1c, 5);
scan(r1#"log", s -> pr("    " | s));
pr("(1) o5arc2 with T V part of T_1 free: status " | r1#"status" | ", order " | toString r1#"order");
if r1#"status" != "ok" then (pr "not ok: nothing to verify"; exit 0);
SD = o5SolveSetup L; Lam = leftKer L;
Ts = r1#"Ts"; Ks = r1#"Ks";
pr("    Lam.K_n zero for n = 2..5: " | toString apply(toList(2..5), n -> isZeroM(Lam * Ks#n)));
T5 = toPoly3 o5Solve(SD, Ks#5);
arc = Ts | {T5};
pr("    #terms of T_1..T_5: " | toString apply(arc, t -> #terms t));
fout = "leads/order5_general/d0/x1_arc_p" | toString p | "_lam" | replace("/", "_", lamS) | ".txt";
fout << "-- arc found by o5arc2 at X1 (MOD " << p << "), lambda = " << lamS << "; H = sum eps^i T_i, F = F0 + H" << endl;
scan(5, i -> fout << "T_" << i+1 << " = " << toString(arc#i) << endl); fout << close;
pr("    arc written to " | fout);
-- (2)
dT1 = arc#0 - T1c;
pr("(2) T_1 changed: " | toString(dT1 != 0) | "; change lies in T V: " | toString(rank(TV | toVec3 dT1) == numcols TV)
   | "; new T_1 in T V (escaped the excess?): " | toString(rank(TV | toVec3(arc#0)) == numcols TV));
pr("    L_lambda T_1 = 0: " | toString isZeroM(L * toVec3(arc#0)) | "; L1 T_1 zero: " | toString isZeroM(Ls#0 * toVec3(arc#0)) | ", L2 T_1 zero: " | toString isZeroM(Ls#1 * toVec3(arc#0)));
pr("    L1 T_1 equals L1 T1c (same excess component): " | toString(Ls#0 * toVec3(arc#0) == Ls#0 * toVec3 T1c));
-- fixed-T_1 problem with the new T_1 only (T_1 no longer free): does the old solver obstruct?
T1FREE = map(kk^220, kk^0, 0);
r2 = o5RunArc2(lam, Ls, arc#0, 5);
pr("    old-type solver (T_1 fixed) from the NEW T_1: status " | r2#"status" | ", order " | toString r2#"order");
(Kc5, Mc5) = o5Pieces(arc, {5}, {});
pr("    LamC . K_5 on the found arc: " | toString((LamC * o5Comb(lam, Kc5, 5))_(0,0)));
-- (3)
if doCI then (
    t0 := cpuTime();
    cyc := apply(2, i -> ((CYC#i)#0, (CYC#i)#1, {1_kk, lam}#i));
    ser := ciPeriodSeries(ciRdelta cyc, QsSel, arc, 5);
    pr("(3) ciPeriodSeries of [P1] + lambda [P2] along the arc, orders 1..5, all 45 functions zero: "
        | toString apply(5, n -> all(ser, l -> l#n == 0)) | "  [cpu " | toString(cpuTime() - t0) | "]");
    for ci from 0 to 1 do (
        s1 := ciPeriodSeries(ciRdelta {((CYC#ci)#0, (CYC#ci)#1, 1_kk)}, QsSel, arc, 2);
        pr("    cycle " | toString(ci+1) | " alone, orders 1..2, #nonzero functions: " | toString apply(2, n -> #select(s1, l -> l#n != 0))));
    );
pr "X1_VERIFY DONE";
