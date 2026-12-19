package tw.shiftcard.clock;
import java.util.*;
class Rescue{
 static final ThreadLocal<Boolean> active=new ThreadLocal<>();
 static final int[] xs={3,3,3,3,2},ys={4,3,2,1,3};
 static void prepare(int[] src,float[] f){
 Stamp.prepare(src,f);
 if(!Boolean.TRUE.equals(active.get()))return;
 float[] a=Arrays.copyOf(f,4608);
 for(int i=0;i<5;i++)for(int y=0;y<48;y++)for(int x=0;x<96;x++){
 int xx=x+xs[i],yy=y+ys[i];
 f[i*4608+y*96+x]=(xx>=96||yy>=48)?0:a[yy*96+xx];
 }
 }
 static boolean request(String a,String b,String old){
 if(a.isEmpty()&&b.isEmpty())return false;
 if(a.length()!=4||b.length()!=4||!a.equals(b))return true;
 return old.length()==4&&!old.equals(a)&&old.substring(0,3).equals(a.substring(0,3));
 }
 static String pick(String a,String b,String old,String third,String merged,String prefix){
 if(!request(a,b,old)||third.length()!=4||prefix.length()!=3||!third.startsWith(prefix))return merged;
 if(third.equals(merged))return merged;
 if(third.equals(old)||third.equals(b)&&!b.equals(a))return third;
 if(merged.length()!=4&&a.length()!=4&&b.length()!=4)return third;
 return merged;
 }
}
