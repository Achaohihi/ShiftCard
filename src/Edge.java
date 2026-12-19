package tw.shiftcard.clock;
import android.graphics.*;
import android.content.Context;
import java.util.*;
class Edge{
 static final ThreadLocal<int[][]> extra=new ThreadLocal<>();
 static void save(Bitmap photo,Matrix m,int x,int y){
 if(x==0&&y==0)extra.set(new int[64][]);
 if(x!=768||extra.get()==null)return;
 Bitmap b=Bitmap.createBitmap(48,128,Bitmap.Config.ARGB_8888);
 Canvas cv=new Canvas(b);cv.drawColor(-1);
 cv.translate(-x-256,-y);cv.drawBitmap(photo,m,new Paint(3));
 int[] z=new int[48*128];b.getPixels(z,0,48,0,0,48,128);b.recycle();
 extra.get()[y/128*4+3]=z;
 }
 static String[][] read(Context ctx,Bitmap grid,String[][] old)throws Exception{
 int[][] margin=extra.get();extra.remove();
 Match.begin();try{
 String[][] orig=StampReader.read(ctx,grid,old);
 Bitmap tmp=grid.copy(Bitmap.Config.ARGB_8888,true);
 try{
 float[][] samples=new float[old.length*4][];
 int[] a=new int[32768],src=new int[304*128];float[] f=new float[23040];
 for(int k=0;k<samples.length;k++){
 int x=k%4*256,y=k/4*128;
 grid.getPixels(a,0,256,x,y,256,128);
 if(Ink.blank(a))continue;
 if(x<768)grid.getPixels(src,0,304,x,y,304,128);
 else for(int j=0;j<128;j++){
 System.arraycopy(a,j*256,src,j*304,256);
 if(margin!=null&&margin[k]!=null)System.arraycopy(margin[k],j*48,src,j*304+256,48);
 else Arrays.fill(src,j*304+256,j*304+304,a[j*256+239]);}
 Clean.clean(src,a);
 tmp.setPixels(a,0,256,x,y,256,128);
 Stamp.prepare(a,f);samples[k]=Arrays.copyOf(f,4608);
 }
 String[][] alt=StampReader.read(ctx,tmp,old);
 String[][] first=new String[old.length][],second=new String[old.length][];
 boolean retry=false;
 for(int r=0;r<old.length;r++){
 first[r]=orig[r].clone();second[r]=alt[r].clone();
 for(int c=0;c<4;c++)if(samples[4*r+c]!=null&&Rescue.request(first[r][c],second[r][c],old[r][c]))retry=true;
 }
 Match.merge(orig,alt,samples);
 if(retry){
 Rescue.active.set(true);
 try{
 String[][] neutral=new String[old.length][4];for(String[] z:neutral)Arrays.fill(z,"");
 String[][] vote=StampReader.read(ctx,tmp,neutral);
 for(int i=0;i<samples.length;i++)if(samples[i]!=null){
 int r=i/4,c=i%4;
 orig[r][c]=Rescue.pick(first[r][c],second[r][c],old[r][c],vote[r][c],orig[r][c],Match.readings.get().get(samples.length+i));
 }
 }finally{Rescue.active.remove();}
 }
 }catch(Exception|OutOfMemoryError ignored){}finally{tmp.recycle();}
 return orig;}finally{Match.readings.remove();}
 }
}
