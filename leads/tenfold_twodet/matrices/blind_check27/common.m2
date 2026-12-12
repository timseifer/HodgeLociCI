-- blind check 27: common definitions (own code). Requires E (eps = 1/E) to be set before loading.
-- NUMERICAL: CC_p with p = 850 bits (~256 digits), Macaulay2 1.22 (MPACK SVD).
p = 850;
BC = "/home/claude/HodgeLociCI/leads/tenfold_twodet/matrices/blind_check27/";
load(BC | "bc27_data_" | toString E | ".m2");
s3 = sqrt(toRR(p,3)); zz = toCC(toRR(p,1/2), s3/2);
cz = (a,b) -> toCC(p,a) + toCC(p,b)*zz;
cri = (a,b) -> toCC(toRR(p,a), toRR(p,b));
R = CC_p[x_0..x_7];
mono = ex -> product(8, i -> x_i^(ex#i));
Fm = sum(FmineZ, t -> cz(t#1,t#2) * mono t#0);
Fj = sum(FjsonRI, t -> cri(t#1,t#2) * mono t#0);
T31 = sum(T31Z, t -> cz(t#1,t#2) * mono t#0);
lin = L -> sum(8, k -> cri(L#k#0, L#k#1) * x_k);
A = matrix apply(3, i -> apply(3, j -> lin ARI#i#j));
B = matrix apply(3, i -> apply(3, j -> lin BRI#i#j));
det3 = M -> M_(0,0)*(M_(1,1)*M_(2,2)-M_(1,2)*M_(2,1)) - M_(0,1)*(M_(1,0)*M_(2,2)-M_(1,2)*M_(2,0)) + M_(0,2)*(M_(1,0)*M_(2,1)-M_(1,1)*M_(2,0));
cof = (M,i,j) -> (r := toList(set{0,1,2} - set{i}); c := toList(set{0,1,2} - set{j}); r = sort r; c = sort c;
    (-1)^(i+j) * (M_(r#0,c#0)*M_(r#1,c#1) - M_(r#0,c#1)*M_(r#1,c#0)));
B3 = basis(3,R); B4 = basis(4,R); B2 = basis(2,R);
cv = (L, d) -> lift((coefficients(matrix{L}, Monomials => basis(d,R)))#1, CC_p);   -- columns = coefficient vectors
abs2 = z -> (realPart z)^2 + (imaginaryPart z)^2;
nrmM = M -> sqrt sum(flatten entries M, abs2);
nrmP = f -> sqrt sum(flatten entries lift(last coefficients f, CC_p), abs2);
normcols = M -> matrix{apply(numcols M, j -> (c := M_{j}; c * (1/nrmM c)))};
svals = M -> (S := first SVD M; toList S);
sci = x -> toString(numeric(20, x));
-- psi on quartic monomials (row vector in the order of basis(4,R))
psiH = hashTable apply(psiZ, t -> (t#0, cz(t#1,t#2)));
psiv = matrix{apply(first entries B4, m -> psiH#(first exponents m))};
psinorm = nrmM psiv;
minorsRows = M -> {M_(0,0)*M_(1,1)-M_(0,1)*M_(1,0), M_(0,0)*M_(1,2)-M_(0,2)*M_(1,0), M_(0,1)*M_(1,2)-M_(0,2)*M_(1,1)};
minorsCols = M -> minorsRows transpose M;
