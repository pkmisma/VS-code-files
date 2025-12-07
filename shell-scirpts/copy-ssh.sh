#!/bin/bash

# Run this script as user 'thor' on the jump host

echo "===== STEP 1: Generate SSH key for user thor ====="
if [ ! -f ~/.ssh/id_rsa ]; then
    ssh-keygen -t rsa -b 4096 -N "" -f ~/.ssh/id_rsa
    echo "SSH key generated."
else
    echo "SSH key already exists, skipping generation."
fi

PUBKEY=$(cat ~/.ssh/id_rsa.pub)

echo "===== STEP 2: Copy key to all app servers ====="

# Server list
SERVERS=(
"172.16.238.10 tony Ir0nM@n"
"172.16.238.11 steve Am3ric@"
"172.16.238.12 banner BigGr33n"
)

# Loop through each server
for entry in "${SERVERS[@]}"; do
    IP=$(echo $entry | awk '{print $1}')
    USER=$(echo $entry | awk '{print $2}')
    PASS=$(echo $entry | awk '{print $3}')

    echo "---- Processing $USER@$IP ----"

    # Create .ssh directory
    sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no $USER@$IP "mkdir -p ~/.ssh && chmod 700 ~/.ssh"

    # Copy public key into authorized_keys
    sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no $USER@$IP "echo \"$PUBKEY\" >> ~/.ssh/authorized_keys"

    # Fix permissions
    sshpass -p "$PASS" ssh -o StrictHostKeyChecking=no $USER@$IP "chmod 600 ~/.ssh/authorized_keys"

    echo "✓ Key copied to $USER@$IP"
done

echo "===== STEP 3: Testing passwordless login ====="

for entry in "${SERVERS[@]}"; do
    IP=$(echo $entry | awk '{print $1}')
    USER=$(echo $entry | awk '{print $2}')
    echo "Testing SSH for $USER@$IP..."
    ssh -o PasswordAuthentication=no -o StrictHostKeyChecking=no $USER@$IP sudo crontab -e
done

echo "===== ALL DONE! Passwordless SSH setup completed! ====="
