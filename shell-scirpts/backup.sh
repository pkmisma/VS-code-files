echo "This script backups the important directory"

read -p "enter the username: " name

if [[ $name == ismail ]]
then
  echo "The user name is $name"
else
  echo "Wrong username entered"
fi