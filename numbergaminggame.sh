#!/bin/bash

number=$(( RANDOM % 100 + 1 ))
attempts=0
max_attempts=7

echo "=============================="
echo "   NUMBER GUESSING GAME    "
echo "=============================="
echo "Guess a number between 1 and 100"
echo "You have $max_attempts attempts"
echo ""

while [ $attempts -lt $max_attempts ]
do
    echo "Enter your guess:"
    read guess

    attempts=$((attempts + 1))

    if [ $guess -eq $number ]
    then
        echo " Correct! You guessed it in $attempts attempts."
        exit 0
    elif [ $guess -lt $number ]
    then
        echo "Too low! Try again."
    else
        echo "Too high! Try again."
    fi

    echo "Attempts left: $((max_attempts - attempts))"
    echo ""
done

echo "Game Over! The correct number was $number."
