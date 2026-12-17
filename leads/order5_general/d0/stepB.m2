-- step B of PREREG2.md (copy of ../step0.m2 with the D = 0 points of d0point.m2). MOD p. AI-written (O5G, O5D).
-- usage: M2 --script leads/order5_general/d0/stepB.m2 MODE p seed
args = drop(scriptCommandLine, 1); MODE = args#0; p = value args#1; sd = value args#2;
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/d0/d0point.m2"; load "leads/order5_general/o5engine.m2";
o5InitBases QsSel;
pr = s -> (<< s << endl << flush);
pr("POINT " | MODE | " p=" | toString p | " seed=" | toString sd | " smooth=" | toString isSmoothHypersurface F0);
Ls = o5Lmats(); L1 = Ls#0; L2 = Ls#1;
TV = lker(L1 || L2);
pr("rank L1 " | toString rank L1 | ", rank L2 " | toString rank L2 | ", dim TV " | toString numcols TV | " (codim " | toString(220 - numcols TV) | ")");
-- fixed complement C of TV: coordinate vectors
Ccols = {}; cur = TV;
for j from 0 to 219 do (e := map(kk^220, kk^1, (i, c) -> if i == j then 1_kk else 0_kk); if rank(cur | e) > rank cur then (Ccols = append(Ccols, j); cur = cur | e));
EC = map(kk^220, kk^(#Ccols), (i, c) -> if i == Ccols#c then 1_kk else 0_kk);
-- check of the variation matrices M_1, M_2 by exact polynomial interpolation in t (random arc)
setRandomSeed 7;
Tr = apply(3, i -> random(3, S)); g = random(3, S);
lamT = 3_kk; comb = (Kc, n) -> Kc#(0, n) + apply(Kc#(1, n), u -> lamT * u);
(Kc0, Mc0) = o5Pieces(Tr, {3, 4}, {1, 2});
M1 = Mc0#(0,1) + lamT * Mc0#(1,1); M2 = Mc0#(0,2) + lamT * Mc0#(1,2);
K3 = t -> (comb(first o5Pieces({Tr#0, Tr#1 + t*g, Tr#2}, {3}, {}), 3));
K4 = t -> (comb(first o5Pieces({Tr#0, Tr#1 + t*g, Tr#2}, {4}, {}), 4));
d3 = K3(1_kk) - K3(0_kk);
v0 = K4(0_kk); v1 = K4(1_kk); vm = K4(-1_kk);
lin4 = apply(#v0, i -> (v1#i - vm#i) / 2);
pr("check M_1 (exact, K_3 affine in T_2): " | toString(d3 == flatten entries(M1 * toVec3 g)));
pr("check M_2 (linear coefficient of K_4 in T_2): " | toString(lin4 == flatten entries(M2 * toVec3 g)));
lamList = {-1, 2, 1, 3, 1/2};
TAU = new MutableHashTable;
for lm in lamList do (
    lam := promote(lm, kk);
    L := L1 + lam * L2;
    G := lker L;
    e := numcols G - numcols TV;
    Lam := leftKer L;
    s := "lambda=" | toString lm | ": rank L " | toString rank L | ", dim ker L " | toString numcols G | ", excess e = " | toString e | ", coker dim " | toString numrows Lam;
    if e == 1 then (
        kc := lker(L * EC);
        tv := EC * kc;
        if not TAU#?"idx" then TAU#"idx" = first select(220, i -> tv_(i,0) != 0);
        if tv_(TAU#"idx", 0) == 0 then error "normalising coordinate vanishes";
        tv = (1 / tv_(TAU#"idx", 0)) * tv;
        tau := toPoly3 tv;
        TAU#lm = tau;
        (Kc, Mc) := o5Pieces({tau}, {2}, {1});
        K2 := matrix transpose {Kc#(0, 2) + apply(Kc#(1, 2), u -> lam * u)};
        M1t := Mc#(0, 1) + lam * Mc#(1, 1);    -- g -> R^delta_1(Q tau g)
        hess := Lam * K2;                        -- (1/2) R_1(Q tau^2) mod im L
        cross := Lam * M1t * TV;                 -- R_1(Q tau w), w in T V, mod im L
        -- T V x T V block on random pairs
        w1 := toPoly3(TV * random(kk^200, kk^1)); w2 := toPoly3(TV * random(kk^200, kk^1));
        (Kw, Mw) := o5Pieces({w1}, {}, {1});
        tvtv := Lam * (Mw#(0, 1) + lam * Mw#(1, 1)) * toVec3 w2;
        s = s | "; Hessian(tau,tau) mod im L zero: " | toString isZeroM hess | " (rank " | toString rank hess | ")"
              | "; cross(tau, TV) zero: " | toString isZeroM cross | " (rank " | toString rank cross | ")"
              | "; TVxTV sample zero: " | toString isZeroM tvtv;
        if not isZeroM hess then s = s | "; Hessian values " | toString flatten entries hess;
        ) else if e > 1 then s = s | " (excess > 1: not analysed)";
    pr s);
pr("normalising coordinate of tau: monomial " | toString(M3#(TAU#"idx")));
-- dependence of tau on lambda: tau(lambda) in span of tau(2), tau(-1)?
pr("rank of {tau(lambda)} over lambda in {-1,2,3,1/2} (TV-complement normalised): " | toString rank fold(apply({-1,2,3,1/2}, l -> toVec3 TAU#l), (a,b) -> a | b));
pr "STEP0 DONE";
