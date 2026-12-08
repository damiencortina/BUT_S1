import java.util.HashMap;

public class Exercice4 {

    public static enum TypeAttendu {AUCUN, CHAINE, ENTIER, REEL, BOOLEEN};

    public static void main(String[] args) {
        HashMap<String, TypeAttendu> opts = new HashMap<>();
        opts.put("-o", TypeAttendu.AUCUN);
        opts.put("-i", TypeAttendu.CHAINE);
        opts.put("--user", TypeAttendu.ENTIER);
        opts.put("--database", TypeAttendu.REEL);
        handleOptions(args, opts);
    }

    private static void handleOptions(String[] args, HashMap<String, TypeAttendu> opts) {
        for (int i = 0; i < args.length; i++) {
            if (args[i].charAt(0) == '-') {
                TypeAttendu hasValue = opts.get(args[i]);
                if (hasValue != null) {
                    switch(hasValue){
                        case AUCUN:
                            break;
                        case CHAINE:
                            if (i == args.length - 1 || args[i + 1].charAt(0) == '-') {
                                System.out.println("Erreur : aucune valeur passée " + args[i]);
                                return;
                            }
                            break;
                        case ENTIER:
                            if (i == args.length - 1 || args[i + 1].charAt(0) == '-') {
                                System.out.println("Erreur : aucune valeur passée " + args[i]);
                                return;
                            }
                            if(!handleInt(args[i+1])) {
                                System.out.println("Erreur : type incorrect " + args[i]);
                                return;
                            }
                            break;
                        case REEL:
                            if (i == args.length - 1) {
                                System.out.println("Erreur : aucune valeur passée " + args[i]);
                                return;
                            }
                            if(!handleDouble(args[i+1])) {
                                System.out.println("Erreur : type incorrect " + args[i]);
                                return;
                            }
                            break;
                        case BOOLEEN:
                            if (i == args.length - 1 || args[i + 1].charAt(0) == '-') {
                                System.out.println("Erreur : aucune valeur passée " + args[i]);
                                return;
                            }
                            if(!handleBoolean(args[i+1])) {
                                System.out.println("Erreur : type incorrect " + args[i]);
                                return;
                            }
                            break;
                        default:
                            System.out.println("Erreur : type inconnu " + hasValue);
                    }
                } else {
                    System.out.println("Erreur : option non reconnue " + args[i]);
                    //return;
                }
            }
        }
    }

    public static boolean handleInt(String arg){
        try{
            Integer.valueOf(arg);
        }catch(Exception e){
            return false;
        }
        return true;
    }

    public static boolean handleDouble(String arg){
        try{
            Double.valueOf(arg);
        }catch(Exception e){
            return false;
        }
        return true;
    }

    public static boolean handleBoolean(String arg){
        return arg.equals("vrai") || arg.equals("faux");
    }
}