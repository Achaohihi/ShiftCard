package tw.shiftcard.clock;
import java.util.*;
class LayoutCheck{
public static void main(String[] x){
 String[] raw={"0921","2219","1627","1505"},plan={"","","",""};
 String[] sorted=Punch.arrange(raw,plan);
 int[] map=Review.mapping(raw,sorted);
 System.out.println(Arrays.toString(map));
 if(!Arrays.equals(map,new int[]{0,3,2,1}))throw new Error();
 for(int i=0;i<4;i++)if(!raw[i].equals(sorted[map[i]]))throw new Error();
 String[] eve={"","1630","","2200"};
 if(!Arrays.equals(Review.mapping(eve,Punch.arrange(eve,plan)),new int[]{-1,2,-1,3}))throw new Error();
}}
