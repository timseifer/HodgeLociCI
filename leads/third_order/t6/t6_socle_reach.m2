-- t6: do the products P*G1^2 (P of degree t, G1 = sum phi_nu b_nu + a_nu psi_nu) reach the socle of the Jacobian ring of F?
-- MOD p. AI-written, unreviewed. usage: M2 --script leads/third_order/t6/t6_socle_reach.m2 P SEED K D NTEST [ts]
-- optional "ts": psi_nu = x_nu^(d-1) + x_(k+1+nu)^(d-1) (Thom-Sebastiani F, smooth; "P*G1^2 not in J" is an open condition, so one
-- instance where it holds shows it for general (F, Y, a, b, P))
args = drop(scriptCommandLine, 1);
p = value args#0; sd = value args#1; k = value args#2; d = value args#3; ntest = value args#4;
setRandomSeed sd; kk = ZZ/p; n = 2*k + 2; R = kk[x_0..x_(n-1)];
phi = apply(k+1, i -> x_i); psi = if #args > 5 and args#5 == "ts" then apply(k+1, i -> x_i^(d-1) + x_(k+1+i)^(d-1)) else apply(k+1, i -> random(d-1, R));
F = sum(k+1, i -> phi#i * psi#i); J = ideal jacobian ideal F;
sig = n*(d-2); t = (k+1)*(d-2);
G = gb J;
stderr << "Jacobian ring: degree " << sig << " part has dim " << hilbertFunction(sig, R/J) << ", degree " << sig+1 << ": " << hilbertFunction(sig+1, R/J) << endl; cnt = 0;
for s from 1 to ntest do (
  av := apply(k+1, i -> random(1, R)); bv := apply(k+1, i -> random(d-1, R));
  G1 := sum(k+1, i -> phi#i * bv#i + av#i * psi#i);
  P := random(t, R);
  r := (P * G1^2) % G;
  if r != 0 then cnt = cnt + 1;
  );
stderr << "k=" << k << " d=" << d << " p=" << p << " seed=" << sd << ": P*G1^2 not in J for " << cnt << "/" << ntest << endl;
-- control: an element of J times anything is 0 mod J
stderr << "control (x_0^? * dF/dx_0 in J): " << toString((random(sig - d + 1, R) * diff(x_0, F)) % G) << endl;
