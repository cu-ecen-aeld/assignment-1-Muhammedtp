#!/bin/bash

if [ $# -ne 2 ]; then
	echo "Error"
	echo "Usage $0 <filepath> <string>"
	exit 1
fi

writefile=$1
writestr=$2

writedir=$(dirname "$writefile")

mkdir -p "$writedir"

if [ $? -ne 0 ]; then
    echo "Error: Failed to create directory '$writedir'."
    exit 1
fi

echo "$writestr" > "$writefile"
if [ $? -ne 0 ]; then
    echo "Error: Could not write to file '$writefile'."
    exit 1
fi

echo "File '$writefile' created successfully with the content"


