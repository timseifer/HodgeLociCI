-- t0: engine self-check. (1) smoothness, ranks, excess; (2) K_n - L T_n against ciPeriodSeries on a random arc (N=3).
args = drop(scriptCommandLine, 1); MODE = args#0; p = value args#1; sd = value args#2;
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/o5point.m2"; load "leads/order5_general/o5engine.m2"; load "leads/ci_periods/ciPeriods.m2";
t0 = cpuTime();
o5InitBases QsSel;
<< "smooth: " << isSmoothHypersurface F0 << "  (" << cpuTime() - t0 << " s)" << endl;
t0 = cpuTime(); Ls = o5Lmats(); << "L mats " << cpuTime() - t0 << " s; ranks " << rank Ls#0 << ", " << rank Ls#1 << endl;
lam = 2_kk; L = Ls#0 + lam * Ls#1;
TV = lker(Ls#0 || Ls#1);
<< "dim TV " << numcols TV << "  dim ker L_2 " << numcols lker L << endl;
setRandomSeed 99;
Ts = apply(3, i -> random(3, S));
t0 = cpuTime();
(Kc, Mc) = o5Pieces(Ts, {2, 3}, {});
<< "pieces " << cpuTime() - t0 << " s" << endl;
cyc3 = apply(2, i -> ((CYC#i)#0, (CYC#i)#1, {1_kk, lam}#i));
t0 = cpuTime();
ser = ciPeriodSeries(ciRdelta cyc3, QsSel, Ts, 3);
<< "ciPeriodSeries " << cpuTime() - t0 << " s" << endl;
for n from 1 to 3 do (
    Kn := if n == 1 then toList(45 : 0_kk) else Kc#(0, n) + apply(Kc#(1, n), u -> lam * u);
    mine := Kn - flatten entries (L * toVec3(Ts#(n-1)));
    ref := apply(ser, l -> l#(n-1));
    << "order " << n << " agree: " << (mine == ref) << endl);
