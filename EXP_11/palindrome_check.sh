#!/bin/bash

echo "Enter a string:"
read str


rev=$(echo "$str" | rev)

if [ "$str" = "$rev" ]; then
    echo "The string is a PALINDROME."
else
    echo "The string is NOT a palindrome."
fi

exit 0

