-- Blind check 32 (Claude, AI, unreviewed). Own code; residues from blind_check30/res30.m2.
-- usage: M2 --script bc32.m2 <p> <seed> <rankC> <mode>   mode: full | quick
load "leads/blind_check30/res30.m2";
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; rkC = value args#2; mode = args#3;
setRandomSeed sd;
K = ZZ/p; S = K[x0,x1,x2,x3,x4,x5,x6,x7]; X = gens S;
tm = () -> " [cpu " | toString(round(10*cpuTime())/10.) | "s]";
f = matrix{{x1,x2,x3}}; h = matrix{{x4,x5,x6}};
randC = r -> (A := random(K^3, K^(r)); B := random(K^(r), K^3); A*B);
C = randC rkC;
print("seed " | sd | " p " | p | " rank C " | rank C | " det C " | toString det C);
lin1 = () -> sum(drop(X,1), x -> random(K) * x);   -- linear form without x0
M = matrix table(3, 3, (i,j) -> C_(i,j) * x0 + lin1());
s = random(2, S);
F = (f * M * transpose h)_(0,0) + x7 * s;
J = ideal jacobian matrix{{F}};
assert(dim J == 0); print("F smooth: ok" | tm());
Mh = M * transpose h; fM = f * M;
phi1 = {x1,x2,x3,x7}; psi1 = {Mh_(0,0), Mh_(1,0), Mh_(2,0), s};
phi2 = {x4,x5,x6,x7}; psi2 = {fM_(0,0), fM_(0,1), fM_(0,2), s};
assert(F == sum(4, i -> phi1#i*psi1#i)); assert(F == sum(4, i -> phi2#i*psi2#i));
PL = {(phi1, psi1), (phi2, psi2)};
RD = new MutableHashTable;
getRD = (i, a) -> (if not RD#?(i,a) then (
    (ph, ps) := PL#i;
    RD#(i,a) = resData(flatten apply(4, nu -> {ph#nu^(a#nu+1), ps#nu^(a#nu+1)}), Check => (sum a <= 1)));
  RD#(i,a));
fact = a -> product(a, i -> i!);
-- vector (over Q in X) of R^(i)_m(Q f)
RmQ = (i, m, g) -> (
  v := toList(8:0_K);
  if g == 0 then return transpose matrix{v};
  for a in compositions'(4, m) do (
    R := getRD(i, a); G := R#"G";
    if first degree g + 1 != R#"sig" then error "degree";
    gr := g % G; w := fact a * R#"pd" / R#"cJ";
    v = v + apply(X, Q -> w * coefficient(R#"mon", (Q * gr) % G)));
  transpose matrix{v});
for i to 1 do for m to 2 do for a in compositions'(4, m) do getRD(i, a);
print("residue data built" | tm());
mons3 = basis(3, S); N3 = numcols mons3;
vec = g -> sub(last coefficients(g, Monomials => mons3), K);
cub = v -> (mons3 * sub(v, S))_(0,0);
Lmat = i -> fold((A,B) -> A | B, apply(flatten entries mons3, m -> RmQ(i, 0, m)));
L1 = Lmat 0; L2 = Lmat 1;
print("rank L1 " | rank L1 | " rank L2 " | rank L2 | " rank(L1||L2) " | rank(L1 || L2) | tm());
TVb = gens ker (L1 || L2); print("dim T V = " | numcols TVb | " (codim " | N3 - numcols TVb | ")");
TV = apply(numcols TVb, j -> cub TVb_{j});
-- alpha in (h, x7, fM, s)_3, beta in (f, x7, Mh, s)_3
I2 = ideal(phi2 | psi2); I1 = ideal(phi1 | psi1);
A2 = super basis(3, I2); A1 = super basis(3, I1);
VA = fold((a,b) -> a | b, apply(flatten entries A2, g -> vec g));
VB = fold((a,b) -> a | b, apply(flatten entries A1, g -> vec g));
print("dim TV_P2 " | rank VA | ", dim TV_P1 " | rank VB | ", rank L1 on TV_P2 " | rank(L1*VA) | ", rank L2 on TV_P1 " | rank(L2*VB));
KK = gens ker ((L1*VA) | (-L2*VB));
sel = select(numcols KK, j -> L1*VA*(KK_{j}^{0..numcols VA - 1}) != 0);
kv = KK_{first sel};
alphaV = VA * kv^{0..numcols VA - 1}; betaV = VB * kv^{numcols VA .. numrows kv - 1};
alpha = cub alphaV; beta = cub betaV;
assert(L1*alphaV == L2*betaV and L2*alphaV == 0 and L1*betaV == 0 and L1*alphaV != 0);
print("alpha, beta found; L1(alpha) = L2(beta) != 0: ok");
c2 = 1/2_K; c3 = -1/6_K;
vstar = random(K^1, K^8);
RtQ = (t, m, g) -> RmQ(0, m, g) + t * RmQ(1, m, g);
kappaOf = t -> (Lt := L1 + t*L2; kb := gens ker transpose Lt; assert(numcols kb == 1);
   k := transpose kb; k = (1/(k_(0,7))) * k; assert(k == matrix{{0_K,0,0,0,0,0,0,1}}); k);
-- N2 normalisation: kappa_t = Q_t = x7 exactly (asserted for every t; t-independent)
-- returns (hess, ob3) for T1 at coefficient t
ob3 = (t, kap, T1) -> (
  Lt := L1 + t*L2;
  B1 := RtQ(t, 1, T1^2);
  hs := (kap * B1)_(0,0);
  if hs != 0 then return (hs, null);
  sol := solve(Lt, c2 * B1); assert(Lt * sol == c2 * B1);
  T2p := cub sol;
  v := c3 * RtQ(t, 2, T1^3) + 2 * c2 * RtQ(t, 1, T1 * T2p);
  (hs, (kap * v)_(0,0)));
-- cubic in s through s = 0,1,-1,2 ; check at s = 3
sv = {0,1,-1,2,3};
Vand = matrix apply(take(sv,4), u -> apply(4, j -> (u_K)^j));
sPoly = (t, kap, w, e) -> (
  vals := apply(sv, u -> last ob3(t, kap, w + u_K * e));
  if any(vals, v -> v === null) then return null;
  co := flatten entries solve(Vand, transpose matrix{take(vals,4)});
  ok := (sum(4, j -> co#j * (3_K)^j) == vals#4);
  (co, ok));
randTV = () -> sum(TV, g -> random(K) * g);
Ts = {2_K, -1_K, 3_K, 1/2_K, -2_K, 5/3_K};
if rkC == 3 then (
  -- control: Hessian on ker L_t
  for t in Ts | {1_K} do (
    kap := kappaOf t; e := beta - t*alpha;
    hE := (kap * RtQ(t, 1, e^2))_(0,0);
    w := randTV(); hW := (kap * RtQ(t,1,w^2))_(0,0); hWE := (kap * RtQ(t,1,w*e))_(0,0);
    hs := (kap * RtQ(t,1,(w + e)^2))_(0,0);
    print("CONTROL t=" | toString t | ": Hess(e_t,e_t) = " | toString hE | ", Hess(w,w) = " | toString hW | ", Hess(w,e_t) = " | toString hWE | ", Hess(w+e) = " | toString hs | tm()));
  print "done"; exit 0);
-- D point
Qform = kap -> (kap * transpose matrix{X})_(0,0);
for t in Ts | {1_K} do (kap := kappaOf t; print("t=" | toString t | " Q_t (N2, kernel of L_t^T) = " | toString Qform kap));
if mode != "td" then (
nw = if mode == "quick" then 1 else 4;
W = apply(nw, i -> randTV());
resT = new MutableHashTable;
for t in Ts do (
  kap := kappaOf t; e := beta - t*alpha;
  Lt := L1 + t*L2; assert(Lt * vec e == 0);
  assert(rank Lt == 7);
  -- Hessian on random elements of ker L_t
  hz := apply(2, i -> (T1 := randTV() + random(K)*e; (kap * RtQ(t,1,T1^2))_(0,0)));
  rows := apply(W, w -> sPoly(t, kap, w, e));
  resT#t = rows;
  print("t=" | toString t | " Hess on 2 random ker L_t elements: " | toString hz);
  for r in rows do print("   s-coeffs (s^0..s^3) = " | toString first r | "  cubic-consistency " | toString last r);
  print(tm()));
-- analysis
a2 = t -> (first resT#t#0)#2; a3 = t -> (first resT#t#0)#3;
print("--- s^3 coefficient independent of w: " | toString all(Ts, t -> #(set apply(resT#t, r -> (first r)#3)) == 1));
P = matrix apply(Ts, t -> apply(resT#t, r -> (first r)#2));
print("--- matrix psi_t(w_i) (rows t): rank " | rank P); print P;
print("--- r(t) = psi_t(w0)/psi_2(w0) (N2: kappa = x7) vs t(t-1)/2:");
for t in Ts do print("  t=" | toString t | " r=" | toString(a2 t / a2 2_K) | "  t(t-1)/2=" | toString(t*(t-1)/2));
rat = t -> a3 t / a2 t;
-- fit affine through t = 2, -1
Bf = (rat(2_K) - rat(-1_K)) / 3; Af = rat(2_K) - 2*Bf;
print("--- a3/a2: A=" | toString Af | " B(slope)=" | toString Bf);
for t in Ts do print("  t=" | toString t | " a3=" | toString a3 t | " a3/a2=" | toString rat t | " affine pred=" | toString(Af + Bf*t) | " match " | toString(rat t == Af + Bf*t));
-- adapted representatives: w* with psi(w*) = 1 (psi := psi_t / a2(t) * psi_t(w0)... use w* = w0 / psi(w0))
-- psi normalised so psi(w0) = 1: then a3/a2 = a3/(r psi(w0)) and w* = w0.
wst = W#0;
alphaP = alpha + Bf * wst; betaP = beta - Af * wst;
print "--- adapted alpha' = alpha + B w0, beta' = beta - A w0 (sign: s^3 of ob3 along e_t + c w0 is a3 + c a2):";
for t in Ts do (kap := kappaOf t; e := betaP - t*alphaP; r := sPoly(t, kap, W#0, e);
   print("  t=" | toString t | " s-coeffs along w0 + s e'_t: " | toString first r | tm()));
); -- end main
if mode == "full" or mode == "td" then (
  -- T D check
  t := 2_K; kap := kappaOf t; e := beta - t*alpha;
  adjC := matrix table(3,3,(i,j) -> (-1)^(i+j) * det submatrix'(C, {j}, {i}));
  gensFull := flatten flatten table(3, 3, (i,j) -> apply(X, x -> (f_(0,i) * x * h_(0,j)))) | apply(flatten entries basis(2,S), q -> x7*q)
      | flatten apply(X, xj -> apply(X, xi -> xj * diff(xi, F)));
  VF = fold((a,b) -> a|b, apply(gensFull, vec));
  print("--- T D check: dim span(f E h^T, x7 S_2, J_3) = " | rank VF | ", inside T V: " | toString((L1||L2)*VF == 0));
  -- restricted: x0-part dC0 with tr(adjC dC0) = 0
  hyper = () -> (E := random(K^3,K^3); E - (trace(adjC*E)/trace(adjC*adjC_{0}*(matrix{{1_K,0,0}}))) * adjC_{0}*(matrix{{1_K,0,0}}));
  -- build restricted span explicitly: all generators except the 9 x0-generators f_i x0 h_j, plus the 8 hyperplane directions
  gx0 = flatten table(3,3,(i,j) -> f_(0,i)*x0*h_(0,j));
  others = select(gensFull, g -> not member(g, gx0));
  Ebasis = apply(8, i -> hyper());
  gR = others | apply(Ebasis, E -> (f * (x0 * sub(E,S)) * transpose h)_(0,0));
  VR = fold((a,b) -> a|b, apply(gR, vec));
  print("    dim restricted span (tr(adj C dC0) = 0) = " | rank VR);
  for i to 2 do (w := sum(gR, g -> random(K)*g); r := sPoly(t, kap, w, e);
     print("    random restricted element: psi_2 = s^2 coeff = " | toString((first r)#2) | " (s^0,s^1: " | toString take(first r,2) | ")" | tm()));
  Eo := adjC; -- tr(adjC adjC) generic nonzero
  w := (f * (x0 * sub(transpose adjC, S)) * transpose h)_(0,0);
  print("    tr(adjC * adjC^T... ) check: tr(adjC*transpose adjC) = " | toString trace(adjC*transpose adjC));
  r := sPoly(t, kap, w, e);
  print("    transversal element f (x0 adj(C)^T) h^T: psi_2 = " | toString((first r)#2) | tm());
);
print "done";
