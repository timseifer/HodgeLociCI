-- w_turns: order-3 cubic form of the Hodge locus of [P1] + t [P2] (cubic sixfolds, 3-planes meeting in a point)
-- at a point of D = {det C = 0}; see PREREG.md. MOD p. AI-written, unreviewed.
-- usage (repository root): M2 --script leads/w_turns/w_turns.m2 MODE P SEED NW
--   MODE: fermat (the Fermat point of D-TANGENT-OF-W-TURNS), randomD (random point of D), randomNonD (control)
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2"); load "leads/ci_periods/ciPeriods.m2";
args = drop(scriptCommandLine, 1);
mode = args#0; p = value args#1; sd = value args#2; nw = value args#3;
setRandomSeed sd; d = 3;
if mode == "fermat" then (
    S = fermatRing(3, 6, p); z = fermatRoot S; kk = coefficientRing S;
    mk = L -> (phi := apply(L, t -> S_(t#0) - z^(t#2 % 6) * S_(t#1)); psi := apply(#L, i -> ((S_((L#i)#0))^3 + (S_((L#i)#1))^3) // phi#i); (phi, psi));
    c1 = mk {{0,1,3},{2,3,3},{4,5,3},{6,7,3}};   -- P1 = {x0 = -x1, x2 = -x3, x4 = -x5, x6 = -x7}
    c2 = mk {{0,1,1},{2,4,1},{3,6,1},{5,7,3}};   -- P2 = {x0 = z x1, x2 = z x4, x3 = z x6, x5 = -x7}
    F = sum(8, i -> (S_i)^3);
    ) else (
    kk = ZZ/p; S = kk[x_0..x_7];
    f = {x_1, x_2, x_3}; h = {x_4, x_5, x_6};
    Cq = if mode == "randomD" then (A := random(kk^3, kk^2); B := random(kk^2, kk^3); A * B) else random(kk^3, kk^3);
    M = matrix table(3, 3, (i,j) -> Cq_(i,j) * x_0 + sum(1..7, l -> random(kk) * x_l));
    sq = random(2, S);
    F = (matrix{f} * M * transpose matrix{h})_(0,0) + x_7 * sq;
    Mh = flatten entries(M * transpose matrix{h}); fM = flatten entries(matrix{f} * M);
    c1 = (f | {x_7}, Mh | {sq});   -- P1 = V(f, x7)
    c2 = (h | {x_7}, fM | {sq});   -- P2 = V(h, x7)
    sing = ideal(F) + ideal jacobian ideal F;
    stderr << "det C(q) = " << det Cq << ";  smooth: " << (dim sing <= 0) << endl;
    );
assert(F == sum(4, i -> (c1#0)#i * (c1#1)#i)); assert(F == sum(4, i -> (c2#0)#i * (c2#1)#i));
R1 = ciRm(c1#0, c1#1); R2 = ciRm(c2#0, c2#1);
Qs = gens S; B3 = flatten entries basis(3, S); nB = #B3;
toPoly = v -> sum(nB, i -> v_i * B3#i);
toVec = g -> (cf := (coefficients(g, Monomials => B3))#1; vector apply(nB, i -> lift(cf_(i,0), kk)));
Lmat = R -> matrix apply(Qs, Q -> apply(B3, m -> R(0, Q * m)));
L1 = Lmat R1; L2 = Lmat R2;
TV = gens ker (L1 || L2);
stderr << "rank L1 = " << rank L1 << ", rank L2 = " << rank L2 << ", dim T V = " << numcols TV << " (codim " << nB - numcols TV << ")" << endl;
-- T V_P = K_3, K = (phi, psi)
Kb = c -> (Kd := ideal(c#0 | c#1); mons := flatten entries super basis(3, Kd); matrix apply(nB, i -> apply(mons, g -> (toVec g)_i)));
TVP1 = Kb c1; TVP2 = Kb c2;
-- alpha in T V_P2, beta in T V_P1 with L1 alpha = L2 beta, not in T V x T V
Sol = gens ker (L1 * TVP2 | - L2 * TVP1);
pick = null;
for j from 0 to numcols Sol - 1 do (
    a := TVP2 * (Sol^(toList(0..numcols TVP2 - 1)))_{j}; b := TVP1 * (Sol^(toList(numcols TVP2..numrows Sol - 1)))_{j};
    if rank(TV | a) > numcols TV then (pick = (a, b); break));
if pick === null then error "no excess pair (alpha, beta) found";
(alphaV, betaV) = pick; alpha = toPoly (alphaV_0); beta = toPoly (betaV_0);
stderr << "L1 alpha == L2 beta: " << (L1 * alphaV == L2 * betaV) << endl;
c2c = 1/2; c3c = -1/6;   -- c_j = (-1)^j / j!
ws = apply(nw, i -> toPoly (TV * random(kk^(numcols TV), kk^1))_0);
results = {};
for t in {2, -1, 3, 1/2, -2, 5/3} do (
    tt := promote(t, kk);
    Lt := L1 + tt * L2;
    kap := gens ker transpose Lt;  -- cokernel functional(s)
    Rd := (m, g) -> R1(m, g) + tt * R2(m, g);
    vecQ := g -> matrix apply(Qs, Q -> {Rd(1, Q * g)});        -- (R^delta_1(Q g))_Q
    vecQ2 := g -> matrix apply(Qs, Q -> {Rd(2, Q * g)});
    e := beta - tt * alpha;
    T2 := g -> (rhs := c2c * vecQ g; if (transpose kap) * rhs != 0 then null else toPoly ((solve(Lt, rhs))_0));  -- L T2 = c2 R1(Q g)
    hessE := (transpose kap) * vecQ(e^2);
    T2e := T2(e^2);
    psi := w -> (
        T2we := T2(w * e);   -- bilinear part: L T2(w,e) = c2 R1(Q w e)
        if T2e === null or T2we === null then return null;
        ((transpose kap) * (3 * c3c * vecQ2(w * e^2) + 2 * c2c * (vecQ(w * T2e) + 2 * vecQ(e * T2we))))_(0,0));
    ob3 := T1 -> (T2T := T2(T1^2); if T2T === null then null else ((transpose kap) * (c3c * vecQ2(T1^3) + 2 * c2c * vecQ(T1 * T2T)))_(0,0));
    w0 := first ws;
    sv := apply({0, 1, 2, 3}, s -> ob3(w0 + s * e));
    -- coefficients a0..a3 of ob3(w0 + s e) in s
    cf := if any(sv, v -> v === null) then null else flatten entries (solve(matrix table(4, 4, (i, j) -> promote(i^j, kk)), transpose matrix{sv}));
    pv := apply(ws, w -> psi w);
    stderr << "t = " << t << ": rank L_t = " << rank Lt << ", coker dim " << numcols kap << ", Hessian(e,e) = " << toString hessE
       << ", ob3(w0 + s e) coefficients a0..a3 = " << toString cf << ", psi_t(w_j) = " << toString pv << endl;
    results = append(results, (t, pv, cf));
    );
-- rank of the vectors psi_t over t
V = matrix apply(select(results, r -> all(r#1, v -> v =!= null)), r -> r#1);
stderr << "SUMMARY " << mode << " p=" << p << " seed=" << sd << ": rank of {psi_t} over t = " << rank V << " (" << numrows V << " values of t)" << endl;
if mode == "fermat" then (
    v0 := V^{0}; t0 := 2;   -- check psi_t = t(t-1) psi
    ok := all(#results, i -> (t := (results#i)#0; V^{i} * promote(t0*(t0-1), kk) == v0 * promote(t*(t-1), kk)));
    stderr << "fermat check psi_t proportional to t(t-1): " << ok << endl;
    );
