-- Blind check 30, claim 2: Res[P/(phi+e a, psi+e b)] = sum_j (-1)^j/j! R_j(P (F_e-F)^j) through e^M, own code.
-- usage: M2 --script c2_transport.m2 <p> <k> <d> <M> <seed> <nP> <degphi>
-- LHS by linear algebra over ZZ/p[e]/(e^(M+1)) in degree t (no Lemma E); RHS with the own residue code res30.m2.
load "leads/blind_check30/res30.m2";
args = drop(scriptCommandLine, 1);
p = value args#0; k = value args#1; d = value args#2; M = value args#3; sd = value args#4; nP = value args#5; dphi = value args#6;
setRandomSeed sd;
K = ZZ/p; n = 2*k + 2; t = (k+1)*(d-2);
tm = () -> " [cpu " | toString(round(10*cpuTime())/10.) | "s]";
S = K[x_0..x_(n-1)];
-- Y: linear (phi_nu = x_nu) or complete intersection (dphi >= 2: phi_nu random of degree dphi)
phi = apply(k+1, nu -> if dphi == 1 then x_nu else random(dphi, S));
psi = apply(k+1, nu -> random(d - dphi, S));
a = apply(k+1, nu -> random(dphi, S)); b = apply(k+1, nu -> random(d - dphi, S));
g = flatten apply(k+1, nu -> {phi#nu, psi#nu}); h = flatten apply(k+1, nu -> {a#nu, b#nu});
G1 = sum(k+1, nu -> phi#nu * b#nu + a#nu * psi#nu); G2 = sum(k+1, nu -> a#nu * b#nu);
pd = product(g, f -> first degree f);
print("p=" | p | " k=" | k | " d=" | d | " deg phi=" | dphi | " t=" | t | " M=" | M | " seed=" | sd | tm());
-- ---------- LHS: Taylor coefficients of r(e) by linear algebra ----------
Se = K[e, x_0..x_(n-1), Degrees => {{1,0}} | toList(n:{0,1})];
toSe = map(Se, S, drop(gens Se, 1));
ge = apply(2*k+2, i -> toSe(g#i) + e * toSe(h#i));
-- Jacobian determinant in x only: rows = generators (sequence order), columns = x_0..x_(n-1)
Jace = det(matrix apply(ge, f -> apply(n, i -> diff(Se_(i+1), f))), Strategy => Cofactor);
monsT = flatten entries basis(t, S); N = #monsT;
idx = new HashTable from apply(N, i -> monsT#i => i);
-- vector of an element of Se (x-degree t) truncated at e^M
vecOf = f -> (v := new MutableList from toList((M+1)*N : 0_K);
   for tm' in listForm f do ((ex, c) := tm'; s := ex#0; if s <= M then (mo := product(n, i -> S_i^(ex#(i+1))); v#(s*N + idx#mo) = v#(s*N + idx#mo) + c));
   toList v);
cols = {};
for i from 0 to 2*k+1 do (
   dg := first degree g#i;
   for mu in flatten entries basis(t - dg, S) do for s from 0 to M do cols = append(cols, vecOf(e^s * toSe(mu) * ge#i)));
Wmat = transpose matrix(K, cols);
rW = rank Wmat;
Jcols = apply(M+1, s -> vecOf(e^s * Jace));
A = Wmat | transpose matrix(K, Jcols);
rA = rank A;
print("LHS: dim V = " | (M+1)*N | ", rank W = " | rW | " (expect " | (M+1)*(N-1) | "), rank W+Jac = " | rA | " (expect " | (M+1)*N | ")" | tm());
assert(rW == (M+1)*(N-1) and rA == (M+1)*N);
lhsCoeffs = Pf -> (sol := solve(A, transpose matrix(K, {vecOf(toSe Pf)}));
   apply(M+1, s -> pd * sol_(numcols Wmat + s, 0)));
-- ---------- RHS ----------
RDc = new MutableHashTable;
getRD = al -> (if not RDc#?al then RDc#al = resData(flatten apply(k+1, nu -> {phi#nu^(al#nu+1), psi#nu^(al#nu+1)}), Check => (sum al <= 2)); RDc#al);
Rj = (j, L, wt) -> sum(compositions'(k+1, j), al -> (wt al) * resVal(getRD al, L));
fact = al -> product(al, i -> i!); one = al -> 1;
-- coefficient of e^s in sum_j c_j R_j(P D^j), D = e G1 + e^2 G2, with weights w(j) and residue weights
rhsCoeff = (Pf, s, cj, wt) -> sum(toList(ceiling(s/2)..s), j -> (i := s - j; if i > j then 0_K else
     cj(j) * binomial(j, i) * Rj(j, {Pf} | toList((2*j - s):G1) | toList(i:G2), wt)));
-- check also Jac: r(e) at e = 0 must give pd on Jac_0
stats = new MutableHashTable;
for tr from 1 to nP do (
   Pf := random(t, S);
   L := lhsCoeffs Pf;
   for s from 0 to M do (
     pr := rhsCoeff(Pf, s, j -> (-1)^j / j!, fact);
     c1 := rhsCoeff(Pf, s, j -> (-1)^j, fact);         -- control: drop 1/j!
     c2 := rhsCoeff(Pf, s, j -> (-1)^j / j!, one);     -- control: weights a! -> 1
     key := s; if not stats#?key then stats#key = {0,0,0,0,0};
     stats#key = stats#key + {1, if L#s == pr then 1 else 0, if L#s != 0 then 1 else 0, if L#s == c1 then 1 else 0, if L#s == c2 then 1 else 0};
     if L#s != pr then print("  MISMATCH s=" | s | " lhs=" | toString(L#s) | " rhs=" | toString pr);
   );
   print("  P #" | tr | " done" | tm());
);
for s in sort keys stats do (st := stats#s;
  print("e^" | s | ": tests " | st#0 | ", LHS=RHS " | st#1 | ", LHS!=0 " | st#2 | ", ctrl no-1/j! equal " | st#3 | ", ctrl weights-1 equal " | st#4));
print "done";
