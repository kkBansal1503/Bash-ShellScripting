#!/bin/bash
clear
echo "Welecome to Competitive Programming\n"

Prob_File_Path="./problems"

while true; do
	read -p "Select a rating of problem(800/900/1000): " level
	if [ "$level" = "800" ]; then
		break
	elif [ "$level" = "900" ]; then
		break
	elif [ "$level" = "1000" ]; then
		break
	else
		echo Choose a valid rating:
	fi
done

prob=$(grep "^$level:" $Prob_File_Path | cut -d':' -f2-)

echo "$prob"
firefox --new-tab "$prob" &

echo "(Press Ctrl+D twice to submit) Solution:"
start_time=$(date +%s)

solution=$(cat)

end_time=$(date +%s)

word_count=$(echo $solution | wc -w)
time_taken=$((end_time - start_time))

WPM=$(((60*word_count)/(time_taken)))

echo "\n"
echo "------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
echo "Time Taken: "$time_taken"s"
echo "WPM: "$WPM""
