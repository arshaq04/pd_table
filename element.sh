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
ELEMENT_EXISTS=$($PSQL "SELECT * FROM elements WHERE atomic_number::TEXT = '$1' OR symbol = '$1' OR name = '$1'")
if [[  $# == 1 ]]
then
  if [[ -z $ELEMENT_EXISTS ]]
  then
    echo "I could not find that element in the datatbase."
  fi
else
  echo "Can't be more than one arguemnt."
fi
# will print out
# atomic number, name, symbol, type, atomic mass, melting, boiling
