public class Date {

    public int year = 0;

    public int month = 0;

    public int day = 0;

    public Date(String date){
        String[] dateParts = date.split("-");
        this.year = Integer.valueOf(dateParts[0]);
        this.month = Integer.valueOf(dateParts[1]);
        this.day = Integer.valueOf(dateParts[2]);
    }

    public void display(){
        String formattedYear = padInt(year,4);
        String formattedMonth = padInt(month,2);
        String formattedDays = padInt(day, 2);
        System.out.println(year+"-"+month+"-"+day);
    }

    private String padInt(String number, int padding){
        int size = number.length();
        while(size<padding){
            number = '0' + number;
            size++;
        }
        return number;
    }

    public int getDayOfTheWeek() {
        int start = 4;
        int startingYear = 1970;
        int days = 0;
        int coeff = year > startingYear ? 1 : -1;
        int currentYear = 1970;
        while (startingYear != currentYear + coeff) {
            if ((startingYear % 4 == 0 && startingYear % 100 != 0) || startingYear % 400 == 0) {
                days += 366;
            } else {
                days += 365;
            }
            startingYear += coeff;
        }
        int day = (start + days*coeff) % 7;
        if(day<0){
            day+=7;
        }
        return day;
    }

}
