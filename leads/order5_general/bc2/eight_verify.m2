-- bc2: lift a sixfold arc (file from six_solve.m2) to X1 as F = F0 - sum eps^i T_i (T_i in x0..x5, x8, x9 only, i.e.
-- X stays x6^3 + x7^3 + c(y)) and verify all 45 eightfold period functions of [P1] + lam [P2] to order N with the
-- shared engine ciPeriods.m2; test T_1 against T V = (I(P1) cap I(P2))_3 + J_3. MOD p.
-- Usage: M2 --script eight_verify.m2 p lamnum lamden arcfile N
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2"); load "leads/ci_periods/ciPeriods.m2";
args = drop(scriptCommandLine, 1);
p = value args#0; lam = (value args#1)/(value args#2); arcfile = args#3; N = value args#4;
kk = ZZ/p;
z = (g := 2_kk; while not (g^((p-1)//2) != 1 and g^((p-1)//3) != 1) do g = g + 1; g^((p-1)//6));
S = kk[x0,x1,x2,x3,x4,x5,x6,x7,x8,x9]; v = gens S;
F0 = sum(v, t -> t^3);
mk = L -> (phi := apply(L, t -> v#(t#0) - z^(t#2) * v#(t#1)); psi := apply(#L, i -> ((v#((L#i)#0))^3 + (v#((L#i)#1))^3) // phi#i);
    assert(sum(#L, i -> phi#i * psi#i) == F0); (phi, psi));
L1 = {{0,1,1},{2,3,1},{4,5,1},{6,7,1},{8,9,1}}; L2 = {{1,2,3},{3,4,3},{0,5,3},{6,7,1},{8,9,3}};
c1 = mk L1; c2 = mk L2;
lamk = (numerator lam)_kk / (denominator lam)_kk;
Rd = ciRdelta {(c1#0, c1#1, 1_kk), (c2#0, c2#1, lamk)};
Qs = flatten apply(10, i -> apply(toList(i+1..9), j -> v#i * v#j));   -- 45 squarefree quadrics (period degree 2)
-- read the sixfold arc and map y_i -> x_i (i <= 5), y8 -> x8, y9 -> x9
R6 = kk[y0,y1,y2,y3,y4,y5,y8,y9];
phi6 = map(S, R6, {x0,x1,x2,x3,x4,x5,x8,x9});
Ts = apply(select(lines get arcfile, l -> match("^T_", l)), l -> phi6(value replace("^T_[0-9]+ = ", "", l)));
Ts = take(Ts, N);
print("arc read: " | toString(#Ts) | " terms; T_1 = " | toString Ts#0);
-- T V test
J = ideal apply(v, t -> t^2);
sqf = apply(flatten entries basis(3, S / J), m -> lift(m, S));
coords = f -> (g := f % J; matrix apply(sqf, m -> {coefficient(m, g)}));
I12 = intersect(ideal c1#0, ideal c2#0);
TV = fold((a,b) -> a | b, apply(flatten entries super basis(3, I12), coords));
print("dim T V mod J = " | toString rank TV | ";  T_1 in T V: " | toString(rank(TV | coords(Ts#0)) == rank TV));
t0 = cpuTime();
ser = ciPeriodSeries(Rd, Qs, apply(Ts, t -> -t), N);
print("cpu " | toString(cpuTime() - t0));
scan(N, m -> print("order " | toString(m+1) | ": nonzero period coefficients " | toString(#select(ser, l -> l#m != 0))));
print("ALL 45 period functions vanish through order " | toString N | ": " | toString all(ser, l -> all(l, a -> a == 0)));
