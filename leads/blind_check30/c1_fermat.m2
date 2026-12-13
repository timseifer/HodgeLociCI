-- Blind check 30, claim 1: I_m = kappa k!/(k+m)! R_m at the Fermat point, own residues.
-- usage: M2 --script c1_fermat.m2 <p> <d> <k> <mmax> <seed> <nform>
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/blind_check30/res30.m2";
args = drop(scriptCommandLine, 1);
p = value args#0; d = value args#1; k = value args#2; mmax = value args#3; sd = value args#4; nform = value args#5;
setRandomSeed sd;
n = 2*k + 2; t = (k+1)*(d-2); soc = (2*k+2)*(d-2);
S = fermatRing(d, 2*k, p); z = fermatRoot S; K = coefficientRing S;
X = apply(n, i -> S_i);
Lsp = apply(k+1, nu -> {2*nu, 2*nu+1, 1});
P = fermatPeriodPolynomial(S, Lsp);
phi = apply(k+1, nu -> X#(2*nu) - z*X#(2*nu+1));
psi = apply(k+1, nu -> (q := (X#(2*nu)^d + X#(2*nu+1)^d) // phi#nu; assert(q * phi#nu == X#(2*nu)^d + X#(2*nu+1)^d); q));
F = sum(k+1, nu -> phi#nu * psi#nu); assert(F == sum(X, x -> x^d));
-- also check P = det Jac(phi_0, psi_0, ...)
assert(P == det(jacobian matrix{flatten apply(k+1, nu -> {phi#nu, psi#nu})}, Strategy => Cofactor));
tm = () -> " [cpu " | toString(round(10*cpuTime())/10.) | "s]";
print("p=" | p | " d=" | d | " k=" | k | " t=" | t | " socle=" | soc | " z=" | toString z | " P = det Jac: ok" | tm());
-- full n-variable residue data, block-diagonal Jacobian determinant
blockDet = (a) -> product(k+1, nu -> (u := phi#nu^(a#nu+1); w := psi#nu^(a#nu+1);
     det matrix{{diff(X#(2*nu), u), diff(X#(2*nu+1), u)}, {diff(X#(2*nu), w), diff(X#(2*nu+1), w)}}));
RDcache = new MutableHashTable;
getRD = a -> (if not RDcache#?a then RDcache#a = resData(flatten apply(k+1, nu -> {phi#nu^(a#nu+1), psi#nu^(a#nu+1)}), JacDet => blockDet a, Check => (sum a <= 2)); RDcache#a);
Rm = (m, f, wt) -> sum(compositions'(k+1, m), a -> (wt a) * resVal(getRD a, f));
fact = a -> product(a, i -> i!);
one = a -> 1;
-- factorised path: binary residues
T = K[u0, u1]; phiT = u0 - z*u1; psiT = (u0^d + u1^d) // phiT;
R2cache = new MutableHashTable;
res2 = (a, i, j) -> (if not R2cache#?a then R2cache#a = resData({phiT^(a+1), psiT^(a+1)});
     resVal(R2cache#a, u0^i * u1^j));
RmFact = (m, f) -> sum(listForm f, (ex, c) -> (
     as := apply(k+1, nu -> (s := ex#(2*nu) + ex#(2*nu+1) + 2; if s % d != 0 then -1 else s // d - 1));
     if any(as, a -> a < 0) or sum as != m then 0_K else
     c * fact(as) * product(k+1, nu -> res2(as#nu, ex#(2*nu), ex#(2*nu+1)))));
Im = (m, f) -> fermatPeriodGD(P, f, k+1+m);
-- forms
Pmons = apply(listForm P, (ex, c) -> ex);
mon = ex -> product(n, i -> X#i^(ex#i));
typeI = m -> (r := apply(Pmons#(random(#Pmons)), e -> d - 2 - e);
     for s from 1 to m do (j := random n; r = apply(n, i -> if i == j then r#i + d else r#i)); mon r);
randMon = deg -> (v := new MutableList from toList(n:0); for s from 1 to deg do (i := random n; v#i = v#i + 1); mon toList v);
lowMon = deg -> (-- all exponents <= d-2, degree deg, if possible
     if deg > n*(d-2) then return null;
     v := new MutableList from toList(n:0); cnt := 0;
     while cnt < deg do (i := random n; if v#i < d-2 then (v#i = v#i + 1; cnt = cnt + 1)); mon toList v);
f0 = typeI 0;
kap = Im(0, f0) / Rm(0, f0, fact);
print("kappa = " | toString kap | " (fitted at m=0 on " | toString f0 | ")" | tm());
for m from 0 to mmax do (
  deg := t + m*d;
  forms := apply(nform, i -> ("I", typeI m)) | apply(nform, i -> ("mix", sum(3, s -> random(K) * typeI m) + random(K) * randMon deg))
           | apply(nform, i -> ("rand", randMon deg));
  lm := lowMon deg;
  if lm =!= null then forms = forms | apply(nform, i -> ("low", lowMon deg));
  cst := kap * k! / (k+m)!;
  stats := new MutableHashTable;
  for fr in forms do (
    (ty, f) := fr;
    iv := Im(m, f); rv := Rm(m, f, fact); rf := RmFact(m, f);
    r1 := Rm(m, f, one);
    ok := (iv == cst * rv); okF := (rv == rf);
    c1 := (iv == cst * r1); c2 := (iv == kap / m! * rv);
    key := ty;
    if not stats#?key then stats#key = {0,0,0,0,0,0};
    stats#key = stats#key + {1, if ok then 1 else 0, if iv != 0 then 1 else 0, if okF then 1 else 0, if c1 then 1 else 0, if c2 then 1 else 0};
    if not ok or not okF then print("  MISMATCH m=" | m | " type " | ty | " f=" | toString f | " I=" | toString iv | " R=" | toString rv | " Rfact=" | toString rf);
  );
  for key in sort keys stats do (s := stats#key;
    print("m=" | m | " deg=" | deg | (if deg < soc then " (BELOW socle " else if deg == soc then " (AT socle " else " (above socle ") | soc | ") type " | key
      | ": tests " | s#0 | ", I=c R " | s#1 | ", I!=0 " | s#2 | ", full=factorised " | s#3 | ", ctrl weights1 equal " | s#4 | ", ctrl 1/m! equal " | s#5 | tm()));
);
print "done";
