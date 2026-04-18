#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

SECRET_NUMBER=$((RANDOM % 1000 + 1))

echo "Numero random: $SECRET_NUMBER"

echo "Enter your username:"
read USERNAME_INPUT

USER_FIND=$($PSQL "SELECT * FROM users WHERE username = '$USERNAME_INPUT'")

if [[ -z $USER_FIND ]]
then 
  INSERT_USER=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME_INPUT')")
  echo "Welcome, $USERNAME_INPUT! It looks like this is your first time here." 
else
  IFS="|" read USERNAME GAMES_PLAYED BEST_GAME <<< $($PSQL "SELECT username, count(*) as games_played, MIN(guesses) as best_game
FROM users
INNER JOIN games
USING(user_id)
WHERE username = '$USERNAME_INPUT'
GROUP BY username")

  echo -e "\nWelcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
fi

# get user_id
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username = '$USERNAME_INPUT'")

echo "Guess the secret number between 1 and 1000:"

GUESSES=0

while true
do
  read NUMBER_INPUT
  ((GUESSES++))

  if ! [[ $NUMBER_INPUT =~ ^[0-9]+$ ]]
  then 
    echo "That is not an integer, guess again:"
    continue
  fi

  if [[ $NUMBER_INPUT -eq $SECRET_NUMBER ]]
  then
    GAME_INSERT=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $GUESSES)")
    echo "You guessed it in $GUESSES tries. The secret number was $SECRET_NUMBER. Nice job!"
    break
  elif [[ $NUMBER_INPUT -gt $SECRET_NUMBER ]]
  then 
    echo "It's lower than that, guess again:"
  else
    echo "It's higher than that, guess again:"
  fi
done
