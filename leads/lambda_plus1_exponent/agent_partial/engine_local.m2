-- engine.m2 : order-5 obstruction at X1 modulo the freedom of T_2, T_3, T_4 (fixed T_1), on the 120 squarefree cubics.
-- AI-written (agent for O-EXPONENT-OF-LAMBDA-PLUS-1), unreviewed. Uses HodgeLociCI Fermat.m2 internals.
-- Usage: set p (0 = exact over Q(zeta_6)) before loading.
needsPackage("HodgeLociCI", FileName => "/home/claude/HodgeLociCI/leads/lambda_plus1_exponent/agent_partial/../../../M2/HodgeLociCI.m2");
debug HodgeLociCI;
S = if p == 0 then fermatRing(3, 8) else fermatRing(3, 8, p);
z = fermatRoot S; K = coefficientRing S;
P1sp = {{0,1,1},{2,3,1},{4,5,1},{6,7,1},{8,9,1}};
X1sp = {{1,2,3},{3,4,3},{0,5,3},{6,7,1},{8,9,3}};
PP1 = fermatPeriodPolynomial(S, P1sp); PP2 = fermatPeriodPolynomial(S, X1sp);
mons = fermatDeformationMonomials S;            -- 120 squarefree cubics
forms = fermatPeriodForms S;                     -- 45 squarefree quadrics
finfo = fmInfo S;
mexps = apply(mons, m -> take(first exponents m, 10));
qexps = apply(forms, q -> take(first exponents q, 10));
qconst = 4_K;                                     -- (n/2)!/(k-1)! = 4!/3! for quadrics
vec = f -> matrix(K, apply(mons, m -> {coefficient(m, f)}));
vpoly = v -> sum(#mons, i -> v_(i,0) * mons#i);
kap = (z-1)*(x_0*x_3*x_6 + x_0*x_4*x_6) + x_1*x_3*x_6 + x_1*x_4*x_6;
tmons = {x_0*x_1*x_8, x_0*x_2*x_8, x_0*x_3*x_8, x_0*x_4*x_8, x_1*x_3*x_8, x_2*x_4*x_8};

-- all data depending on lambda
setupLam = lam -> (
    P := PP1 + lam*PP2;
    pd := fmPdata P;
    L := fermatFirstOrderMatrix P;
    Lt := fermatFirstOrderMatrix(P, Monomials => tmons);
    kt := fmKernel Lt;
    if numcols kt != 1 then error "tau_* not unique";
    tau := sum(6, i -> (kt_(i,0)/kt_(5,0)) * tmons#i);
    G := fmKernel L;
    new MutableHashTable from {"lam" => lam, "pd" => pd, "L" => L, "tau" => tau, "G" => G})

-- complement B: fixed coordinate vectors (chosen once, greedily, at a generic lambda)
chooseB = (L) -> (
    cols := {}; cur := L;
    for j from 0 to 44 do (
        e := map(K^45, K^1, (i, c) -> if i == j then 1_K else 0_K);
        if fmRank(cur | e) > fmRank cur then (cols = append(cols, j); cur = cur | e));
    cols)

-- solve [L|B] (x;y) = C for a matrix C of right-hand sides; returns (X (120 x r), Y (26 x r))
solveLB = (D, C) -> (
    L := D#"L"; Bc := D#"Bcols";
    B := matrix(K, apply(45, i -> apply(Bc, j -> if i == j then 1_K else 0_K)));
    A := L | B;
    (R, piv) := fmRref(A | C);
    nA := numcols A;
    if #piv != 45 or last piv >= nA then error "[L|B] not of full rank 45";
    sol := mutableMatrix(K, nA, numcols C);
    scan(#piv, i -> for c from 0 to numcols C - 1 do sol_(piv#i, c) = R_(i, nA + c));
    sol = matrix sol;
    (sol^(toList(0..119)), sol^(toList(120..nA-1))))

-- c-vector of a polynomial E: c[Q] = qconst * Psi(Q E)
cvec = (D, E) -> matrix(K, apply(fmEvalForms(D#"pd", E, qexps), v -> {qconst * v}))
-- A_E[q, a] = qconst * Psi(x^q x^a E)  (45 x 120)
Amat = (D, E) -> (
    ex := flatten apply(qexps, q -> apply(mexps, a -> q + a));
    vals := fmEvalForms(D#"pd", E, ex);
    matrix(K, apply(45, i -> apply(120, j -> qconst * vals#(120*i + j)))))

-- the arc with given T_1, kernel choices k2, k3 (column vectors in K^120), solving with [L|B]
-- returns T_2..T_4 and the B-components y_2..y_5 of the residuals
arcRunN = (D, T1, ks, N) -> (
    -- ks = list of kernel choices for T_2, T_3, ... (column vectors), missing entries = 0
    T := {T1};
    E := new MutableList from {1_S};
    ys := {};
    for n from 1 to N do (
        E#n = fmNextE(S, finfo, E, T, n);
        if n == 1 then continue;
        c := cvec(D, E#n);
        (X, Y) := solveLB(D, -c);
        ys = append(ys, Y);
        if n < N then (
            Tn := X + (if n-2 < #ks then ks#(n-2) else 0*X);
            Tp := vpoly Tn;
            T = append(T, Tp);
            E#n = E#n + Tp));
    (T, ys))
-- E_n (without T_n) for a given list of terms
arcE = (D, T, N) -> (E := new MutableList from {1_S}; for n from 1 to N do E#n = fmNextE(S, finfo, E, T, n); E#N)
arcRun = (D, T1, k2, k3) -> arcRunN(D, T1, {k2, k3}, 5)
-- note: y_n is minus the B-part of c_n; obstruction at order n iff y_n != 0 (with lower ones zero)

Ypart = (D, C) -> last solveLB(D, C)
Xpart = (D, C) -> first solveLB(D, C)
zeroQ = m -> all(flatten entries m, a -> a == 0)
-- left annihilator rows of a matrix V (26 x r)
leftAnn = V -> fmLeftKernel V

analyze = (D, T1, verbose) -> (
    G := D#"G"; ng := numcols G;
    A1 := Amat(D, T1);
    out := new MutableHashTable;
    out#"order2OnKernel" = zeroQ Ypart(D, A1 * G);
    z120 := map(K^120, K^1, 0);
    (T, ys) := arcRun(D, T1, z120, z120);
    out#"y2zero" = zeroQ ys#0; out#"y3zero" = zeroQ ys#1;
    -- M: effect of k2 on y4
    A2 := Amat(D, T#1 + T1^2/2);
    dT3 := Xpart(D, -(A1*G));
    YM := Ypart(D, -(A1*dT3 + A2*G));
    out#"rankM" = fmRank YM;
    y4 := ys#2;
    out#"y4base" = y4;
    k2 := fmSolve(YM, -y4);
    if k2 === null then (out#"order4solvable" = false; return out);
    out#"order4solvable" = true;
    k2 = G * k2;
    (T, ys) = arcRun(D, T1, k2, z120);
    out#"y4zero" = zeroQ ys#2;
    y5 := ys#3;
    -- variations at the new arc
    A2 = Amat(D, T#1 + T1^2/2);
    A3 := Amat(D, T#2 + T1*T#1 + T1^3/6);
    dT3 = Xpart(D, -(A1*G));
    dc4 := A1*dT3 + A2*G;
    YMn := Ypart(D, -dc4);            -- k3 effect on y5 and k2 effect on y4 (same map)
    dT4 := Xpart(D, -dc4);
    YN := Ypart(D, -(A3*G + A2*dT3 + A1*dT4));  -- k2 effect on y5 (linear part)
    kerM := fmKernel YMn;
    V := YMn | (YN * kerM);
    out#"rankV" = fmRank V;
    Lam := leftAnn V;
    out#"Lambda" = Lam;
    out#"y5" = y5;
    out#"value" = Lam * y5;
    out#"c5" = cvec(D, arcE(D, T, 5));
    out#"dc4" = dc4; out#"dc5N" = (A3*G + A2*dT3 + A1*dT4) * kerM;
    out#"T" = T; out#"k2" = k2; out#"kerM" = kerM; out#"YMn" = YMn; out#"YN" = YN;
    out)
