public class Exercice2 {
    public static void main(String[] args) {
        Double[] arr = { 0.0, 0.1, -0.2 };
        Integer max = max(arr);
        if(max != null){
            System.err.println("L'indice du max est : "+max);
        }else{
            System.err.println("Tableau vide");
        }
    }

    private static Integer max(Double[] arr) {
        int max = 0;
        if (arr.length == 0) {
            return null;
        }
        for (int i = 1; i < arr.length; i++) {
            if (arr[i] > arr[max]) {
                max = i;
            }
        }
        return max;
    }
}
