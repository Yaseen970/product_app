import java.util.*;

public class Solutions {

   import java.util.*;

public class Solutions {

    // Q4 - reverse a string without using built in reverse method
    // idea: use two pointers, swap from both ends towards middle
    
    static String reverseString(String str) {
        char[] arr = str.toCharArray();
        int i = 0;
        int j = arr.length - 1;

        while (i < j) {
            // swap left and right characters
            char temp = arr[i];
            arr[i] = arr[j];
            arr[j] = temp;
            i++;
            j--;
        }

        return new String(arr);
    }

    // Q5 - find all duplicate elements in array
    // idea: use a set to track what we already saw
    
    static List<Integer> findDuplicates(int[] arr) {
        Set<Integer> seen = new HashSet<>();
        List<Integer> result = new ArrayList<>();

        for (int num : arr) {
            // if add() returns false, element already exists
            if (!seen.add(num)) {
                if (!result.contains(num)) {
                    result.add(num);
                }
            }
        }

        return result;
    }

    public static void main(String[] args) {
        // testing reverse string
        System.out.println(reverseString("hello"));    // olleh
        System.out.println(reverseString("flutter"));  // rettulf

        // testing find duplicates
        int[] arr = {1, 2, 3, 2, 4, 3};
        System.out.println(findDuplicates(arr)); // [2, 3]
    }
}
    
    static String reverseString(String str) {
        char[] arr = str.toCharArray();
        int i = 0;
        int j = arr.length - 1;

        while (i < j) {
            // swap left and right characters
            char temp = arr[i];
            arr[i] = arr[j];
            arr[j] = temp;
            i++;
            j--;
        }

        return new String(arr);
    }

    // Q5 - find all duplicate elements in array
    // idea: use a set to track what we already saw
    
    static List<Integer> findDuplicates(int[] arr) {
        Set<Integer> seen = new HashSet<>();
        List<Integer> result = new ArrayList<>();

        for (int num : arr) {
            // if add() returns false, element already exists
            if (!seen.add(num)) {
                if (!result.contains(num)) {
                    result.add(num);
                }
            }
        }

        return result;
    }

    public static void main(String[] args) {
        // testing reverse string
        System.out.println(reverseString("hello"));    // olleh
        System.out.println(reverseString("flutter"));  // rettulf

        // testing find duplicates
        int[] arr = {1, 2, 3, 2, 4, 3};
        System.out.println(findDuplicates(arr)); // [2, 3]
    }
}