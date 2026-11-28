// Main session, 28 Nov 2026: variant of blind check 20's phi.c with a combinatorial rank of degree-D monomials
// (needed for D = 8). Phi(s) = sum_a f_a Psi(x^{a+s}), s of degree D; output indexed by rank(s).
// rank(s) = sum_j sum_{t < s_j} cnt[j+1][rem_j - t], rem_j = D - s_0 - ... - s_{j-1}; cnt[j][r] = #compositions of r into vars j..9.
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#define M 10
#ifndef PP
#define PP 31981
#endif
static const uint64_t P=PP;
static int64_t W[128]; static int64_t TAB[1024];
static int D; static uint64_t *acc; static long cnt[M+2][64];
static uint8_t a[M];
static void dfs(int j,int rem,uint64_t w,int code,long rk){
  if(j==M-1){int s=rem; int h=a[j]+s; if(h%3==2)return; uint64_t ww=w*W[h]%P; int c=code|((h%3==0)<<j);
    acc[rk]+=ww*TAB[c]%P; return;}
  long off=0;
  for(int s=0;s<=rem;s++){ if(s>0) off+=cnt[j+1][rem-(s-1)];
    int h=a[j]+s; if(h%3==2)continue; if(W[h]==0)continue;
    dfs(j+1,rem-s,w*W[h]%P,code|((h%3==0)<<j),rk+off);}
}
int main(int argc,char**argv){
  D=atoi(argv[1]);
  FILE*f=fopen(argv[2],"rb"); fread(W,8,128,f); fclose(f);
  f=fopen(argv[3],"rb"); fread(TAB,8,1024,f); fclose(f);
  for(int r=0;r<64;r++)cnt[M][r]=(r==0); for(int j=M-1;j>=0;j--)for(int r=0;r<64;r++){long s=0;for(int t=0;t<=r;t++)s+=cnt[j+1][r-t];cnt[j][r]=s;}
  long nm=cnt[0][D]; acc=calloc(nm,8);
  f=fopen(argv[4],"rb"); uint8_t rec[14]; long n=0;
  while(fread(rec,1,14,f)==14){ for(int j=0;j<M;j++)a[j]=rec[j]; uint32_t c=rec[10]|(rec[11]<<8)|(rec[12]<<16)|((uint32_t)rec[13]<<24);
    dfs(0,D,c%P,0,0); n++; if((n&0xfff)==0) for(long i=0;i<nm;i++)acc[i]%=P; }
  fclose(f);
  for(long i=0;i<nm;i++)acc[i]%=P;
  f=fopen(argv[5],"wb"); fwrite(acc,8,nm,f); fclose(f);
  fprintf(stderr,"terms %ld monomials %ld\n",n,nm); return 0;
}
