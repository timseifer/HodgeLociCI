-- HodgeLociCI/Periods.m2
-- Item 5: period series of combinations of complete-intersection cycles along arcs, at ANY point (not only at
-- Fermat points), from Grothendieck residues, via the all-order period formula (registry entry
-- D-ALL-ORDER-PERIOD-FORMULA: PAPER_ARGUMENT_AI with MOD p evidence; AI-written, unreviewed).
-- Moved here from leads/ci_periods/ciPeriods.m2 (functions ciRm, ciRdelta, ciPeriodSeries there; that file is kept
-- unchanged for the session scripts that load it). Private helpers of this file are prefixed with `hp`.

export {
    "cycleResidueSeries", "combinationResidueSeries", "residuePeriodSeries"
    }

-- compositions of m into `parts` non-negative parts
hpComps = (m, parts) -> if parts == 1 then {{m}} else
    flatten apply(m + 1, j -> apply(hpComps(m - j, parts - 1), c -> prepend(j, c)));

hpCheckPairs = (phi, psi) -> (
    if #phi == 0 or #phi != #psi then error "expected two non-empty lists phi, psi of the same length";
    S := ring first phi;
    if not all(phi | psi, g -> instance(g, RingElement) and ring g === S) then
        error "phi and psi must lie in one polynomial ring";
    S
    );

-- R_m for one cycle F0 = sum phi_nu psi_nu: returns the function (m, f) -> R_m(f),
-- R_m(f) = sum_{|a| = m} a! Res[f / (phi_nu^(a_nu+1), psi_nu^(a_nu+1))_nu], caching one residue functional per a.
cycleResidueSeries = method()
cycleResidueSeries(List, List) := (phi, psi) -> (
    hpCheckPairs(phi, psi);
    cache := new MutableHashTable;
    RF := a -> (
        if not cache#?a then
            cache#a = residueFunctional flatten apply(#phi, i -> {(phi#i)^(a#i + 1), (psi#i)^(a#i + 1)});
        cache#a);
    (m, f) -> sum(hpComps(m, #phi), a -> (product(a, j -> j!)) * (RF a) f)
    );

-- R^delta = sum_i c_i R^(Y_i) for a list of cycles (phi, psi, c)
combinationResidueSeries = method()
combinationResidueSeries List := cycles -> (
    if #cycles == 0 then error "expected a non-empty list of cycles (phi, psi, c)";
    fs := apply(cycles, cy -> (
        if not (instance(cy, Sequence) or instance(cy, List)) or #cy != 3 then
            error "each cycle must be a triple (phi, psi, c)";
        (cycleResidueSeries(toList cy#0, toList cy#1), cy#2)));
    (m, f) -> sum(fs, u -> u#1 * (u#0)(m, f))
    );

-- coefficients of eps^1..eps^N of Phi_Q(F0 + H(eps)), H = sum_i eps^i Hs#(i-1), without the factor kappa * k:
--   Phi_Q(F0 + H) = kappa k sum_{j >= 1} (-1)^j / j! R^delta_{j-1}(Q H^j).
residuePeriodSeries = method()
residuePeriodSeries(List, List, List, ZZ) := (cycles, Qs, Hs, N) -> (
    if N < 1 then error "the order N must be at least 1";
    if #Qs == 0 then error "expected a non-empty list of forms Q";
    Rd := combinationResidueSeries cycles;
    S := ring first Qs; kk := coefficientRing S;
    e := getSymbol "eps"; Se := S[e]; E := Se_0;
    toSe := map(Se, S);
    H := sum(#Hs, i -> E^(i + 1) * toSe(Hs#i));
    trunc := g -> sum(select(terms g, u -> degree(E, u) <= N), u -> u);
    pows := new MutableList; pw := 1_Se;
    for j from 1 to N do (pw = trunc(pw * H); pows#j = pw);
    coef := (g, nn) -> sub(coefficient(E^nn, g + 0 * E), S);
    ser := apply(Qs, Q -> apply(toList(1..N), nn ->
        sum(toList(1..nn), j -> ((-1)^j / j!) * Rd(j - 1, Q * coef(pows#j, nn)))));
    vanish := position(toList(1..N), nn -> any(ser, l -> l#(nn - 1) != 0));
    arith := if char kk == 0 then "EXACT over " | toString kk else "MOD p (p = " | toString char kk | ")";
    new HashTable from {
        "series" => ser,
        "forms" => Qs,
        "order" => N,
        "vanishingOrder" => if vanish === null then N else vanish,
        "firstNonzeroOrder" => if vanish === null then null else vanish + 1,
        "label" => "PAPER ARGUMENT (AI, unreviewed): all-order period formula (registry D-ALL-ORDER-PERIOD-FORMULA); "
            | "common factor kappa*k omitted; arithmetic " | arith
        }
    );
