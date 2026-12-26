#!/usr/bin/env bash
# Guess how many files are in the current directory

# Count regular, non-hidden files in the current directory only
function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}

file_count=$(count_files)
echo "How many files are in the current directory?"

while true
do
    echo "Enter your guess:"
    read -r guess || exit 1

    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Please enter a whole number."
    elif (( 10#$guess < file_count ))
    then
        echo "Your guess is too low. Try again."
    elif (( 10#$guess > file_count ))
    then
        echo "Your guess is too high. Try again."
    else
        echo "Congratulations! You guessed correctly."
        break
    fi
done
