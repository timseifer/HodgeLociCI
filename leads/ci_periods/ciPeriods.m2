-- ciPeriods.m2: period series of combinations of complete-intersection cycles along arcs, at ANY point, from
-- Grothendieck residues, via the all-order formula (D-ALL-ORDER-PERIOD-FORMULA; MOD p evidence + ARG).
-- AI-written, unreviewed. Load after the package:  needsPackage("HodgeLociCI", FileName => "M2/HodgeLociCI.m2"); load "leads/ci_periods/ciPeriods.m2";
--
-- A cycle is a triple (phi, psi, c): lists of forms with F0 = sum phi_nu psi_nu, and a coefficient c (the class is
-- sum c [Y]); residue sequences are (phi_0, psi_0, phi_1, psi_1, ...) in the given pair order.
-- For a form Q of the period degree d*k - (2k+2) (pole order k = n/2) and F = F0 + H,
--   Phi_Q(F0 + H) = kappa * k * sum_(j >= 1) (-1)^j / j! * R^delta_(j-1)(Q H^j),   R^delta = sum_i c_i R^(Y_i).
-- The functions below drop the common constant kappa * k.

ciComps = (m, parts) -> if parts == 1 then {{m}} else flatten apply(m+1, j -> apply(ciComps(m-j, parts-1), c -> prepend(j, c)));

-- R_m for one cycle: returns a function (m, f) -> R_m(f), caching one residue functional per exponent pattern
ciRm = (phi, psi) -> (
    cache := new MutableHashTable;
    RF := a -> (if not cache#?a then cache#a = residueFunctional(flatten apply(#phi, i -> {(phi#i)^(a#i+1), (psi#i)^(a#i+1)})); cache#a);
    (m, f) -> sum(ciComps(m, #phi), a -> (product(a, j -> j!)) * (RF a) f)
    );

-- the delta-combination: list of (phi, psi, c) -> function (m, f) -> sum_i c_i R^(i)_m(f)
ciRdelta = cycles -> (
    fs := apply(cycles, cy -> (ciRm(cy#0, cy#1), cy#2));
    (m, f) -> sum(fs, u -> u#1 * (u#0)(m, f))
    );

-- coefficients eps^1..eps^N of Phi_Q(F0 + H(eps)) (without the factor kappa k), H = sum_i eps^i Hs#(i-1)
-- returns a list (over Q in Qs) of lists of length N
ciPeriodSeries = (Rd, Qs, Hs, N) -> (
    S := ring first Qs; kk := coefficientRing S;
    e := getSymbol "eps"; Se := S[e]; E := Se_0;
    toSe := map(Se, S);
    H := sum(#Hs, i -> E^(i+1) * toSe(Hs#i));
    trunc := g -> sum(select(terms g, u -> degree(E, u) <= N), u -> u);
    -- powers H^j mod eps^(N+1), j = 1..N
    pows := new MutableList; pw := 1_Se;
    for j from 1 to N do (pw = trunc(pw * H); pows#j = pw);
    coef := (g, nn) -> sub(coefficient(E^nn, g + 0*E), S);  -- coefficient of eps^nn as an element of S
    apply(Qs, Q -> apply(toList(1..N), nn ->
        sum(toList(1..nn), j -> ((-1)^j / j!) * Rd(j-1, Q * coef(pows#j, nn)))))
    );
