-- copy of ../hess_shape.m2 for the points of d0point.m2 (agent O5D)
-- shape of the order-2 Hessian on the excess at a point, in lambda: e_lam = beta - lam alpha with alpha in T V_P2,
-- beta in T V_P1, L1 alpha = L2 beta (lambda-independent), and the 25 lambda-independent functionals Lfix
-- (annihilating im L1 + im L2). Prediction of D-CUBIC-EIGHTFOLD-INVARIANT (Theorem C): the vector is a fixed vector
-- times a scalar with a zero at lambda = 1. MOD p. AI-written (agent O5G). usage: hess_shape.m2 MODE p seed
args = drop(scriptCommandLine, 1); MODE = args#0; p = value args#1; sd = value args#2;
needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2");
load "leads/order5_general/d0/d0point.m2"; load "leads/order5_general/o5engine.m2";
o5InitBases QsSel; Ls = o5Lmats(); L1 = Ls#0; L2 = Ls#1;
pr = s -> (<< s << endl << flush);
TV = lker(L1 || L2); K1 = lker L1; K2 = lker L2;
Sol = lker(L1 * K2 | - L2 * K1);
pick = null;
for j from 0 to numcols Sol - 1 do (a := K2 * (Sol^(toList(0..numcols K2 - 1)))_{j}; b := K1 * (Sol^(toList(numcols K2..numrows Sol - 1)))_{j};
    if rank(TV | a) > numcols TV then (pick = (a, b); break));
(al, be) = pick; alpha = toPoly3 al; beta = toPoly3 be;
Lfix = leftKer(L1 | L2);
pr("POINT " | MODE | " p=" | toString p | " seed=" | toString sd | "; #Lfix = " | toString numrows Lfix);
-- R^(i)_1(Q f) pieces for f in {alpha^2, alpha beta, beta^2}: K_2 with T_1 = f-generating arcs is quadratic; use
-- polarisation: K_2(T) = (1/2) R_1(Q T^2) per cycle
k2 = T -> (Kc := first o5Pieces({T}, {2}, {}); (matrix transpose {Kc#(0,2)}, matrix transpose {Kc#(1,2)}));
(Aa1, Aa2) = k2 alpha; (Bb1, Bb2) = k2 beta; (Ab1, Ab2) = k2(alpha + beta);
Xab1 = Ab1 - Aa1 - Bb1; Xab2 = Ab2 - Aa2 - Bb2;    -- = R_1(Q alpha beta) per cycle
H = lm -> (l := promote(lm, kk); Lfix * ((Bb1 + l*Bb2) - l*(Xab1 + l*Xab2) + l^2*(Aa1 + l*Aa2)));
vals = apply({2, 3, -1, 1/2, -2, 5/3, 1, 7}, lm -> (lm, H lm));
ref = (vals#0)#1;
scan(vals, u -> pr("lambda=" | toString u#0 | ": zero " | toString isZeroM(u#1) | ", rank [ref|H] " | toString rank(ref | u#1)
    | (if not isZeroM ref and not isZeroM(u#1) then (i := first select(numrows ref, r -> ref_(r,0) != 0); ", ratio to lambda=2: " | toString(((u#1)_(i,0)) / (ref_(i,0)))) else "")));
-- polynomial in lambda of degree <= 3 per component: test H(lam) = lam (lam - 1) c? compute H(lam)/(lam(lam-1))
scan(select(vals, u -> u#0 != 1 and u#0 != 0), u -> (l := promote(u#0, kk); pr("  H/(lam(lam-1)) at " | toString u#0 | " equals H/(lam(lam-1)) at 2: " | toString(((1/(l*(l-1))) * u#1) == (1/2_kk) * ref))));
pr "HESS_SHAPE DONE";
