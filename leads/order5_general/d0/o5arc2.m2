-- o5arc2.m2: o5arc.m2 (agent O5G) extended so that the T V component of T_1 is part of the freedom.
-- AI-written (agent O5D, 16 Dec 2026), unreviewed. MOD p. Load after ../o5engine.m2 and ../o5arc.m2 (reuses
-- o5Comb, o5MComb, o5SolveOnZ, o5LeftInverse, o5Note, JOINT).
-- Arc: T_1 = T1 + k_1 (k_1 in T1FREE = T V, global), T_i = Sol(K_i) + k_i (k_i in ker L, i >= 2).
-- Variation of K_n under T_i -> T_i + g: M_(n-i) g (header of o5engine.m2), now including i = 1.
-- At order n the admissible parameters keep orders 2..n-1 solvable to first order.
T1FREE = null;
o5Rebuild2 = (lam, SD, T1, ks, n) -> (
    T1e := T1 + (if ks#?1 then toPoly3(ks#1) else 0_S);
    o5Rebuild(lam, SD, T1e, new HashTable from select(pairs ks, u -> u#0 >= 2) , n));
o5Variation2 = (lam, L, SD, G, Lam, Ts, n) -> (
    (Kc, Mc) := o5Pieces(Ts, {}, toList(1..(n-1)));
    Ms := new HashTable from apply(toList(1..(n-1)), s -> (s, o5MComb(lam, Mc, s)));
    g1 := numcols T1FREE; g := numcols G; D := g1 + (n-2) * g;
    Z := id_(kk^D);
    blk := i -> if i == 1 then map(kk^g1, kk^D, (r, c) -> if c == r then 1_kk else 0_kk)
                else map(kk^g, kk^D, (r, c) -> if c == g1 + (i-2)*g + r then 1_kk else 0_kk);
    dT := new MutableHashTable;
    dT#1 = T1FREE * blk 1;
    for i from 2 to n - 1 do (
        dK := sum(toList(1..(i-1)), l -> Ms#(i-l) * dT#l);
        C := Lam * dK * Z;
        Z = Z * gens ker C;
        dT#i = o5SolveOnZ(SD, dK, Z, D) + G * blk i;
        );
    dKn := sum(toList(1..(n-1)), l -> Ms#(n-l) * dT#l);
    (dKn * Z, apply(toList(1..(n-1)), i -> (if i == 1 then T1FREE else G) * blk(i) * Z), Z));
o5RunArc2 = (lam, Ls, T1, N) -> (
    L := Ls#0 + lam * Ls#1; SD := o5SolveSetup L; G := lker L; Lam := leftKer L;
    ks := new MutableHashTable; logl := {};
    res := new MutableHashTable from {"status" => "ok", "order" => N};
    n := 2;
    while n <= N do (
        (Ts, Ks) := o5Rebuild2(lam, SD, T1, ks, n);
        r := Lam * Ks#n;
        if isZeroM r then (logl = o5Note(logl, "order " | toString n | ": solvable directly"); n = n + 1; continue);
        ks0 := new MutableHashTable from ks; out := "noconv"; Ts1 := Ts; Ks1 := Ks; r1 := r;
        for it from 1 to 6 do (
            (VK, kmaps, Z) := o5Variation2(lam, L, SD, G, Lam, Ts1, n);
            LamP := leftKer(L | VK);
            v := LamP * Ks1#n;
            if not isZeroM v then (out = ("notInSpan", v, LamP, VK); break);
            y := solve(Lam * VK, -r1);
            scan(#kmaps, j -> (i := j + 1; ks#i = (if ks#?i then ks#i else map(kk^220, kk^1, 0)) + kmaps#j * y));
            (Ts1, Ks1) = o5Rebuild2(lam, SD, T1, ks, n);
            r1 = Lam * Ks1#n;
            okLow := all(toList(2..(n-1)), m -> isZeroM(Lam * Ks1#m));
            logl = o5Note(logl, "order " | toString n | ": #params " | toString numcols Z | ", dim V_n mod im L " | toString(rank(L | VK) - rank L) | ", Newton step " | toString it | ", residual zero " | toString isZeroM r1 | ", lower orders ok " | toString okLow);
            if isZeroM r1 and okLow then (out = "fixed"; break);
            if not okLow then (out = "lowbroken"; break);
            );
        if out === "fixed" then (n = n + 1; continue);
        if instance(out, Sequence) then (
            res#"status" = "obstructed"; res#"order" = n; res#"value" = out#1; res#"LamP" = out#2; res#"VK" = out#3;
            (Ts, Ks) = o5Rebuild2(lam, SD, T1, ks, n);
            res#"Ks" = Ks; res#"Ts" = Ts;
            logl = o5Note(logl, "order " | toString n | ": obstructed modulo linear variations (dim V_n mod im L = "
                | toString(rank(L | out#3) - rank L) | ", #functionals " | toString numrows(out#2) | ")");
            break);
        scan(keys ks, k -> remove(ks, k)); scan(keys ks0, k -> ks#k = ks0#k);
        res#"status" = "undecided"; res#"order" = n;
        logl = o5Note(logl, "order " | toString n | ": in the linear span but Newton did not converge (" | toString out | ")");
        break);
    if res#"status" == "ok" then ((Ts, Ks) := o5Rebuild2(lam, SD, T1, ks, N); res#"Ts" = Ts; res#"Ks" = Ks);
    res#"ks" = ks; res#"log" = logl; res#"L" = L; res#"Lam" = Lam;
    res);
