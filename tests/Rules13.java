package tw.shiftcard.clock;
class Rules13 {
 public static void main(String[] v){
 String[][] t={{"0931","1445","1630","2202"},{"","","1749","2201"},{"","","1657","2215"},{"","","1823","2131"},{"0931","1430","1632","2200"}};
 int n=0;
 for(String[] a:t){String s=Home.status(a);System.out.println(s+" "+Punch.split(Times.used(a,Home.none,false,false)));if(!s.equals(new String[]{"遲到 1 分鐘","","","","遲到 3 分鐘"}[n++]))throw new AssertionError();}
 }}
