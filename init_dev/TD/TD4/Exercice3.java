import java.util.HashMap;

public class Exercice3 {

    public static void main(String[] args) {
        HashMap<String, Boolean> opts = new HashMap<>();
        opts.put("-o", true);
        opts.put("-i", false);
        opts.put("--user", true);
        opts.put("--database", false);
        handleOptions(args, opts);
    }

    private static void handleOptions(String[] args, HashMap<String, Boolean> opts) {
        for (int i = 0; i < args.length; i++) {
            if (args[i].charAt(0) == '-') {
                Boolean hasValue = opts.get(args[i]);
                if (hasValue != null) {
                    if (hasValue) {
                        if (i == args.length - 1 || args[i + 1].charAt(0) == '-') {
                            System.out.println("Erreur : aucune valeur passée " + args[i]);
                            return;
                        }
                    }
                } else {
                    System.out.println("Erreur : option non reconnue " + args[i]);
                    return;
                }
            }
        }
    }
}