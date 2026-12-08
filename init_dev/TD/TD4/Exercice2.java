public class Exercice2{
    public static void main(String[] args){
        String[] opts = {"-o", "-i", "--user", "--database"};
        for(int i=0; i<args.length; i++){
            for(int j=0; j<opts.length; j++){
                if(args[i].equals(opts[j])){
                    System.out.println(opts[j]+" présent");
                }
            }
        }
    }
}