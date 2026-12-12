-- claim 4: the infinitesimal Hodge map  cubics G -> (psi(G x_i))_i  (8 x 120) and its relation to the two-det tangent.
-- usage: M2 --script c4.m2 E
E = value scriptCommandLine#1;
load "/home/claude/HodgeLociCI/leads/tenfold_twodet/matrices/blind_check27/common.m2";
<< "eps = 1/" << E << ", |psi| (2-norm on the 330 monomials) = " << sci psinorm << endl;
c3 = first entries B3;
H = matrix apply(8, i -> first entries (psiv * cv(apply(c3, m -> x_i * m), 4)));   -- 8 x 120, H_(i,m) = psi(x_i m)
SH = toList first SVD H;
<< "4. singular values of H (psi as given): " << apply(SH, sci) << endl;
<< "   divided by |psi|: " << apply(SH, s -> sci(s/psinorm)) << endl;
-- noise: H on J_3 (must vanish: psi kills J_4)
J3 = normcols cv(flatten apply(8, i -> apply(8, k -> diff(x_i, Fm) * x_k)), 3);
<< "   |H * (unit J_3 generators)| max column = " << sci(max apply(64, j -> nrmM(H * J3_{j}))) << endl;
-- the reduced map on R_3 = cubics / J_3: restrict H to an orthonormal complement of J_3
(S3, U3, V3) = SVD (J3 | map(CC_p^120, CC_p^56, 0)); S3 = toList S3;
<< "   J_3: s63..s66 = " << apply({62,63,64,65}, i -> sci S3#i) << endl;
Hr = H * U3_{64..119};
<< "   H restricted to the complement of J_3 (8 x 56): " << apply(toList first SVD Hr, sci) << endl;
-- family tangent vs kernel of H
tanOf = M -> flatten flatten apply(3, i -> apply(3, j -> (c := cof(M,i,j); apply(8, k -> c * x_k))));
TM = normcols cv(tanOf A | tanOf B, 3);
(ST, UT, VT) = SVD TM; ST = toList ST;
<< "   tangent span: s111..s114 = " << apply({110,111,112,113}, i -> sci ST#i) << endl;
Ut = UT_{0..111};
HT = H * Ut;
<< "   |H * (orthonormal basis of the 112-dim tangent span)| : max column = " << sci(max apply(112, j -> nrmM(HT_{j}))) << ", Frobenius = " << sci nrmM HT << endl;
<< "   same, per direction (last 8 tangent directions, smallest s): " << apply(toList(104..111), j -> sci nrmM(HT_{j})) << endl;
-- the 8 directions of the tangent with smallest singular values: their H-image relative to the smallest s of H
-- complement of tangent span: H on it (should be rank 8 = all of H's range)
Uo = UT_{112..119};
<< "   H on the 8-dim orthogonal complement of the tangent: singular values " << apply(toList first SVD (H * Uo), sci) << endl;
-- gauge orbit: tangent vectors (E_ab A, A E_ab, E_ab B, B E_ab) as vectors in C^144; expected rank 34 (36 minus the two (I,-I)),
-- of which 32 lie in the kernel of d(det A + det B) (traceless combinations)
vecM = M -> flatten apply(3, i -> flatten apply(3, j -> flatten entries cv({M_(i,j)}, 1)));
Eab = (a,b) -> matrix apply(3, i -> apply(3, j -> if i == a and j == b then 1_R else 0_R));
z72 = toList(72:0_(CC_p));
gv = flatten flatten apply(3, a -> apply(3, b -> {vecM(Eab(a,b)*A) | z72, vecM(A*Eab(a,b)) | z72, z72 | vecM(Eab(a,b)*B), z72 | vecM(B*Eab(a,b))}));
GM = transpose matrix gv;    -- 144 x 36
SG = toList first SVD GM;
<< "   gauge vectors (144 x 36): singular values 30..36: " << apply(toList(29..35), i -> sci SG#i) << endl;
