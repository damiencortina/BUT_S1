public class Exercice1 {
    public static void main(String[] args) {
        Double[] arr = { 0.0, 0.1, -0.2 };
        int min = 0;
        if (arr.length == 0) {
            System.out.println("Tableau vide");
        } else {
            for (int i = 1; i < arr.length; i++) {
                if (arr[i] < arr[min]) {
                    min = i;
                }
            }
            System.out.println("Index min : " + min);
        }
    }
}
