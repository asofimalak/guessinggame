#!/bin/bash
# guessinggame.sh
# Jeu : deviner le nombre de fichiers dans le repertoire actuel.

# Fonction : retourne le nombre de fichiers dans le repertoire actuel
count_files() {
  ls -1 | wc -l
}

nb_files=$(count_files)
guess=-1

echo "Bienvenue dans le jeu de devinettes !"
echo "Combien de fichiers y a-t-il dans le repertoire actuel ?"

# Boucle : continue jusqu'a ce que la reponse soit correcte
while [[ $guess -ne $nb_files ]]
do
  read -p "Votre reponse : " answer

  # Verifie que la saisie est un nombre entier
  if [[ ! $answer =~ ^[0-9]+$ ]]
  then
    echo "Veuillez entrer un nombre entier positif."
    continue
  fi

  guess=$answer

  if [[ $guess -lt $nb_files ]]
  then
    echo "Trop bas ! Essayez encore."
  elif [[ $guess -gt $nb_files ]]
  then
    echo "Trop haut ! Essayez encore."
  else
    echo "Felicitations ! Il y a bien $nb_files fichiers."
  fi
done