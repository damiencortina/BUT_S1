import java.util.Arrays;
import java.util.Scanner;

public class Exercice1{
    public static void main(String[] args){
        String[] dateParts = args[0].split("-");
        String year = padInt(dateParts[0],4);
        String month = padInt(dateParts[1],2);
        String days = padInt(dateParts[2], 2);
        System.out.println(year);
    }

    private static String padInt(String number, int padding){
        int size = number.length();
        while(size<padding){
            number = '0' + number;
            size++;
        }
        return number;
    }
}