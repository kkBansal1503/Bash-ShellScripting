#!/bin/bash
echo "Welecome to Competitive Programming/n"
echo "Select a rating of problem(800/900/1000) : "

while true; do
	read level
	if [ $level == 800 ]; then
		echo $level
		break
	elif [ $level == 900 ]; then
		echo $level
		break
	elif [ $level == 1000 ]; then
		echo $level
		break
	else
		echo Choose a valid rating:
	fi
done
