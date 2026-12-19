package tw.shiftcard.clock;
import android.app.AlertDialog;
import android.content.*;
import android.graphics.Bitmap;
import android.view.*;
import android.widget.*;
import java.util.*;
class Home{
 static final String[] none={"","","",""};
 static String[] punches(Main a,int i){return a.keep[i]?a.data[i]:Punch.arrange(a.data[i],none);}
 static String[] used(Main a,int i){return Times.used(punches(a,i),none,false,a.exact);}
 static int late(String[] raw){return Times.late(0,raw[0],"")+Times.late(2,raw[2],"");}
 static String status(String[] raw){int n=late(raw);return n>0?"遲到 "+n+" 分鐘":"";}
 static void pick(final Main a){
 new AlertDialog.Builder(a).setTitle("匯入打卡紙").setItems(new String[]{"拍照","從相簿選取"},new DialogInterface.OnClickListener(){public void onClick(DialogInterface d,int k){a.pick(a.scans[0]!=null&&a.scans[1]==null?1:0,k==0);}}).show();
 }
 static void menu(final Main a){
 ArrayList<String> items=new ArrayList<>();items.add("複製明細");items.add(a.exact?"改用半小時計算":"改用實際分鐘計算");
 for(int k=0;k<2;k++)if(a.scans[k]!=null)items.add("重新辨識"+(k==0?"正面":"反面"));
 items.add("清除這張卡");
 new AlertDialog.Builder(a).setTitle("打卡小計  ·  v1.3.1").setItems(items.toArray(new String[0]),new DialogInterface.OnClickListener(){public void onClick(DialogInterface d,int i){
 if(i==0){
 StringBuilder s=new StringBuilder("日期\t早班\t晚班\t工時\t遲到\n");int n=0;
 for(int j=0;j<31;j++){String[] u=a.used(j);if(a.empty(u))continue;n+=Read.day(u);s.append((j+1)+"日\t"+Main.pair(u,0)+"\t"+Main.pair(u,2)+"\t"+Punch.split(u)+"\t"+status(a.punches(j))+"\n");}
 s.append("合計 "+a.duration(n));((ClipboardManager)a.getSystemService(Context.CLIPBOARD_SERVICE)).setPrimaryClip(ClipData.newPlainText("打卡明細",s.toString()));a.tell("已複製明細");}
 else if(i==1)a.mode(!a.exact);
 else if(i==items.size()-1)a.clearAll();
 else a.retry(items.get(i).endsWith("正面")?0:1);
 }}).show();
 }
 static void render(final Main a,int y){
 a.busy=false;a.selecting=false;a.grid=null;a.root.removeAllViews();
 final ScrollView scroll=new ScrollView(a);a.scroll=scroll;a.root.addView(scroll,-1,-1);
 LinearLayout body=a.box(false);a.pad(body,16,12);scroll.addView(body);
 LinearLayout head=a.box(true);a.part(head,a.t("打卡小計",23,Main.ink,true),0);
 TextView more=a.t("更多  ⋯",15,Main.green,true);a.pad(more,8,12);
 more.setOnClickListener(new View.OnClickListener(){public void onClick(View v){menu(a);}});head.addView(more);a.add(body,head,0);
 int sum=0,days=0,issues=0;
 for(int i=0;i<31;i++){String[] u=a.used(i);if(!a.empty(u))days++;sum+=Read.day(u);if(a.problem(u)||late(a.punches(i))>0)issues++;}
 LinearLayout hero=a.box(false);a.color(hero,Main.green,18);a.pad(hero,18,15);
 LinearLayout top=a.box(true);a.part(top,a.t("合計工時",14,Main.mint,false),0);
 top.addView(a.t(days+" 天有打卡",13,Main.mint,false));a.add(hero,top,0);
 a.add(hero,a.t(a.duration(sum),28,Main.white,true),3);
 String sides=a.scans[0]!=null?(a.scans[1]!=null?"正反面":"正面 1–15 日"):a.scans[1]!=null?"反面 16–31 日":"自動辨識正反面";
 a.add(hero,a.t(sides+"   ·   每班扣 30 分"+(a.exact?"   ·   實際分鐘":""),13,Main.mint,false),4);a.add(body,hero,6);
 LinearLayout actions=a.box(true);
 TextView imp=a.button("＋  匯入打卡紙",true,new View.OnClickListener(){public void onClick(View v){pick(a);}});
 actions.addView(imp,new LinearLayout.LayoutParams(0,-2,2));
 if(days>0||a.scans[0]!=null||a.scans[1]!=null){LinearLayout.LayoutParams lp=new LinearLayout.LayoutParams(0,-2,1);lp.leftMargin=a.dp(8);actions.addView(a.button("下一張",false,new View.OnClickListener(){public void onClick(View v){a.clearAll();}}),lp);}
 a.add(body,actions,10);
 if(days==0&&a.scans[0]==null&&a.scans[1]==null){
 TextView hint=a.t("拍照或從相簿選取完整打卡紙",14,Main.gray,false);hint.setGravity(17);a.add(body,hint,28);
 }else{
 LinearLayout tabs=a.box(true);String[] labels={"全部","有打卡","需留意 "+issues};
 for(int k=0;k<3;k++){final int index=k;TextView tab=a.button(labels[k],a.filter==k,new View.OnClickListener(){public void onClick(View v){a.filter=index;a.opened=-1;a.home(0);}});tab.setTextSize(14);a.part(tabs,tab,k==0?0:6);}
 a.add(body,tabs,18);LinearLayout list=a.box(false);a.color(list,Main.white,16);a.add(body,list,9);
 int seen=0;
 for(int i=0;i<31;i++){
 final int d=i;int side=i<15?0:1;String[] u=a.used(i),raw=a.punches(i);boolean nil=a.empty(u);
 String status=status(raw);boolean bad=a.problem(u)||!status.isEmpty();
 if((nil&&(a.scans[side]==null||a.filter==1))||(a.filter==2&&!bad))continue;
 if(seen++>0){View div=new View(a);div.setBackgroundColor(Main.bg);list.addView(div,-1,a.dp(1));}
 LinearLayout row=a.box(true);a.pad(row,11,10);row.setMinimumHeight(a.dp(46));
 row.addView(a.t(String.format(Locale.US,"%02d 日",i+1),15,Main.ink,true));
 LinearLayout mid=a.box(false);a.pad(mid,9,0);
 if(nil)a.add(mid,a.t("—",14,Main.gray,false),0);
 for(int j=0;j<=2;j+=2)if(!u[j].isEmpty()||!u[j+1].isEmpty())a.add(mid,a.t((j==0?"早  ":"晚  ")+Main.pair(u,j),14,Main.ink,false),0);
 a.part(row,mid,0);
 LinearLayout end=a.box(false);end.setGravity(Gravity.RIGHT);
 if(!nil)end.addView(a.t(Punch.split(u),15,a.problem(u)?a.red:Main.green,true));
 if(!status.isEmpty())end.addView(a.t(status,12,a.red,true));
 row.addView(end);
 if(a.scans[side]!=null){row.addView(a.t(a.opened==i?"  −":"  ›",15,Main.gray,false));row.setOnClickListener(new View.OnClickListener(){public void onClick(View v){a.opened=a.opened==d?-1:d;a.home(scroll.getScrollY());}});}
 a.add(list,row,0);
 if(a.opened==i&&a.scans[side]!=null){
 LinearLayout panel=a.box(false);a.pad(panel,4,7);a.color(panel,0xfff1f8f6,12);
 ImageView image=new ImageView(a);image.setAdjustViewBounds(true);
 image.setImageBitmap(Bitmap.createBitmap(a.scans[side],0,(i-side*15)*128,1024,128));Review.show(a,panel,image,i);a.add(list,panel,0);}
 }
 if(seen==0){TextView msg=a.t(a.filter==2?"沒有需留意的日期":"沒有打卡紀錄",14,Main.gray,false);a.pad(msg,16,18);a.add(list,msg,0);}
 }
 TextView foot=a.t("超 製作   ·   v1.3.1",12,Main.gray,false);foot.setGravity(17);a.pad(foot,0,12);a.add(body,foot,8);
 final int target=y;scroll.post(new Runnable(){public void run(){scroll.scrollTo(0,target);}});
 }
}
