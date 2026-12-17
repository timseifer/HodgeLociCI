-- bc2 (blind check 2): cone-type arcs at X1 for [P1] + lam [P2]. MOD p. Own code; shares only ciPeriods.m2 (engine).
-- Step 1: sixfold Z0 = Fermat in y = (x0..x5, x8, x9) with Pi1, Pi2 (sections of P1, P2 by x6 = z x7, vertex removed).
-- Find ker L on squarefree cubics, excess over T V_Z, and solve an arc order by order (linear solve, no backtracking).
-- Usage: M2 --script six_solve.m2 p lamnum lamden seed N
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2"); load "leads/ci_periods/ciPeriods.m2";
args = drop(scriptCommandLine, 1);
p = value args#0; lam = (value args#1)/(value args#2); seed = value args#3; N = value args#4;
setRandomSeed seed;
kk = ZZ/p;
z = (g := 2_kk; while not (g^((p-1)//2) != 1 and g^((p-1)//3) != 1) do g = g + 1; g^((p-1)//6));
assert(z^6 == 1 and z^3 == -1 and z^2 == z - 1);
S = kk[y0,y1,y2,y3,y4,y5,y8,y9];   -- y8, y9 stand for x8, x9
v = gens S; ix = i -> if i < 6 then v#i else if i == 8 then v#6 else v#7;
F0 = sum(v, t -> t^3);
mk = L -> (phi := apply(L, t -> ix(t#0) - z^(t#2) * ix(t#1)); psi := apply(#L, i -> ((ix((L#i)#0))^3 + (ix((L#i)#1))^3) // phi#i);
    assert(sum(#L, i -> phi#i * psi#i) == F0); (phi, psi));
-- Pi1 = {x0 = z x1, x2 = z x3, x4 = z x5, x8 = z x9}, Pi2 = {x1 = -x2, x3 = -x4, x0 = -x5, x8 = -x9}
L1 = {{0,1,1},{2,3,1},{4,5,1},{8,9,1}}; L2 = {{1,2,3},{3,4,3},{0,5,3},{8,9,3}};
c1 = mk L1; c2 = mk L2;
lamk = (numerator lam)_kk / (denominator lam)_kk;
Rd = ciRdelta {(c1#0, c1#1, 1_kk), (c2#0, c2#1, lamk)};
Qs = v;   -- period degree 3*3 - 8 = 1
sqf = flatten entries basis(3, S / ideal apply(v, t -> t^2)); sqf = apply(sqf, m -> lift(m, S));   -- 56 squarefree cubics
-- L: T -> order-1 coefficients (with F = F0 - eps T)
Lmat = transpose matrix apply(sqf, m -> apply(first ciPeriodSeries(Rd, {Qs#0}, {-m}, 1), u->u) | flatten apply(drop(Qs,1), Q -> first ciPeriodSeries(Rd, {Q}, {-m}, 1)));
Lmat = matrix apply(Qs, Q -> apply(sqf, m -> (first first ciPeriodSeries(Rd, {Q}, {-m}, 1))));
print("rank L = " | toString rank Lmat);
K = gens ker Lmat;   -- coordinates in sqf
-- T V_Z in R_3 = image of (I(Pi1) cap I(Pi2))_3 modulo the Jacobian ideal (y_i^2)
I12 = intersect(ideal c1#0, ideal c2#0);
B = flatten entries super basis(3, I12);
coords = f -> (J := ideal apply(v, t -> t^2); g := f % J; matrix apply(sqf, m -> {coefficient(m, g)}));
TV = if #B == 0 then map(kk^56, kk^0, 0) else fold((a,b) -> a | b, apply(B, coords));
print("dim T V_Z (mod J) = " | toString rank TV | ", dim ker L = " | toString rank K | ", TV in ker L: " | toString (Lmat * TV == 0));
-- excess vector: a kernel element outside T V_Z
e = (Kc := K; j := position(toList(0..numcols Kc - 1), i -> rank(TV | Kc_{i}) > rank TV); Kc_{j});
toPoly = c -> sum(#sqf, i -> c_(i,0) * sqf#i);
mode = if #args > 5 then args#5 else "rand";
-- "tau": the kernel element of L supported on y0y1y8, y0y2y8, y0y3y8, y0y4y8, y1y3y8, y2y4y8 (support taken from the
-- registry text of D-X1-ORDER5-FORMULA; the coefficients are computed here), normalised at y2y4y8
supp = {y0*y1*y8, y0*y2*y8, y0*y3*y8, y0*y4*y8, y1*y3*y8, y2*y4*y8};
tauc = (sel := apply(supp, m -> position(sqf, u -> u == m)); Ks := gens ker Lmat_sel;
    print("ker L on the tau support has dim " | toString numcols Ks); kv := Ks_{0}; kv = kv * (1/kv_(5,0));
    w := mutableMatrix(kk, 56, 1); scan(6, i -> w_(sel#i, 0) = kv_(i,0)); matrix w);
print("tau in T V_Z: " | toString(rank(TV | tauc) == rank TV));
T1c = if mode == "pure" then e else if mode == "tau" then tauc else if mode == "taurand" then tauc + TV * random(kk^(numcols TV), kk^1) else e + TV * random(kk^(numcols TV), kk^1);
Ts = {toPoly T1c};
print("T_1 = " | toString Ts#0);
coefm = (TT, m) -> apply(ciPeriodSeries(Rd, Qs, apply(TT, t -> -t), m), l -> l#(m-1));
inImg = (M, r) -> rank(M | r) == rank M;
for m from 2 to N do (
    r := matrix apply(coefm(append(Ts, 0_S), m), a -> {a});
    if inImg(Lmat, r) then (
        Tm := toPoly solve(Lmat, -r);
        Ts = append(Ts, Tm); print("order " | toString m | ": solved directly")
    ) else if m >= 3 then (
        -- use the freedom k in ker L added to T_(m-1)
        D := matrix apply(Qs, Q -> apply(numcols K, i -> Rd(1, Q * Ts#0 * toPoly K_{i})));
        A := Lmat | D;
        if not inImg(A, r) then (print("order " | toString m | ": OBSTRUCTED (even with ker L freedom at order " | toString(m-1) | ")"); break);
        sol := solve(A, -r);
        Ts = replace(m-2, Ts#(m-2) + toPoly(K * sol^{56..55+numcols K}), Ts);
        Ts = append(Ts, toPoly sol^{0..55}); print("order " | toString m | ": solved using ker L freedom at order " | toString(m-1))
    ) else (print("order 2: OBSTRUCTED for this T_1"); break)
    );
ser = ciPeriodSeries(Rd, Qs, apply(Ts, t -> -t), #Ts);
print("sixfold check: period coefficients orders 1.." | toString(#Ts) | " all zero: " | toString all(ser, l -> all(l, a -> a == 0)));
f = openOut("leads/order5_general/bc2/six_arc_p" | toString p | "_lam" | toString args#1 | "o" | toString args#2 | "_s" | toString seed | "_" | mode | ".txt");
scan(#Ts, i -> f << "T_" << i+1 << " = " << toString Ts#i << endl); close f;
