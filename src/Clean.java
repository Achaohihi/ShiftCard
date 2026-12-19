package tw.shiftcard.clock;
import java.util.Arrays;
class Clean {
 static int pc(int[] a,int n,int p){Arrays.sort(a,0,n);return a[n*p/100];}
 static void clean(int[] src,int[] out){
 int w=src.length/128;
 int[] g=new int[src.length],tmp=new int[src.length];
 for(int i=0;i<g.length;i++)g[i]=tmp[i]=(src[i]>>>8)&255;
 int bg=pc(tmp,g.length,80);
 for(int x=0;x<w;x++){
 if(x>14&&x<242)continue;
 for(int y=0;y<128;y++)tmp[y]=g[y*w+x];
 int offset=Math.max(0,bg-pc(tmp,128,84));
 for(int y=0;y<128;y++)g[y*w+x]+=offset;
 }
 for(int y=0;y<128;y++){
 if(y>14&&y<113)continue;
 System.arraycopy(g,y*w,tmp,0,256);
 int offset=Math.max(0,bg-pc(tmp,256,78));
 for(int x=0;x<w;x++)g[y*w+x]+=offset;
 }
 int[] hist=new int[304],line=new int[128];
 int sum=0;
 for(int y=5;y<123;y++)for(int x=5;x<252;x++){
 int v=Math.max(0,Math.min(60,bg-g[y*w+x]-8));
 hist[x]+=v; line[y]+=v;sum+=v;}
 int l=0,r=255,u=0,b=127;
 for(int m=0;l<255&&m+hist[l]<sum*.018;l++)m+=hist[l];
 for(int m=0;r>0&&m+hist[r]<sum*.018;r--)m+=hist[r];
 for(int m=0;u<127&&m+line[u]<sum*.025;u++)m+=line[u];
 for(int m=0;b>0&&m+line[b]<sum*.025;b--)m+=line[b];
 if(sum<6000||r-l<106||b-u<31)return;
 int dx=Math.min(48,Math.max(-36,(l+r)/2-128+(r>=244?Math.max(0,(l+197-r)/2):0)));
 int dy=(u+b)/2-64;
 for(int y=0;y<128;y++)for(int x=0;x<256;x++){
 int xx=Math.round((x-128)*1.045f)+128+dx,yy=y+dy;
 int v=(xx<1||xx>=Math.min(w,278)||yy<1||yy>126)?bg:Math.min(bg+3,g[yy*w+xx]);
 out[y*256+x]=0xff000000|v*65793;
 }
 }
}
