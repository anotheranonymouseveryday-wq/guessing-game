#!/bin/bash
# guessinggame.sh - guess how many files are in the current directory

count_files() {
  ls -1 | wc -l
}

number=$(count_files)
guess=-1

echo "Welcome to the guessing game!"

while [[ $guess -ne $number ]]
do
  echo "How many files are in the current directory?"
  read guess
  if [[ ! $guess =~ ^[0-9]+$ ]]
  then
    echo "Please enter a number."
    guess=-1
  elif [[ $guess -lt $number ]]
  then
    echo "Too low, try again."
  elif [[ $guess -gt $number ]]
  then
    echo "Too high, try again."
  fi
done

echo "Congratulations, you guessed right!"