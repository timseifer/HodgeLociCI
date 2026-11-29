// psi330: for one polynomial f (packed 7-bit exponent keys in 8 variables, int16 coefficients mod p),
// acc[i] = sum_a f_a Psi(x^(a + s_i)) mod p for all forms s_i (degree <= 4 each entry), one pass over the terms.
// Psi(x^h) = tab[r] * prod_v W[h_v], r_v = h_v % 3 (zero if some r_v == 2), r packed as bits.  AI-written, unreviewed.
#include <stdint.h>
#include <stdlib.h>
#define NV 8
static int64_t P; static const int64_t *W; static const int64_t *TAB; static const int32_t *IDX; static uint64_t *ACC;
static int D; static int a[NV]; static const int pw5[NV] = {1,5,25,125,625,3125,15625,78125};
static void dfs(int j, int rem, int64_t w, int code, int key){
  if(j == NV-1){ int h = a[j] + rem; int r = h % 3; if(r == 2) return; int k = key + rem*pw5[j];
    int i = IDX[k]; if(i < 0) return; int c = code | ((r == 1) << j); if(!TAB[c]) return;
    ACC[i] += (uint64_t)(w * W[h] % P * TAB[c] % P); return; }
  for(int s = 0; s <= rem; s++){ int h = a[j] + s; if(h % 3 == 2) continue; int64_t ww = W[h]; if(!ww) continue;
    dfs(j+1, rem-s, w * ww % P, code | ((h % 3 == 1) << j), key + s*pw5[j]); }
}
// keys: n packed keys; coefs: n int16; idx: 5^8 map from base-5 key of s to form index (-1 otherwise); deg: form degree
int psi(long n, const int64_t *keys, const int16_t *coefs, int64_t p, const int64_t *w, const int64_t *tab,
        const int32_t *idx, int deg, int nforms, uint64_t *acc){
  P = p; W = w; TAB = tab; IDX = idx; ACC = acc; D = deg;
  for(int i = 0; i < nforms; i++) acc[i] = 0;
  for(long t = 0; t < n; t++){
    int64_t k = keys[t]; for(int v = 0; v < NV; v++) a[v] = (int)((k >> (7*v)) & 127);
    int64_t c = coefs[t] % p; if(c < 0) c += p; if(!c) continue;
    dfs(0, D, c, 0, 0);
    if((t & 0xfffff) == 0xfffff) for(int i = 0; i < nforms; i++) acc[i] %= (uint64_t)p;
  }
  for(int i = 0; i < nforms; i++) acc[i] %= (uint64_t)p;
  return 0;
}
