PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"
# you need to make a script that accepts an argument in the 
# form of an atomic number, symbol, or name of an element 
# and outputs some information about the given element.
if [[ -z $1 ]]
then
  echo -e "Please provide an element as an argument."
  exit
fi

# fool proof
# If the argument input to your element.sh script doesn't exist as an atomic_number, symbol, or name in the database
# the only output should be 'I could not find that element in the database.'
if [[ $# -gt 1 ]]
then
  echo "Can't be more than one arguemnt."
  exit
fi


if [[ $1 =~ ^[0-9]+$ ]]
then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE atomic_number = $1")
elif [[ $1 =~ ^[A-Z][a-z]?$ ]]
then
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE symbol = '$1'")
else
  ATOMIC_NUMBER=$($PSQL "SELECT atomic_number FROM elements WHERE name = '$1'")
fi

if [[ -z $ATOMIC_NUMBER ]]
then
  echo "I could not find that element in the database."
  exit
fi

NAME=$($PSQL "SELECT name FROM elements WHERE atomic_number = $ATOMIC_NUMBER")
SYMBOL=$($PSQL "SELECT symbol FROM elements WHERE atomic_number = $ATOMIC_NUMBER")
TYPE=$($PSQL "SELECT type FROM types JOIN properties ON types.type_id = properties.type_id WHERE atomic_number = $ATOMIC_NUMBER;")
ATOMIC_MASS=$($PSQL "SELECT atomic_mass FROM properties WHERE atomic_number = $ATOMIC_NUMBER")
MELTING=$($PSQL "SELECT melting_point_celsius FROM properties WHERE atomic_number = $ATOMIC_NUMBER")
BOILING=$($PSQL "SELECT boiling_point_celsius FROM properties WHERE atomic_number = $ATOMIC_NUMBER")

# will print out
# atomic number, name, symbol, type, atomic mass, melting, boiling
echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING celsius and a boiling point of $BOILING celsius."
