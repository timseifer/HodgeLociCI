# Exact order-30 data by CRT (29 Nov 2026)

Claude Opus 5.5 for Timothy Seifert. AI-written, unreviewed.
- `../arc_true_order31.txt`: T2's sixfold arc, terms T_1..T_31 over QQ(zeta_6). Built from 22 primes p = 1 mod 6
  (primes.txt minus the last two), at both embeddings zeta -> z_p and zeta -> z_p^5 (the second via the conjugated problem:
  plane roots 1 -> 5), each extended from the exact 25-term arc (`../arc_true_order25.txt`) to 31 terms by
  `../tools_agents/arcext.py`, then a + b zeta by CRT and rational reconstruction (`recon.py`). Checks: no
  reconstruction failure (largest numerator/denominator 36 digits, bound about 10^49); the two held-out primes agree at
  both embeddings on all 31 terms (their terms 1..25 are exact reductions of the exact arc). Label: EXACT by
  reconstruction (multi-modular; held-out check), not an exact solve.
- `../periods_deg4_order30.txt`: the periods of the 330 quartic monomials for P1 - P2 along that arc, orders 0..30, same
  format as `../periods_deg4_order19.txt`, from `../tools_agents/per330.py` per prime and embedding and `recon_per.py`.
  Checks: no failure (35 digits max), held-out mismatches 0, and orders 0..19 identical to the exact export
  `../periods_deg4_order19.txt` on all 6600 values.
Tools by subagents of this session: `../tools_agents/arcext.py` (low-memory mod-p arc extension; it replaced
mx3_extend_arc.m2, whose runs beyond 25 terms were dying of memory: every E_n was stored with parameter coefficients),
`per330.py` + `psi330.c` (mod-p export of the 330 quartic periods; validated against the mod-p M2 export to order 19).
Reproduce: `bash crt/run_crt.sh`, `bash crt/run_per.sh` (paths inside are absolute to the work folder; about 40 minutes),
then `python3 crt/recon.py 2 OUT` and `python3 crt/recon_per.py 2 OUT` in the work folder.
