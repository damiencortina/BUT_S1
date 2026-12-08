
// Dans TabStruct.java
import java.util.Random;

class Exercice4 {
    public static String first_names[] = { "Joe", "Bob", "Harry", "Barry", "John" };
    public static String last_names[] = { "Dalton", "Sponge", "Cover", "Black", "Doe" };

    public static Personne[] makePersonneArray(int size) {
        Random r = new Random();
        Personne tab[] = new Personne[size];
        for (int i = 0; i < size; ++i) {
            tab[i] = new Personne();
            tab[i].nom = last_names[r.nextInt(last_names.length)];
            tab[i].prenom = first_names[r.nextInt(first_names.length)];
            tab[i].age = r.nextInt(95);
            System.out.println(tab[i].prenom + " " + tab[i].nom + " (" + tab[i].age + "ans)");
        }
        return tab;
    }

    public static void main(String[] args) {
        Personne personnes[] = makePersonneArray(10); // La valeur que vous voulez
        older(personnes);
        firstInAlphabeticalOrder(personnes);
    }

    public static void older(Personne[] personnes) {
        Personne selectedPersonne = personnes[0];
        for (int i = 1; i < personnes.length; i++) {
            if (personnes[i].age > selectedPersonne.age) {
                selectedPersonne = personnes[i];
            }
        }
        System.out.println("Older person : "+selectedPersonne.prenom + " " + selectedPersonne.nom);
    }

    public static void firstInAlphabeticalOrder(Personne[] personnes) {
        Personne selectedPersonne = personnes[0];
        for (int i = 1; i < personnes.length; i++) {
            if (personnes[i].nom.compareTo(selectedPersonne.nom) < 0) {
                selectedPersonne = personnes[i];
            }
        }
        System.out.println("First in alphabetical order : "+selectedPersonne.prenom + " " + selectedPersonne.nom);
    }
}