package tw.shiftcard.clock;
import java.util.*;
class Match{
 static final ThreadLocal<ArrayList<String>> readings=new ThreadLocal<>();
 static void begin(){readings.set(new ArrayList<String>());}
 static String decide(float[][] z,String prev){
 ArrayList<String> list=readings.get();
 if(list!=null)list.add(prefix(z));
 return Stamp.decide(z,prev);
 }
 static String prefix(float[][] z){
 String s="";
 for(int p=0;p<3;p++){
 int first=-1;
 for(float[] v:z){
 int best=0;for(int j=1;j<11;j++)if(v[p*11+j]>v[p*11+best])best=j;
 if(best==10||(first>=0&&first!=best))return "";
 first=best;
 }
 s+=first;
 }
 return s;
 }
 static void recover(String[][] a,String[][] b,float[][] f){
 ArrayList<String> list=readings.get();
 if(list==null||list.size()!=2*f.length)return;
 for(int i=0;i<f.length;i++){
 int r=i/4,c=i%4;String pre=list.get(i);
 if(f[i]==null||pre.length()!=3||!pre.equals(list.get(i+f.length))||(a[r][c].length()==4&&a[r][c].equals(b[r][c])))continue;
 if(a[r][c].length()==4&&b[r][c].length()==4)continue;
 String chosen="";double best=0;boolean conflict=false;
 for(int j=0;j<f.length;j++){
 String ref=a[j/4][j%4];
 if(f[j]==null||j==i||ref.length()!=4||!ref.equals(b[j/4][j%4])||!ref.startsWith(pre)||!ref.startsWith(list.get(j))||list.get(j).isEmpty())continue;
 double last=score(f[i],f[j]);
 if(last<.795)continue;
 double full=corr(f[i],f[j],27);
 if(full<.78)continue;
 if(!chosen.isEmpty()&&!chosen.equals(ref))conflict=true;
 if(full+last>best){chosen=ref;best=full+last;}
 }
 if(!conflict&&best>1.61){a[r][c]=chosen;b[r][c]=chosen;}
 }
 }

 static double score(float[] a,float[] b){
 return corr(a,b,74);}
 static double corr(float[] a,float[] b,int left){
 double best=0;
 for(int dx=-6;dx<=6;dx++)for(int dy=-5;dy<=5;dy++){
 double x=0,y=0,xx=0,yy=0,xy=0;
 for(int r=8;r<40;r++)for(int c=left;c<87;c++){
 int k=r*96+c;
 double v=a[k],u=b[k+dy*96+dx];
 x+=v;y+=u;xx+=v*v;yy+=u*u;xy+=v*u;}
 double n=32*(87-left),den=(xx-x*x/n)*(yy-y*y/n);
 if(den>1)best=Math.max(best,(xy-x*y/n)/Math.sqrt(den));
 }
 return best;
 }
 static void merge(String[][] orig,String[][] alt,float[][] samples){
 recover(orig,alt,samples);
 String[][] ref=new String[orig.length][4];
 for(int i=0;i<samples.length;i++){
 int r=i/4,c=i%4;
 String a=orig[r][c],b=alt[r][c];
 if(samples[i]==null)continue;
 if(a.length()==4) {if(a.equals(b))ref[r][c]=a;continue;}
 if(b.length()==4)orig[r][c]=b;
 else if(a.isEmpty())orig[r][c]="?";
 }
 for(int i=0;i<samples.length;i++){
 int r=i/4,c=i%4;
 String a=orig[r][c];
 if(samples[i]==null||ref[r][c]!=null||a.length()!=4||!a.endsWith("6"))continue;
 int votes=0;double best5=0,other=0;
 for(int j=0;j<samples.length;j++){
 String v=ref[j/4][j%4];
 if(v==null||j==i)continue;
 double val=score(samples[i],samples[j]);
 if(v.endsWith("5")){if(val>.79)votes++;best5=Math.max(best5,val);}
 else other=Math.max(other,val);
 }
 if(votes>=2&&best5>.82&&best5>other+.05)orig[r][c]=a.substring(0,3)+"5";
 else if(best5>.80&&best5>other)orig[r][c]="?";
 }
 }
}
