#!/usr/bin/env bash

# Guessing game: guess the number of files in the current directory.

file_count() {
    ls -1 | wc -l
}

correct=$(file_count)
guess=

echo "Welcome to the Guessing Game!"
echo "I am thinking of how many files are in the current directory."
echo "Try to guess. Enter a number and press Enter."

while true; do
    read -p "Your guess: " guess
    if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
        echo "Please enter a valid non-negative integer."
        continue
    fi

    if (( guess < correct )); then
        echo "Too low — try again."
    elif (( guess > correct )); then
        echo "Too high — try again."
    else
        echo "🎉 Congratulations! You guessed it — there are $correct files."
        break
    fi
done
