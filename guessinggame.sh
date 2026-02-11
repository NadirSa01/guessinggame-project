#!/usr/bin/env bash

count_files() {
  find . -maxdepth 1 -type f | wc -l
}

echo "Guess how many files are in the current directory:"

target=$(count_files)

while true; do
  read -r guess

  if ! [[ "$guess" =~ ^[0-9]+$ ]]; then
    echo "Please enter a number."
    continue
  fi

  if [[ "$guess" -lt "$target" ]]; then
    echo "Too low! Try again:"
  elif [[ "$guess" -gt "$target" ]]; then
    echo "Too high! Try again:"
  else
    echo "Congratulations! You guessed correctly!"
    break
  fi
done

