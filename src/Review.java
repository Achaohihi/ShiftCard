package tw.shiftcard.clock;
import android.widget.*;
import android.view.*;
import android.graphics.*;
import android.content.Context;
class Review{
 static int[] mapping(String[] raw,String[] actual){
 int[] m={0,1,2,3};
 if(raw==actual)return m;
 boolean[] seen=new boolean[4];
 for(int i=0;i<4;i++){
 m[i]=-1;
 if(!raw[i].isEmpty())for(int j=0;j<4;j++)if(!seen[j]&&raw[i].equals(actual[j])){m[i]=j;seen[j]=true;break;}
 }
 return m;
 }
 static void row(Main a,LinearLayout box,String[] words,int[] colors,int size,boolean bold){
 LinearLayout row=new LinearLayout(a);row.setOrientation(LinearLayout.HORIZONTAL);
 int pad=a.dp(6);row.setPadding(pad,0,pad,0);
 for(int i=0;i<4;i++){
 TextView t=new TextView(a);t.setText(words[i]);t.setTextColor(colors[i]);
 t.setGravity(Gravity.CENTER);t.setSingleLine(true);
 if(bold)t.setTypeface(Typeface.DEFAULT_BOLD);
 t.setTextSize(size);
 float space=(a.getResources().getDisplayMetrics().widthPixels-a.dp(64))/4f;float width=t.getPaint().measureText(words[i]);if(width>space&&space>0)t.setTextScaleX(space/width);
 row.addView(t,new LinearLayout.LayoutParams(0,a.dp(size+10),1));
 }
 a.add(box,row,0);
 }
 static void show(Main a,LinearLayout box,ImageView image,int d){
 String[] raw=a.data[d],actual=a.punches(d),used=a.used(d);
 int[] map=mapping(raw,actual);
 String[] titles={"早上班","早下班","晚上班","晚下班"};
 String[] h=new String[4],v=new String[4],calc=new String[4];
 int[] col=new int[4],head=new int[4],bottom=new int[4];
 for(int i=0;i<4;i++){
 int j=map[i];boolean moved=j>=0&&j!=i;
 boolean unknown=raw[i].equals("?");
 h[i]=j<0?"空格":titles[j];
 head[i]=moved?0xff985209:0xff506b65;
 col[i]=unknown?0xffaf2525:raw[i].isEmpty()?0xff70857f:0xff07594f;
 v[i]=unknown?"待補":raw[i].isEmpty()?"—":Main.fmt(raw[i]);
 calc[i]=j>=0&&Read.minutes(used[j])>=0?"計 "+Main.fmt(used[j]):"";
 bottom[i]=0xff506b65;
 }
 row(a,box,h,head,12,false);row(a,box,v,col,17,true);
 image.setPadding(a.dp(6),a.dp(3),a.dp(6),a.dp(2));a.add(box,image,0);
 }
 static String note(Main a,int d,int j){
 if(a.scans[d<15?0:1]==null||!a.plan[d][j].isEmpty()||a.lateAt(d,j)>0||Times.warning(j,a.punches(d)[j],a.plan[d][j]))return a.detail(d,j);
 return "";
 }
}
