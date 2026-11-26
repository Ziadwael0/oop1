void main(){
 holiday eid=holiday("Eid el fetr", 25, "april");
 holiday newYear=holiday("New Year", 1, "Janurary");
 holiday eidelkbeer=holiday("Eid el adha", 12, "June");
 if(holiday.inSameMonth(eid, newYear)){
   print("in Same Month");

 }
 else
   print("not in the same month");
List<holiday> holidayList =[eid,newYear,eidelkbeer];
print(holiday.avgDate(holidayList));

}


class holiday{
  String name;
  int day;
  String month;
  holiday(this.name,this.day,this.month);

  static bool inSameMonth(holiday h1,holiday h2){
    if(h1.month ==h2.month){
      return true;
    }
    else return false;
  }

  static double avgDate(List<holiday> holidays) {
    if (holidays.isEmpty)
      return 0;
    else {
      int sum = 0;
      for (holiday h in holidays) {
        sum += h.day;
      }
      return sum / holidays.length;
    }
  }

}