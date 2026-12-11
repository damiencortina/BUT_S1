import java.util.Arrays;

public class Exercice1 {
    public static void main(String[] args) {
        int[] testedArray = {1, 43, 5, 12, 32};
        System.out.println(Arrays.toString(testedArray));
        int minPos = 0;
        for (int i = 1; i < testedArray.length; i++) {
            if (testedArray[i] < testedArray[minPos]) {
                int temp = testedArray[minPos];
                testedArray[minPos] = testedArray[i];
                testedArray[i] = temp;
            }
            minPos++;
        }
        System.out.println(Arrays.toString(testedArray));
    }
}

// import java.util.Arrays;
//
//public class Exercice2 {
//    public static void main(String[] args) {
//        int[] testedArray = {1, 43, 5, 12, 32};
//        System.out.println(Arrays.toString(testedArray));
//        int minPos = testedArray.length;
//        for (int i = 1; i < testedArray.length; i++) {
//            int minIndex = minFun(testedArray, i);
//            int temp = testedArray[minPos];
//            testedArray[minPos] = testedArray[minIndex];
//            testedArray[minIndex] = temp;
//            minPos++;
//        }
//        System.out.println(Arrays.toString(testedArray));
//    }
//
//    private static Integer minFun(int[] array, int index) {
//        int min = array[index];
//        for (int i = index; i < array.length; i++) {
//            if (array[i] < min) {
//                min = i;
//            }
//        }
//        return min;
//    }
//}