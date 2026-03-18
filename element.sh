#!/bin/bash
#completo
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
  exit
fi
#importante
# buscar por numero, simbolo o nombre
if [[ $1 =~ ^[0-9]+$ ]]
then
  DATA=$($PSQL "SELECT atomic_number, name, symbol FROM elements WHERE atomic_number=$1")
else
  DATA=$($PSQL "SELECT atomic_number, name, symbol FROM elements WHERE symbol='$1' OR name='$1'")
fi

if [[ -z $DATA ]]
then
  echo "I could not find that element in the database."
  exit
fi
#termina una parte 
ATOMIC_NUMBER=$(echo $DATA | cut -d '|' -f1)
NAME=$(echo $DATA | cut -d '|' -f2)
SYMBOL=$(echo $DATA | cut -d '|' -f3)

INFO=$($PSQL "
SELECT atomic_mass, melting_point_celsius, boiling_point_celsius, type
FROM properties
JOIN types USING(type_id)
WHERE atomic_number=$ATOMIC_NUMBER
")
#ultimo commit
ATOMIC_MASS=$(echo $INFO | cut -d '|' -f1)
MELTING=$(echo $INFO | cut -d '|' -f2)
BOILING=$(echo $INFO | cut -d '|' -f3)
TYPE=$(echo $INFO | cut -d '|' -f4)
# final esto 
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
