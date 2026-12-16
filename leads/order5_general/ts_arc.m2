-- TS points: solver runs for the table (first obstructed order), control (c1) lambda = 1 and control (c2) a direction
-- in T V. MOD p. AI-written (agent O5G). usage: M2 --script leads/order5_general/ts_arc.m2 MODE p seed N
args = drop(scriptCommandLine, 1); MODE = args#0; p = value args#1; sd = value args#2; NN = value args#3; PARTS = if #args > 4 then args#4 else "c2,table";
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/o5point.m2"; load "leads/order5_general/o5engine.m2"; load "leads/order5_general/o5arc.m2";
o5InitBases QsSel; Ls = o5Lmats();
pr = s -> (<< s << endl << flush);
TV = lker(Ls#0 || Ls#1); TVFREE = TV; o5SetJoint Ls;
Ccols = {}; cur = TV;
for j from 0 to 219 do (e := map(kk^220, kk^1, (i, c) -> if i == j then 1_kk else 0_kk); if rank(cur | e) > rank cur then (Ccols = append(Ccols, j); cur = cur | e));
EC = map(kk^220, kk^(#Ccols), (i, c) -> if i == Ccols#c then 1_kk else 0_kk);
setRandomSeed(1000 + sd);
w0 = toPoly3(TV * random(kk^(numcols TV), kk^1));
pr("POINT " | MODE | " p=" | toString p | " seed=" | toString sd);
-- (c2): T_1 = w0 in T V, lambda = 2 and -1
if match("c2", PARTS) then for lm in {2, -1} do (
    res := o5RunArc(promote(lm, kk), Ls, w0, NN);
    pr("c2 lambda=" | toString lm | " T_1 in TV: status " | res#"status" | " order " | toString res#"order");
    scan(res#"log", s -> pr("    " | s)));
-- table runs: T_1 = tau(lambda) + w0
for lm in (if match("table", PARTS) then {-1, 2, 3, 1/2, -2, 5/3} else {}) | (if match("c1", PARTS) then {1} else {}) do (
    lam := promote(lm, kk); L := Ls#0 + lam * Ls#1;
    kc := lker(L * EC);
    if numcols kc != 1 then (pr("lambda=" | toString lm | ": excess direction not unique (" | toString numcols kc | ")"); continue);
    tau := toPoly3(EC * kc);
    t0 := cpuTime();
    res := o5RunArc(lam, Ls, tau + w0, if lm == 1 then NN else 5);
    s := "lambda=" | toString lm | " T_1 = tau + w0: status " | res#"status" | ", order " | toString res#"order";
    if res#"status" == "obstructed" then s = s | ", obstruction rank " | toString rank res#"value";
    pr(s | "   cpu " | toString(cpuTime() - t0));
    scan(res#"log", u -> pr("    " | u)));
pr "TS_ARC DONE";
