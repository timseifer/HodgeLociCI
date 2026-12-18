# Cold read of note 3 (papers/paper3.tex, version 21, frozen), 18 Dec 2026

Claude Opus 5.5 for Timothy Seifert, one reader, AI. Not a human review. Purpose: O-CITED-INPUTS-AND-HUMAN-REVIEW
records that versions 15-21 were never re-read end to end and that the cited analytic inputs were never opened.
This is a line-by-line check of the core, in the order note 3 proposes for a specialist (its section 'Open points').

## Cited input opened: the period formula (PF)

Villaflor Loyola, arXiv:1812.03964v5 (30 Mar 2021; DOI 10.1007/s00229-021-01290-x), read through a web-fetch tool
from the arXiv PDF (not as raw text), 18 Dec 2026:
- Theorem 2 (the period formula): X = {F = 0} smooth of degree d, n even; Z = V(f_1, ..., f_{n/2+1}) a complete
  intersection in X with F = sum f_i g_i, deg g_i = d - deg f_i. Z is NOT required to be smooth or reduced; the
  identity is stated at every smooth X (proof by perturbation and continuity). Formula: the integral over Z of
  res(P Omega / F^{n/2+1}) equals (2 pi i)^{n/2}/(n/2)! times c (d-1)^{n+2}, where P det Jac(H) = c det Hess(F)
  modulo the Jacobian ideal and H = (f_1, g_1, f_2, g_2, ...) INTERLEAVED.
- Proposition 5 (cup product): constant -(2 pi i)^n d / ((n/2)!)^2 times c (d-1)^{n+2}.
- Theorem 3 (two linear cycles) is at the Fermat point; Theorem 4 at a general member, same bound m < n/2 - d/(d-2).

Comparison with note 3: (PF) and Lemma PF are consistent with this statement in every point used. Note 3 works
with residues in BLOCK order (phi; psi) and puts the reordering sign into kappa, whose sign and value no result uses.
The theorem numbers, the cup-product constant -d (2 pi i)^{2k}/(k!)^2 and the reading of Theorems 3, 4 agree.
Observation: Villaflor Loyola's formula gives one universal constant for all degree patterns, so it independently
confirms Lemma PF(1), (4) and also gives kappa(X, Y_1) = kappa(X, Y_2) when tau < 0, where note 3 leaves that equality
unproved (unused there).

## Checked line by line (no error found)

- Section 1: statements of Theorems 1-3 and Corollary 4 (lines 164-293).
- Lemma PF (lines 434-525): (1) annihilator argument; (2) self-intersection via the normal bundle sequence; (3) the
  epsilon^2 coefficient -k pi(QH) + k(k+1)/2 phi(QG^2), the congruence G^2 = 2 alpha_nu beta_nu phi_nu psi_nu modulo
  Phi_(nu), and the spanning [(phi,psi)^2]_{t+d} = S_{t+d} (uses kd - 2k - 2 >= 0 and all degrees < d); (4) the
  derivative argument for the constancy of kappa, incl. the residue-derivative rule from the transformation law.
- Lemmas alg, T, mu, det (lines 534-619): regular sequences, tangent spaces, the modular-law step, the sign (-1)^c
  from c block transpositions, kappa_1 = kappa_2 via Theorem 1.
- Theorem 1 (lines 621-656): Northcott-Wiebe and linkage give [V(p,q)] = [Y_1] + [R]; the chain Theta_i with
  F = h_i q_i on C_i gives [V(p,q)] = sum (-1)^i m_i eta^k + (-1)^c [Y_2]; hence lambda_0 = (-1)^(c-1).
- Theorem 2 (lines 672-704): (2) the embedding into I_1 cap I_2 = ((f,h,p,s)_{kd-2k-2})^perp and Gorenstein symmetry;
  (5) the gamma-algebra redone in both directions (uses u_2(N det M) = -lambda_0 u_1(N det M) and lambda_0^2 = 1).
- Theorem 3 and Corollary 4 (lines 720-764): K = (I_1 + I_2)^perp; phi_Q = y^2 upsilon_Q; the key lemma; the
  expansion phi_{delta_lambda}(Q G_lambda^2) = A_0 + B_0/lambda; the arc at lambda_0 forces B_0 = -lambda_0 A_0, hence
  the law ((lambda - lambda_0)/lambda) A_0.
- Theorem FA (lines 824-879): part (1) by differentiating (eq:first) along V_Z; part (2) redone: with
  G_1 = det M + lambda_0 G_2 one gets (k+1) A_0 = kappa (rho(theta) - D(det M)) = kappa D_vdot.

## Not read in this pass

Corollary Anz (read, not re-derived in full: the enumeration claims for k = 2, 3, 4 are taken as stated);
Proposition W (a sketch in the note itself); sections 9 onward (several excess directions, outside the range, the
linear list Theorem 9.7, computations). The other cited inputs (Griffiths' expansion (G), Fulton's (A) and (SI),
Northcott, Wiebe, Peskine-Szpiro) remain unopened: they are not freely available online; Lemma NW has its own proof
in the note, which reads correctly at the level of a standard Koszul/Ext argument.

## Status

This raises nothing: the results stay PROVED_AI_UNREVIEWED. It records one more AI read with no error found, and
one cited input opened and matched.
