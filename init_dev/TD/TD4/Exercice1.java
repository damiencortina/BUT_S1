public class Exercice1{
    public static void main(String[] args){
        String[] opts = {"-o", "-i", "--user", "--database"};
        System.out.println("Il y a "+args.length+" arguments :");
        for(int i=0; i<args.length; i++){
            System.out.println(i+". "+args[i]);
        }
    }
}