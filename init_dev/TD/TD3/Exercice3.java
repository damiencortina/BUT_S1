public class Exercice3 {

    public record Max(int indexi, int indexy) {}

    public static void main(String[] args) {
        Double[][] arr = { { 0.0, -1.1, -0.2 }, { 0.4, 0.1, -1.2 } };
        Max max = max(arr);
        if (max != null) {
            System.err.println("L'indice du max est : " + max.indexi+"."+max.indexy);
        } else {
            System.err.println("Tableau vide");
        }
    }

    private static Max max(Double[][] arr) {
        int maxi = 0;
        int maxy = 0;
        if (arr.length == 0) {
            return null;
        }
        for (int i = 0; i < arr.length; i++) {
            for (int y = 0; y < arr.length; y++) {
                if (arr[i][y] > arr[maxi][maxy]) {
                    maxi = i;
                    maxy = y;
                }
            }
        }
        return new Max(maxi, maxy);
    }
}