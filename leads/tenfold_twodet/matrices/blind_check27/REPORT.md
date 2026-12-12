# Blind check 27: report

AI-written by an independent checker (Claude subagent), unreviewed, 30 Nov 2026. Saved verbatim in substance by the
coordinating agent (the subagent could not write this file itself). Own code only: `prep.py` (exact preprocessing,
Python fractions), `common.m2`, `c12.m2`, `c3.m2`, `c4.m2`, `hodge.m2` (Macaulay2 1.22), `parse_sv.py`; logs `log_*.txt`.
The checker did not open cm1..cm4_*.py, logs_cm2/3.txt, leads/third_order/ or HANDOFF section 2a. Pre-registration:
`PREREG.md`.

Tooling deviation: mpmath is not installed in this environment; all floating point was done in Macaulay2 over CC_850
(850 bits, about 256 digits, MPACK SVD). Data read as exact rationals: arc and periods over QQ(zeta_6) summed exactly at
eps; matrix decimals converted exactly. F_eps = sum x_i^3 - sum_(n<=30) eps^n T_n from arc_true_order31.txt (agrees with the
JSON "F" to 1e-247). psi_eps(m) = sum_(n=0..30) (a_n + b_n z) eps^n on the 330 quartic monomials. Singular values are of
unit-normalised generators unless "raw". Values below about 1e-250 are reported as 0 (arithmetic floor).

Everything below is NUMERICAL (three fixed eps, series cut at order 30) unless labelled otherwise.

## Claim 1: det A + det B = F_eps. CONFIRMED (NUMERICAL)

| eps | claimed | |detA+detB-F|/|F| | |det A|/|F| | |eps^31 T_31|/|F| |
|---|---|---|---|---|
| 1/400 | 2.8e-25 | 2.819e-25 | 1.56e18 | 1.5e-67 |
| 1/800 | 4.5e-30 | 4.473e-30 | 9.995e19 | 7.0e-77 |
| 1/1600 | 6.8e-35 | 6.836e-35 | 6.40e21 | 3.3e-86 |

The residual scales like eps^16; the two determinants cancel by 18 to 22 digits.

## Claim 2: tangent rank 56 / 56 / 112. CONFIRMED (NUMERICAL), with qualifications

Span of cof(M)_ij * x_k (the image of d(det) at M), generators normalised.

| eps | A: s56 / s57 | B: s56 / s57 | A+B (144): s112 / s113 | claimed s112 |
|---|---|---|---|---|
| 1/400 | 2.67e-7 / 0 | 3.09e-17 / 0 | 1.78e-26 / 0 | 2e-26 |
| 1/800 | 6.67e-8 / 0 | 4.80e-19 / 0 | 3.47e-29 / 0 | 4e-29 |
| 1/1600 | 1.67e-8 / 0 | 7.48e-21 / 0 | 6.76e-32 / 0 | 7e-32 |

- F lies in the span (s113 with F added: 4e-71 / 8e-83 / 1e-94).
- s112 scales like eps^9.00 (ratios 513, 513). Gap s112/s113 > 1e220: at F' = det A + det B the differential has rank 112.
- Caveat: s112 is BELOW the claim-1 residual at 1/400 (1.8e-26 vs 2.8e-25), 8x above at 1/800, 1000x above at 1/1600.
  "Not noise" rests on the clean eps^9 scaling (the residual scales like eps^16), not on a gap at each eps.
- "Rank 53 at B" (blind check 26) is a scaling artifact of raw generators (raw: s53/s54 = 5.0e-19/1.1e-45 at 1/800).
  Correction to the handoff wording: normalising the ROWS of B does not remove the spread; normalising the generator
  cubics does. Rank 56 at the arithmetic floor either way.
- Gauge: the 36 vectors E_ab A, A E_ab, E_ab B, B E_ab span 34 dimensions; 32 of them lie in the kernel of
  d(det A + det B) (that step is an identity, EXACT). 144 - 112 = 32.

## Claim 3: codim (I_T + J)_4 = 1, psi kills I_T. CONFIRMED (NUMERICAL)

I_T = 2x2 minors of rows 1,2 of A plus those of rows 1,2 of B (6 quadrics); the "all minors" reading cuts an empty set.
dim J_4 = 260 (R_4/J_4 of dim 70; Jacobian ring 1,8,28,56,70,56,28,8,1 EXACT at Fermat), dim (I_T)_4 = 175.
MOD 32003 at a random two-det cubic: Hilbert function of T 8, 30, 76, 155; codim (I_T+J)_3 = 13, (I_T+J)_4 = 1; dim 3,
degree 9.

| eps | s68 | s69 (claimed) | s70 (claimed) | det B accuracy | rows A, cols B: s70 |
|---|---|---|---|---|---|
| 1/400 | 5.3e-10 | 1.58e-10 | 1.31e-42 (2e-42) | 1.8e-43 | 1.01e-42 |
| 1/800 | 6.6e-11 | 2.47e-11 (3e-11) | 3.34e-49 (5e-49) | 4.5e-50 | 2.63e-49 |
| 1/1600 | 8.2e-12 | 3.09e-12 | 7.95e-56 (1e-55) | 1.1e-56 | 6.24e-56 |

- s69 ~ eps^2.7..3; gap s69/s70 = 1e32, 1e38, 1e44. s70 about 7x the det B accuracy (why the F-residual does not show
  here is a minor open point).
- psi on the 69 reduced directions: at most 4.1e-34 / 3.5e-40 / 6.6e-46 (rows A, cols B: 1.2e-34 / 2.2e-40 / 4.2e-46);
  1 on the 70th. psi on an orthonormal basis of I_T,4: 4.8e-29 / 3.8e-34 / 2.9e-39. psi kills J_4 to 3.5e-68 / 1.7e-77 /
  7.7e-87. Negative control (rows of A with a random C): s70 = 0.15, |phi(w_k)| up to 0.28.

## Claim 4: Hodge map of rank 8. CONFIRMED (NUMERICAL)

H: cubics (120) -> C^8, G -> (psi(G x_i))_i; vanishes on J_3, so R_3 (56) -> R_1^dual (8 = h^{4,2}).

| eps | s1..s7 | s8 (claimed) | noise (H on J_3) | |H on the 112-span| |
|---|---|---|---|---|
| 1/400 | 537.3 443.7 396.8 396.8 229.1 229.1 198.4 | 3.90e-4 (4e-4) | 3.3e-65 | 7.0e-23 |
| 1/800 | same | 9.74e-5 (1e-4) | 1.5e-74 | 1.1e-27 |
| 1/1600 | same | 2.44e-5 (2.4e-5) | 7.2e-84 | 1.7e-32 |

s8 ~ eps^2 exactly, about 1e60 above noise. Extra: ker H equals the 112-dim two-det tangent span to the residual level.

## Claim 5: the argument. PARTLY (ARG); missing items for PROVED listed

1. h^{6,0} = h^{5,1} = 0, h^{4,2} = 8, h^{3,3}_prim = 70: EXACT (Jacobian ring; Griffiths residues LIT). 120 - 8 = 112.
2. The Hodge locus germ is cut by 8 analytic equations with differential G -> psi(G R_1) (Carlson-Griffiths, LIT); rank 8
   (claim 4) gives a smooth codim-8 germ with tangent ker H. ARG + LIT; complete only together with claim 4.
3. Constant rank 112: sound ARG, but by semicontinuity (rank >= 112 nearby) plus the gauge bound (>= 32-dim kernel nearby)
   at ONE point. Correction: it is not justified by, and does not need, "constant rank at three points of an arc"; the
   three eps only give the scaling evidence (s112 ~ eps^9, s8 ~ eps^2), which shows both statements degenerate at eps = 0.
4. Image in the Hodge locus of [T] - 3h^3: ARG, assumes T flat in a neighbourhood (not checked); ([T]-3h^3)^2 = -12 uses
   T.T = 15 from the registry, not recomputed.
5. Primitive class of T proportional to psi: needs a LIT fact not stated in the claim: the functional of [Z]_prim kills
   I(Z)_4 + J_4. Known for complete intersections (Dan; Movasati-Villaflor); for this scroll T it must be cited or argued.
6. Equal dimensions => equal germs: sound once 2-5 hold at one and the same point.

Missing for PROVED (OPEN): (a) the same point: psi is at the truncated F_eps, T at F' = det A + det B (differ by 4.5e-30;
neither known to be exactly on the Hodge locus) -- needs a certified (A*, B*) (Kantorovich / interval Newton) or the
argument at F' with a certified transport; (b) certified error bounds (series tail, singular-value gaps); (c) the LIT item
of step 5 for T, and flatness of T; (d) germ at one eps -> "near the arc" -> "the component": needs rank 8 for all small
eps != 0 (checked at three), algebraicity of Hodge loci (Cattani-Deligne-Kaplan, LIT), irreducibility of the two-det
closure; (e) nothing at eps = 0 (s8, s112 -> 0); the flat limit of T stays open.

Verdict: "near the arc (eps != 0 small) the component of the Hodge locus of [P1]-[P2] through the arc equals the closure
of the two-determinant family" is a fair NUMERICAL + ARG statement supported at three eps; not PROVED.

Run times (nice 19, ulimit 2.5 GB): c12, c4 a few minutes each; c3 about 10 minutes per eps.
