-- o5engine.m2: order-by-order arc solver for the Hodge locus of [P1] + lambda [P2] at ANY point, on top of the
-- all-order period formula (D-ALL-ORDER-PERIOD-FORMULA, PAPER_ARGUMENT_AI) as in leads/ci_periods/ciPeriods.m2.
-- AI-written (agent O5G, 16 Dec 2026), unreviewed. MOD p.
--
-- Conventions (same as ciPeriods.m2, constant kappa*k dropped): along F0 + H, H = sum_i eps^i T_i,
--   Phi_Q = sum_(j>=1) c_j R^delta_(j-1)(Q H^j),  c_j = (-1)^j / j!,  R^delta = R^(1) + lambda R^(2).
-- Coefficient of eps^n:  c_n = K_n - L T_n,  L[Q,g] = R^delta_0(Q g),
--   K_n = sum_(j=2..n) c_j R^delta_(j-1)(Q [eps^n] H^j)   (T_n does not enter K_n).
-- Linear variation of K_n under T_i -> T_i + g:  sum_(s = n - i) M_s g,
--   M_s[Q,g] = sum_(j=2..s+1) c_j j R^delta_(j-1)(Q [eps^s]H^(j-1) g).
-- R_m(f) = sum_(|a| = m) a! Res[f / (phi^(a+1), psi^(a+1))]; each residue symbol is evaluated in the Artinian
-- quotient ring A_a = S / (phi^(a+1), psi^(a+1)) (normal forms of degree sigma are multiples of one socle monomial).
-- Needs globals set by the caller before load: S (ring), kk, CYC = list of two cycles (phi list, psi list).
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
debug HodgeLociCI;

o5Comps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(o5Comps(m-j, parts-1), c -> prepend(j, c)));
cj = j -> (-1)^j / j!;

-- monomial bases and index tables (S fixed)
o5InitBases = Qs -> (
    QS = Qs;
    M3 = flatten entries basis(3, S); M5 = flatten entries basis(5, S);
    idx5 = new HashTable from apply(#M5, i -> (M5#i, i));
    idxQG = apply(QS, Q -> apply(M3, g -> idx5#(Q * g)));
    idx3 = new HashTable from apply(#M3, i -> (M3#i, i));
    PD = new MutableHashTable;
    );
toVec3 = g -> (cf := (coefficients(g, Monomials => M3))#1; matrix apply(#M3, i -> {lift(cf_(i,0), kk)}));
toPoly3 = v -> sum(#M3, i -> v_(i,0) * M3#i);

-- pattern data for cycle ci and exponent pattern a (cached; lambda-independent)
o5Patt = (ci, a) -> (
    key := (ci, a);
    if PD#?key then return PD#key;
    cyc := CYC#ci;
    G := flatten apply(#(cyc#0), i -> {((cyc#0)#i)^(a#i+1), ((cyc#1)#i)^(a#i+1)});
    rd := hlResidueData G;
    A := S / (rd#"ideal");
    r := new HashTable from {"A" => A, "toA" => map(A, S), "m0" => rd#"m0", "scale" => rd#"scale",
        "w" => product(a, j -> j!), "sigma" => rd#"sigma", "QA" => matrix{apply(QS, Q -> promote(Q, A))},
        "M5A" => matrix{apply(M5, m -> promote(m, A))}};
    PD#key = r; r);

-- socle values of a 1 x k matrix over A_a (entries of degree sigma), times a! * scale
o5Soc = (pt, W) -> (
    v := lift(contract(matrix{{pt#"m0"}}, lift(W, S)), kk);
    (pt#"w" * pt#"scale") * flatten entries v);

-- values a! ell_a(Q P) for all Q (P in A_a, degree sigma - 2): list of #QS
o5ValsQ = (pt, P) -> o5Soc(pt, pt#"QA" * P);
-- 45 x 220 matrix a! ell_a(Q g P) (P in A_a, degree sigma - 5)
o5PairQ = (pt, P) -> (
    v := o5Soc(pt, pt#"M5A" * P);
    matrix apply(idxQG, row -> apply(row, i -> v#i)));

-- power-series coefficients [eps^n] H^k in A (k <= kmax, n <= N), H = sum T_i eps^i (Ts in S)
o5Pows = (pt, Ts, kmax, N) -> (
    toA := pt#"toA"; A := pt#"A";
    TA := apply(Ts, t -> toA t);
    P := new MutableHashTable;
    for n from 1 to N do P#(1, n) = if n <= #TA then TA#(n-1) else 0_A;
    for k from 2 to kmax do for n from k to N do
        P#(k, n) = sum(toList(1..(n-k+1)), i -> P#(1, i) * P#(k-1, n-i));
    P);

-- lambda-independent per-cycle pieces of K_n and M_s, so that lambda enters only as a coefficient.
-- K-part:   Kc#(ci, n) = list over Q of sum_(j=2..n) c_j R^(ci)_(j-1)(Q [eps^n]H^j)
-- M-part:   Mc#(ci, s) = matrix of sum_(j=2..s+1) c_j j R^(ci)_(j-1)(Q [eps^s]H^(j-1) g)
-- Ts: list T_1..T_(N-1) (T_N not needed for K_N);  nList: orders n for K;  sList: shifts s for M
o5Pieces = (Ts, nList, sList) -> (
    N := max(nList | sList | {1});
    Kc := new MutableHashTable; Mc := new MutableHashTable;
    for ci from 0 to #CYC - 1 do (
        for n in nList do Kc#(ci, n) = toList(#QS : 0_kk);
        for s in sList do Mc#(ci, s) = map(kk^(#QS), kk^(#M3), 0);
        mmax := max((apply(nList, n -> n - 1)) | (apply(sList, s -> s)) | {0});
        for m from 1 to mmax do for a in o5Comps(m, #((CYC#ci)#0)) do (
            pt := o5Patt(ci, a);
            j := m + 1;   -- for K: R_(j-1) with H^j
            P := o5Pows(pt, Ts, j, N);
            for n in nList do if n >= j and n >= 2 then (
                v := o5ValsQ(pt, P#(j, n));
                Kc#(ci, n) = Kc#(ci, n) + apply(v, u -> cj(j) * u));
            -- for M_s: R_m with [eps^s]H^m, coefficient c_(m+1) (m+1)
            for s in sList do if s >= m then (
                Mc#(ci, s) = Mc#(ci, s) + (cj(m+1) * (m+1)) * o5PairQ(pt, P#(m, s)));
            ));
    (Kc, Mc));

-- first-order matrices L^(ci) (lambda-independent)
o5Lmats = () -> apply(#CYC, ci -> (pt := o5Patt(ci, toList(#((CYC#ci)#0) : 0)); o5PairQ(pt, 1_(pt#"A"))));

-- linear algebra mod p
lker = M -> gens ker M;                         -- right kernel (columns)
leftKer = M -> transpose gens ker transpose M; -- rows w with w M = 0
-- particular solution of L X = B (B in im L), fixed rule via pivots of L
o5SolveSetup = L -> (
    -- choose independent rows and columns
    r := rank L;
    rowsI := {}; cur := map(kk^0, kk^(numcols L), 0);
    for i from 0 to numrows L - 1 do (if rank(cur || L^{i}) > #rowsI then (rowsI = append(rowsI, i); cur = cur || L^{i}); if #rowsI == r then break);
    Lr := L^rowsI;
    colsI := {}; curc := map(kk^r, kk^0, 0);
    for j from 0 to numcols L - 1 do (if rank(curc | Lr_{j}) > #colsI then (colsI = append(colsI, j); curc = curc | Lr_{j}); if #colsI == r then break);
    inv := inverse(Lr_colsI);
    (rowsI, colsI, inv, numcols L));
o5Solve = (SD, B) -> (
    (rowsI, colsI, inv, nc) := SD;
    Y := inv * B^rowsI;
    X := mutableMatrix(kk, nc, numcols B);
    scan(#colsI, i -> for c from 0 to numcols B - 1 do X_(colsI#i, c) = Y_(i, c));
    matrix X);
isZeroM = M -> all(flatten entries M, u -> u == 0);
