-- bc2 (blind check 2): cone-type arcs at X1 for [P1] + lam [P2]. MOD p. Own code; shares only ciPeriods.m2 (engine).
-- Step 1: sixfold Z0 = Fermat in y = (x0..x5, x8, x9) with Pi1, Pi2 (sections of P1, P2 by x6 = z x7, vertex removed).
-- Find ker L on squarefree cubics, excess over T V_Z, and solve an arc order by order (linear solve, no backtracking).
-- Usage: M2 --script six_solve2.m2 p lamnum lamden seed N mode   (mode: tau | taurand)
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

-- fixed linear right inverse of L on its image, and the cokernel functional psi (rank L = 7 of 8)
psi = transpose gens ker transpose Lmat; assert(numrows psi == 1);
piv = (cs := {}; scan(56, i -> if rank Lmat_(cs | {i}) > #cs then cs = append(cs, i)); cs);
rws = (rs := {}; scan(8, i -> if rank Lmat^(rs | {i}) > #rs then rs = append(rs, i)); rs);
Minv = inverse(Lmat^rws_piv);
partic = r -> (c := Minv * r^rws; w := mutableMatrix(kk, 56, 1); scan(#piv, i -> w_(piv#i, 0) = c_(i,0)); toPoly matrix w);
coefm = (TT, m) -> matrix apply(ciPeriodSeries(Rd, Qs, apply(TT, t -> -t), m), l -> {l#(m-1)});
-- arc with T_1 given, T_m = particular(-r_m) + adds#m ; returns (Ts, obstruction scalars psi.r_m for m = 2..N)
arc = (T1, adds) -> (TT := {T1}; obs := {};
    for m from 2 to N do (r := coefm(append(TT, 0_S), m); obs = append(obs, (psi * r)_(0,0));
        TT = append(TT, partic(-r) + (if adds#?m then adds#m else 0_S)));
    (TT, obs));
T1 = toPoly T1c;
print("T_1 = " | toString T1);
(Ts, ob) = arc(T1, new HashTable); print("plain arc obstructions psi.r_m (m = 2..N): " | toString ob);
-- check psi B(T1, ker L) = 0 (then order m cannot be repaired at order m - 1)
Bk = matrix{apply(numcols K, i -> (psi * matrix apply(Qs, Q -> {Rd(1, Q * T1 * toPoly K_{i})}))_(0,0))};
print("psi.B(T_1, ker L) = 0: " | toString(Bk == 0));
-- order 4: quadratic in k2 along a random line through 0; roots in F_p
sqrtp = a -> (if a == 0 then 0_kk else (r := select(1, toList(0..p-1), x -> x^2 % p == lift(a, ZZ) % p); if #r == 0 then null else (r#0)_kk));
found = false; tries = 0;
while not found and tries < 12 do (tries = tries + 1;
    d := toPoly(K * random(kk^(numcols K), kk^1));
    g := apply({0,1,2}, s -> (last arc(T1, hashTable{2 => s_kk * d}))#2);   -- psi.r_4
    -- g(s) = a0 + a1 s + a2 s^2
    a0 := g#0; a2 := (g#2 - 2*g#1 + g#0)/2; a1 := g#1 - g#0 - a2;
    print("try " | toString tries | ": psi.r_4(s) = " | toString a0 | " + " | toString a1 | " s + " | toString a2 | " s^2");
    if a2 == 0 and a1 == 0 then continue;
    s0 := if a2 == 0 then -a0/a1 else (dd := sqrtp(a1^2 - 4*a0*a2); if dd === null then null else (-a1 + dd)/(2*a2));
    if s0 =!= null then (found = true; k2 = s0 * d; print("order 4 repaired with k2 = s0 d, s0 = " | toString s0)));
if not found then (print "order 4: no root found"; exit 0);
-- order 5: linear in k3
g50 = (last arc(T1, hashTable{2 => k2}))#3; print("psi.r_5 with k3 = 0: " | toString g50);
k3 = 0_S; scan(numcols K, i -> if k3 == 0 then (g := (last arc(T1, hashTable{2 => k2, 3 => toPoly K_{i}}))#3;
     if g != g50 then (k3 = (-g50/(g - g50)) * toPoly K_{i}; print("order 5 repaired with k3 along ker basis vector " | toString i))));
(Ts, ob) = arc(T1, hashTable{2 => k2, 3 => k3});
print("final obstructions psi.r_m (m = 2..N): " | toString ob);
ser = ciPeriodSeries(Rd, Qs, apply(Ts, t -> -t), N);
print("sixfold check: all 8 period coefficients of orders 1.." | toString N | " vanish: " | toString all(ser, l -> all(l, a -> a == 0)));
f = openOut("leads/order5_general/bc2/six_arc_p" | toString p | "_lam" | toString args#1 | "o" | toString args#2 | "_s" | toString seed | "_" | mode | ".txt");
scan(#Ts, i -> f << "T_" << i+1 << " = " << toString Ts#i << endl); close f;
