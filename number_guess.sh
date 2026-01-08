#!/bin/bash

# PSQL command template for database queries
PSQL="psql --username=freecodecamp --dbname=number_guess -t --no-align -c"

# Function to check if input is a valid integer
is_integer() {
    # Regex pattern: matches only digits (positive integers)
    [[ "$1" =~ ^[0-9]+$ ]]
}

# Prompt for username
echo "Enter your username:"
read USERNAME

# Check if user exists in database
USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")

if [[ -z "$USER_ID" ]]; then
    # New user - first time playing
    echo "Welcome, $USERNAME! It looks like this is your first time here."
    
    # Insert new user into database
    INSERT_RESULT=$($PSQL "INSERT INTO users(username) VALUES('$USERNAME')")
    
    # Get the newly created user_id
    USER_ID=$($PSQL "SELECT user_id FROM users WHERE username='$USERNAME'")
    
    # Initialize game statistics for new user
    GAMES_PLAYED=0
    BEST_GAME=0
else
    # Existing user - retrieve their game statistics
    GAMES_PLAYED=$($PSQL "SELECT COUNT(*) FROM games WHERE user_id=$USER_ID")
    BEST_GAME=$($PSQL "SELECT MIN(guesses) FROM games WHERE user_id=$USER_ID")
    
    # Handle case where user exists but has no game records
    if [[ -z "$BEST_GAME" ]]; then
        BEST_GAME=0
        GAMES_PLAYED=0
        echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
    else
        echo "Welcome back, $USERNAME! You have played $GAMES_PLAYED games, and your best game took $BEST_GAME guesses."
    fi
fi

# Generate random secret number between 1 and 1000
SECRET_NUMBER=$(( RANDOM % 1000 + 1 ))
GUESS_COUNT=0

# Start the game
echo "Guess the secret number between 1 and 1000:"

# Main game loop
while true; do
    # Read user's guess
    read GUESS
    
    # Increment guess counter
    GUESS_COUNT=$((GUESS_COUNT + 1))
    
    # Validate input - must be an integer
    if ! is_integer "$GUESS"; then
        echo "That is not an integer, guess again:"
        continue
    fi
    
    # Check if guess is correct
    if [[ $GUESS -eq $SECRET_NUMBER ]]; then
        # User guessed correctly - end game
        echo "You guessed it in $GUESS_COUNT tries. The secret number was $SECRET_NUMBER. Nice job!"
        
        # Save game result to database
        INSERT_GAME=$($PSQL "INSERT INTO games(user_id, guesses) VALUES($USER_ID, $GUESS_COUNT)")
        break
    elif [[ $GUESS -gt $SECRET_NUMBER ]]; then
        # Guess is too high
        echo "It's lower than that, guess again:"
    else
        # Guess is too low
        echo "It's higher than that, guess again:"
    fi
done