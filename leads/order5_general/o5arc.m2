-- o5arc.m2: order-by-order arc solver with the linearised freedom of earlier kernel choices. MOD p.
-- AI-written (agent O5G), unreviewed. Load after o5engine.m2 and o5InitBases; needs Ls (= o5Lmats()).
-- Arc: T_1 fixed; T_i = Sol(K_i) + k_i (k_i in ker L, i >= 2). At order n: c_n = K_n - L T_n.
-- If Lam K_n != 0 (Lam = all functionals vanishing on im L), the first-order variations of K_n under the kernel
-- choices k_2..k_(n-1), restricted to those that keep orders < n solvable to first order, form V_n. If
-- Lam K_n lies in Lam V_n, the choices are corrected (Newton step, rebuilt exactly, at most 4 steps); otherwise the
-- arc is obstructed at order n "modulo linear variation of earlier choices", value = Lam' K_n with Lam' the
-- functionals vanishing on im L + V_n.

o5Comb = (lam, Kc, n) -> matrix transpose {Kc#(0, n) + apply(Kc#(1, n), u -> lam * u)};
o5MComb = (lam, Mc, s) -> Mc#(0, s) + lam * Mc#(1, s);

-- rebuild T_2..T_(n-1) from T_1 and kernel choices ks (hash i -> column vector), return Ts and the K-vectors
o5Rebuild = (lam, SD, T1, ks, n) -> (
    Ts := {T1}; Ks := new MutableHashTable;
    for m from 2 to n do (
        (Kc, Mc) := o5Pieces(Ts, {m}, {});
        Ks#m = o5Comb(lam, Kc, m);
        if m < n then (
            -- particular solution: the joint one (both cycles' equations, i.e. an arc staying in V) if it exists
            KJ := matrix transpose {Kc#(0, m)} || matrix transpose {Kc#(1, m)};
            part := if JOINT =!= null and isZeroM((JOINT#1) * KJ) then o5Solve(JOINT#0, KJ) else o5Solve(SD, Ks#m);
            v := part + (if ks#?m then ks#m else map(kk^220, kk^1, 0));
            Ts = append(Ts, toPoly3 v)));
    (Ts, Ks));

-- variation space at order n for the arc Ts (T_1..T_(n-1)); returns (VK matrix 45 x r, map from params to
-- kernel choices: list over i = 2..n-1 of 220 x r matrices)
o5Variation = (lam, L, SD, G, Lam, Ts, n) -> (
    (Kc, Mc) := o5Pieces(Ts, {}, toList(1..(n-2)));
    Ms := new HashTable from apply(toList(1..(n-2)), s -> (s, o5MComb(lam, Mc, s)));
    g := numcols G; D := (n-2) * g;
    Z := id_(kk^D);                                  -- admissible parameter subspace (columns)
    blk := i -> (map(kk^g, kk^D, (r, c) -> if c == (i-2)*g + r then 1_kk else 0_kk));   -- y_i from Y
    dT := new MutableHashTable;                      -- dT#i : 220 x D (in Y coordinates, before restriction)
    for i from 2 to n - 1 do (
        dK := if i == 2 then map(kk^45, kk^D, 0) else sum(toList(2..(i-1)), l -> Ms#(i-l) * dT#l);
        if i > 2 then (
            C := Lam * dK * Z;
            Z = Z * gens ker C;
            );
        -- on the current subspace Z, dK is in im L: particular solve column-wise in Y coordinates via Z
        dT#i = (if i == 2 then map(kk^220, kk^D, 0) else o5SolveOnZ(SD, dK, Z, D)) + G * blk i;
        );
    dKn := sum(toList(2..(n-1)), l -> Ms#(n-l) * dT#l);
    (dKn * Z, apply(toList(2..(n-1)), i -> G * blk(i) * Z), Z));
-- solve L X = dK Z, expressed back in Y coordinates via a left inverse of Z (Z has full column rank)
o5SolveOnZ = (SD, dK, Z, D) -> (
    if numcols Z == 0 then return map(kk^220, kk^D, 0);
    X := o5Solve(SD, dK * Z);                       -- 220 x r
    Zl := o5LeftInverse Z;                          -- r x D with Zl Z = id
    X * Zl);
o5LeftInverse = Z -> (
    R := random(kk^(numcols Z), kk^(numrows Z));
    inverse(R * Z) * R);

-- run the arc: returns hash table with "status" ("ok to N" or "obstructed"), "order", "Ts", "Ks", "value", "LamP",
-- "VK" (variation space at the obstructed order), "log" (list of strings)
TVFREE = null; JOINT = null;
o5Note = (l, s) -> (<< "  ~ " << s << "  [cpu " << cpuTime() << "]" << endl << flush; append(l, s));
-- call o5SetJoint Ls to enable the joint particular solution
o5SetJoint = Ls -> (JOINT = (o5SolveSetup(Ls#0 || Ls#1), leftKer(Ls#0 || Ls#1)));
o5RunArc = (lam, Ls, T1, N) -> (
    L := Ls#0 + lam * Ls#1; SD := o5SolveSetup L; G := lker L; Lam := leftKer L;
    ks := new MutableHashTable; logl := {};
    res := new MutableHashTable from {"status" => "ok", "order" => N};
    n := 2;
    while n <= N do (
        (Ts, Ks) := o5Rebuild(lam, SD, T1, ks, n);
        r := Lam * Ks#n;
        if isZeroM r then (logl = o5Note(logl, "order " | toString n | ": solvable directly"); n = n + 1; continue);
        if n == 2 then (
            res#"status" = "obstructed"; res#"order" = 2; res#"value" = r; res#"LamP" = Lam; res#"Ks" = Ks; res#"Ts" = Ts;
            res#"VK" = map(kk^45, kk^0, 0);
            logl = o5Note(logl, "order 2: obstructed (no freedom)"); break);
        -- freedom: kernel choices first inside T V (global TVFREE, if set), then in all of ker L
        attempt := Gx -> (
            ks0 := new MutableHashTable from ks; out := "noconv"; Ts1 := Ts; Ks1 := Ks; r1 := r;
            for it from 1 to 4 do (
                (VK, kmaps, Z) := o5Variation(lam, L, SD, Gx, Lam, Ts1, n);
                LamP := leftKer(L | VK);
                v := LamP * Ks1#n;
                if not isZeroM v then (out = ("notInSpan", v, LamP, VK); break);
                y := solve(Lam * VK, -r1);
                scan(#kmaps, j -> (i := j + 2; ks#i = (if ks#?i then ks#i else map(kk^220, kk^1, 0)) + kmaps#j * y));
                (Ts1, Ks1) = o5Rebuild(lam, SD, T1, ks, n);
                r1 = Lam * Ks1#n;
                okLow := all(toList(2..(n-1)), m -> isZeroM(Lam * Ks1#m));
                logl = o5Note(logl, "order " | toString n | ": freedom dim " | toString numcols Gx | ", Newton step " | toString it | ", residual zero " | toString isZeroM r1 | ", lower orders ok " | toString okLow);
                if isZeroM r1 and okLow then (out = "fixed"; break);
                );
            if out =!= "fixed" then (scan(keys ks, k -> remove(ks, k)); scan(keys ks0, k -> ks#k = ks0#k));
            out);
        a1 := if TVFREE =!= null then attempt TVFREE else "skip";
        a2 := if a1 === "fixed" then "fixed" else attempt G;
        if a2 === "noconv" then (res#"status" = "undecided"; res#"order" = n; logl = o5Note(logl, "order " | toString n | ": in the linear span of the variations but Newton did not converge"); break);
        if instance(a2, Sequence) then (
            res#"status" = "obstructed"; res#"order" = n; res#"value" = a2#1; res#"LamP" = a2#2; res#"VK" = a2#3;
            res#"Ks" = Ks; res#"Ts" = Ts;
            logl = o5Note(logl, "order " | toString n | ": obstructed modulo linear variations in ker L (dim V_n mod im L = "
                | toString(rank(L | a2#3) - rank L) | ", #functionals " | toString numrows(a2#2) | ")");
            break);
        if res#"status" == "obstructed" then break;
        n = n + 1);
    if res#"status" == "ok" then (
        (Ts, Ks) := o5Rebuild(lam, SD, T1, ks, N);
        res#"Ts" = Ts; res#"Ks" = Ks);
    res#"ks" = ks; res#"log" = logl; res#"L" = L; res#"Lam" = Lam;
    res);
