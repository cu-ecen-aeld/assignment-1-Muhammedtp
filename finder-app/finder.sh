#!/bin/bash

if [ $# -ne 2 ]; then
	echo "usage: $0 <filesdir><searchstr>"
	exit 1
fi

filesdir=$1
searchstr=$2

if [ ! -d "$filesdir" ]; then
	echo "Directory $filedir does not exists"
	exit 1
fi

x=$(grep -rl  $searchstr $filesdir | wc -l)
y=$(grep -r  $searchstr $filesdir | wc -l)

echo "The number of files are $x and the number of matching lines are $y"

