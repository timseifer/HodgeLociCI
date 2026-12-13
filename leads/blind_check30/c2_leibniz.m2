-- EXACT check of the per-pair identity in the proof of claim 2 (truncated power series in x, y):
-- e^(-xy) * sum_alpha alpha!/((alpha-g)!(alpha-h)!) x^(alpha-g) y^(alpha-h) = sum_i binom(g,i) h!/(h-i)! x^(h-i) y^(g-i)
R = QQ[x,y]; N = 14;  -- truncate total degree <= N
trunc = f -> sum(select(terms f, u -> first degree u <= N), u -> u) + 0_R;
ex = trunc sum(N, l -> (-x*y)^l / l!);
ok = true;
for g from 0 to 5 do for h from 0 to 5 do (
  s := sum(toList(max(g,h)..N), al -> al! / ((al-g)! * (al-h)!) * x^(al-g) * y^(al-h));
  lhs := trunc(ex * s);
  rhs := sum(min(g,h) + 1, i -> binomial(g,i) * h! / (h-i)! * x^(h-i) * y^(g-i));
  if lhs != trunc rhs then (ok = false; print("FAIL", g, h)));
print("Leibniz identity, gamma, delta <= 5, through total degree 14: " | toString ok);
