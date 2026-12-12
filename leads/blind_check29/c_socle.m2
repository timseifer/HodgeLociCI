-- Blind check 29, claim C: socle functional of R/J on P*G1^2 (own code)
-- usage: M2 --script c_socle.m2 <p> <Fchoice> <seed>
args = drop(scriptCommandLine, 1);
p = value args#0; Fch = args#1; sd = value args#2;
setRandomSeed sd;
K = ZZ/p;
S = K[x0,x1,x2,x3,y0,y1,y2,y3, MonomialOrder => GRevLex];
X = {x0,x1,x2,x3}; Yv = {y0,y1,y2,y3};
rnd = d -> random(d, S);
psi = (if Fch == "F1" then apply(4, i -> X#i^3 + Yv#i^3)
  else if Fch == "F2" then (
     -- binary cubics c_nu(x_nu,y_nu) with integer coefficients, not divisible by x_nu, distinct roots
     cs := {{1,0,0,1},{2,1,-1,3},{1,-2,0,5},{3,0,1,-1}};
     apply(4, i -> (c := cs#i; c#0*X#i^3 + c#1*X#i^2*Yv#i + c#2*X#i*Yv#i^2 + c#3*Yv#i^3)))
  else if Fch == "F3" then apply(4, i -> X#i^3 + Yv#i^3 + Yv#((i+1)%4)^3)   -- turned out SINGULAR (vdim check fails); kept as a control of the check
  else if Fch == "F6" then {x0^3+y0^3+y1^3, x1^3+y1^3+y2^3, x2^3+y2^3+y3^3, x3^3+y3^3+y0*y1*y2}   -- coupled, not Thom-Sebastiani
  else if Fch == "F8" then apply(4, i -> X#i^3 + Yv#i^3 + ({2,3,-1,5})#i * Yv#((i+1)%4)^3)          -- cyclically coupled
  else error "unknown F");
F = sum(4, i -> X#i * psi#i);
J = ideal jacobian matrix{{F}};
t0 = cpuTime();
G = gb J;
stderr << ("F = " | Fch | " p = " | toString p | " seed = " | toString sd | " gb time " | toString(cpuTime() - t0)) << "   [t=" << toString(cpuTime()) << "]" << endl;
A = S/J;
stderr << ("dim = " | toString dim A | ", degree (vdim) = " | toString degree A) << "   [t=" << toString(cpuTime()) << "]" << endl;
assert(dim A == 0 and degree A == 3^8);
hf = apply(17, i -> hilbertFunction(i, A)); stderr << ("Hilbert function " | toString hf) << "   [t=" << toString(cpuTime()) << "]" << endl;
B16 = flatten entries basis(16, A);
assert(#B16 == 1);
use S; soc = lift(B16#0, S); stderr << ("socle monomial " | toString soc) << "   [t=" << toString(cpuTime()) << "]" << endl;
L = f -> coefficient(soc, f % G);
-- products reduced stepwise to keep sizes down
Lprod = fs -> L(fold((u, v) -> (u * v) % G, apply(fs, f -> f % G)));
-- T1: random P, a, b
for j from 1 to 4 do (
  a := apply(4, i -> rnd 1); b := apply(4, i -> rnd 3);
  G1 := sum(4, i -> X#i * b#i + a#i * psi#i);
  P := rnd 8;
  stderr << ("T1 L(P G1^2) = " | toString Lprod {P, G1, G1}) << "   [t=" << toString(cpuTime()) << "]" << endl;
);
-- T2: controls
for j from 1 to 4 do (
  Av := apply(8, i -> ((rnd 6) % G) * ((rnd 7) % G) % G);  -- random A_i, reduced mod J (L(A J_i) depends on A mod J only)
  e := sum(8, i -> Av#i * (J_i));
  stderr << ("T2 control L(sum A_i dF_i) = " | toString L(e) | " (must be 0)") << "   [t=" << toString(cpuTime()) << "]" << endl;
);
stderr << ("T2 control L(random dense deg 16, as product 8*8) = " | toString Lprod {rnd 8, rnd 8} | " (should be nonzero)") << "   [t=" << toString(cpuTime()) << "]" << endl;
-- T3: x0^2 * Q, x0*x1*Q
stderr << ("T3 L(x0^2 Q) = " | toString Lprod {x0^2, rnd 7, rnd 7}) << "   [t=" << toString(cpuTime()) << "]" << endl;
stderr << ("T3 L(x0 x1 Q) = " | toString Lprod {x0*x1, rnd 7, rnd 7}) << "   [t=" << toString(cpuTime()) << "]" << endl;
stderr << ("T3 L(psi0 psi1 Q) = " | toString Lprod {psi#0*psi#1, rnd 5, rnd 5}) << "   [t=" << toString(cpuTime()) << "]" << endl;
-- also: G1 with a = 0 (only x b terms) and with b = 0 (only a psi terms)
G1x = sum(4, i -> X#i * rnd 3); G1p = sum(4, i -> rnd 1 * psi#i);
stderr << ("T1b L(P (sum x b)^2) = " | toString Lprod {rnd 8, G1x, G1x}) << "   [t=" << toString(cpuTime()) << "]" << endl;
stderr << ("T1c L(P (sum a psi)^2) = " | toString Lprod {rnd 8, G1p, G1p}) << "   [t=" << toString(cpuTime()) << "]" << endl;
stderr << "done" << endl;
