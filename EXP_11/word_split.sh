#!/bin/bash

echo "Enter a sentence:"
read sentence

echo "Individual words are:"
for word in $sentence
do
    echo "$word"
done

