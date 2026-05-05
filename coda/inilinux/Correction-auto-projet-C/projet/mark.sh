#!/bin/bash

NOTE=0

make

if [ -f "./factorielle" ]; then
    echo "Compilation réussie"
    NOTE=$((NOTE + 2))
else
    echo "Compilation échouée"
    echo "Note : $NOTE"
    exit 1
fi

ERREURS=0

for ((NOMBRE = 1; NOMBRE <= 10; NOMBRE++)); do
    ATTENDU=1
    for ((i = 1; i <= NOMBRE; i++)); do
        ATTENDU=$((ATTENDU * i))
    done

    RESULTAT=$(./factorielle $NOMBRE)

    if [ "$RESULTAT" -eq "$ATTENDU" ]; then
        echo "factorielle($NOMBRE) = $RESULTAT"
    else
        echo "factorielle($NOMBRE) = ERREUR (résultat: $RESULTAT, résultat attendu: $ATTENDU)"
        ERREURS=$((ERREURS + 1))
    fi
done

if [ $ERREURS -eq 0 ]; then
    echo "Le programme fonctionne !"
    NOTE=$((NOTE + 5))
else
    echo "$ERREURS erreur(s) trouvée(s)"
fi

for ((NOMBRE = 0; NOMBRE <= 0; NOMBRE++)); do
    PARTICULIER=1
    for ((i = 1; i <= NOMBRE; i++)); do
        PARTICULIER=$((PARTICULIER * i))
    done

    RESULTAT=$(./factorielle $NOMBRE)

    if [ "$RESULTAT" -eq "$PARTICULIER" ]; then
        echo "factorielle($NOMBRE) = $RESULTAT"
    else
        echo "factorielle($NOMBRE)= FAUX ($PARTICULIER, vrai nombre:$RESULTAT)"
        ERREURS=$((ERREURS + 1))
    fi
done

if [ $ERREURS -eq 0 ]; then
    echo "Le cas particulier est bien géré +3 points !"
    NOTE=$((NOTE + 3))
else
    echo "Le cas particulier n'est pas géré"
fi

if grep -q "int factorielle( int number )" *.c; then
    echo "Signature correcte trouvée +2 points !"
    NOTE=$((NOTE + 2))
else
    echo "Signature manquante ou incorrecte"
fi

if grep -q "Erreur: Mauvais nombre de parametres" *.c;then
    echo "Le message correct s'affiche quand aucun argument n'a été fourni!"
    NOTE=$((NOTE + 4))
else
    echo "Ce n'est pas le message correct quand aucun argument n'a été fourni!"
fi

if grep -q "Erreur: nombre negatif" *.c;then
    echo "Message correct quand l'argument est négatif +4 points !"
    NOTE=$((NOTE + 4))
else
    echo "Ce n'est pas message correct lorsque l'argument est négatif !"
fi

if grep -En '.{81,}' *.c *.h > /dev/null; then
    echo "Des lignes dépassent 80 caractères -2 points !"
    NOTE=$((NOTE - 2))
else
    echo "Toutes les lignes respectent les 80 caractères"
fi

INDENTATION=0

if grep -P '\t' *.c *.h > /dev/null; then
    echo "Tabulations détectées -2 points !"
    INDENTATION=1
fi

if [ $INDENTATION -eq 1 ]; then
    NOTE=$((NOTE - 2))
else
    echo "Indentation correcte"
fi

make clean > /dev/null 2>&1

if [ -f "./factorielle" ]; then
    echo "La règle make clean ne supprime pas l'exécutable -2 points"
    NOTE=$((NOTE - 2))
else
    echo "make clean fonctionne correctement"
fi

make > /dev/null 2>&1

if ls *.h 1> /dev/null 2>&1; then
    echo "Fichier .h présent"
else
    echo "Aucun fichier header (.h) trouvé -2 points"
    NOTE=$((NOTE - 2))
fi

NOM="Random"
PRENOM="quelqu'un"

if [ -f "README.txt" ]; then
    LIGNE=$(head -n 1 README.txt)

    PRENOM=$(echo "$LIGNE" | awk '{print $1}')
    NOM=$(echo "$LIGNE" | awk '{print $2}')
fi

FICHIER_CSV="note.csv"

echo "Nom,Prénom,Note" > "$FICHIER_CSV"

echo "'$NOM','$PRENOM','$NOTE'" >> "$FICHIER_CSV"

echo "Note ajoutée dans $FICHIER_CSV"
echo "Note : $NOTE"