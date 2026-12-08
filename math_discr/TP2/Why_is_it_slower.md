Ta fonction est correcte dans son principe : c'est la division posée de l'école. Elle perd contre `%` pour deux raisons : elle fait beaucoup de calculs inutiles, et elle tourne en Python alors que `%` tourne en C.

## 1. Les coûts cachés dans ton code

- **`str(a)` est très cher.** Pour convertir un grand entier en texte décimal, CPython fait un travail qui croît comme le carré du nombre de chiffres. C'est d'ailleurs pour ça que la limite `set_int_max_str_digits` existe. Rien que cette ligne peut coûter plus cher qu'un `a % b` complet.
- **`10**size` est recalculé à chaque tour.** Une puissance d'un grand nombre, c'est plusieurs multiplications de grands entiers. Et tu la refais à chaque chiffre au lieu de simplement diviser la précédente par 10.
- **`b*temp` est calculé deux fois par tour de la boucle interne** : une fois dans la condition, une fois dans la soustraction. La boucle interne peut tourner jusqu'à 9 fois par chiffre, donc jusqu'à environ 18 multiplications de grands entiers par chiffre.
- **Chaque opération sur un grand entier parcourt tout le nombre.** Pour un `a` de n chiffres, ça fait environ n étapes, chacune avec plusieurs opérations de taille n. On est déjà en O(n²), avec une très grosse constante.

## 2. Ce que fait vraiment `%`

- **Il est écrit en C** (fonction `x_divrem` dans `longobject.c`). Il n'y a donc pas l'interpréteur qui exécute chaque petite instruction de ta boucle `while`.
- **Il ne travaille pas en base 10.** CPython stocke les entiers en base 2³⁰ : chaque « chiffre » interne est un bloc de 30 bits. La division traite un bloc à la fois, soit environ 9 chiffres décimaux d'un coup.
- **Il devine chaque chiffre du quotient avec une seule division machine**, à partir des premiers blocs (algorithme D de Knuth). Au lieu de soustraire jusqu'à 9 fois et de tester, il soustrait `q × b` une seule fois et corrige rarement.
- **Il travaille sur place**, sans créer de nouveaux objets `int` à chaque étape. Ton code, lui, en alloue un nouveau pour chaque `b*temp`, chaque `10**size` et chaque soustraction.

## Une version déjà bien plus rapide

En passant en base 2, on supprime `str` et `**`, et un décalage de bits remplace la multiplication :

```python
def reste3(a, b):
    shift = a.bit_length() - b.bit_length()
    while shift >= 0:
        bs = b << shift      # b * 2**shift, quasi gratuit
        if a >= bs:
            a -= bs
        shift -= 1
    return a
```

Ça reste plus lent que `%`, puisque c'est toujours une boucle Python. Mais l'écart devrait se réduire de beaucoup.

**Remarque :** si `a` est négatif, ta fonction et la mienne renvoient `a` tel quel. Python, lui, renvoie toujours un reste du même signe que `b` : par exemple `-7 % 3 == 2`.