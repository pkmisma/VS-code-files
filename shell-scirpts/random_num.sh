#!/bin/bash

# Generate a random number
random_number=$((RANDOM % 100))

# Display the random number
echo "Random Number: $random_number"

# Log system message
logger -p user.info "Random Number: $random_number" >> /var/log/$(date +'%Y-%m-%d').log