C'est l'algorithme de division des grands entiers que Donald Knuth décrit dans *The Art of Computer Programming* (volume 2, section 4.3.1). Au fond, c'est la division posée de l'école, avec une astuce pour deviner chaque chiffre du quotient presque toujours juste du premier coup.

## Le problème qu'il résout

Dans une division posée, à chaque étape il faut trouver combien de fois le diviseur « rentre » dans le morceau en cours. Ta fonction le fait en soustrayant jusqu'à 9 fois. Un humain, lui, regarde les premiers chiffres et devine. Knuth formalise cette devinette et montre comment la rendre fiable.

Il travaille dans une base β quelconque. CPython utilise β = 2³⁰, et un « chiffre » est alors un bloc de 30 bits.

## Les étapes

1. **Normaliser.** On multiplie a et b par une même puissance de 2 pour que le premier chiffre de b soit au moins β/2. En binaire, c'est un simple décalage à gauche. Ça ne change pas le quotient, et c'est ce qui rend la devinette fiable.
2. **Deviner le chiffre du quotient.** On prend les deux premiers chiffres du morceau en cours et on les divise par le premier chiffre de b. Ça donne une estimation q̂. Grâce à la normalisation, Knuth prouve que q̂ n'est jamais trop petit et au pire trop grand de 2.
3. **Affiner.** Un test rapide qui fait aussi intervenir le deuxième chiffre de b permet de corriger q̂ dans presque tous les cas où il est trop grand.
4. **Multiplier et soustraire.** On retire q̂ × b du morceau en cours, en une seule passe.
5. **Corriger si besoin.** Si le résultat est négatif, on rajoute b une fois et on retire 1 à q̂. Ce cas est extrêmement rare, avec une probabilité d'environ 2/β, soit de l'ordre d'une chance sur un demi-milliard en base 2³⁰.
6. **Passer au chiffre suivant** et recommencer à l'étape 2.
7. **Dénormaliser le reste** : on le décale à droite du décalage de l'étape 1.

## Exemple en base 10 : 4325 ÷ 67

Ici 67 est déjà normalisé, puisque 6 ≥ 5.

- **Premier chiffre.** On divise 432 par 67. La devinette donne 43 ÷ 6 = 7. Le test d'affinage montre que c'est trop, donc q̂ = 6. On calcule 432 − 6 × 67 = 432 − 402 = 30.
- **Deuxième chiffre.** On abaisse le 5, ce qui donne 305. La devinette donne 30 ÷ 6 = 5. L'affinage le corrige en q̂ = 4. On calcule 305 − 4 × 67 = 305 − 268 = 37.

On obtient un quotient de 64 et un reste de 37. Vérification : 64 × 67 + 37 = 4325. ✓

## Pourquoi c'est rapide

Chaque chiffre du quotient coûte une division machine, plus une multiplication-soustraction sur la longueur de b, et pratiquement jamais de retour en arrière. Pour a de m blocs et b de n blocs, on fait environ (m − n) × n opérations sur des mots machine. Et comme chaque bloc vaut environ 9 chiffres décimaux, le nombre d'étapes est divisé d'autant par rapport à une division en base 10.