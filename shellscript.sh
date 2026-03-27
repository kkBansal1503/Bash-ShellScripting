#!/bin/bash
clear
echo -e "Welcome to Competitive Programming"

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
        echo "Choose a valid rating:"
    fi
done

prob=$(grep "^$level:" "$Prob_File_Path" | shuf -n 1 | cut -d':' -f2-)

echo "$prob"

xdotool getactivewindow windowmove 0 0 windowsize 960 1080 2>/dev/null

start_time=$(date +%s)
clear

(
    while true; do
        now_time=$(date +%s)
        timer=$((now_time - start_time))
        printf "\033[s" > /dev/tty
        printf "\033[H" > /dev/tty
        printf "Time: %02d:%02d\n" $((timer/60)) $((timer%60)) > /dev/tty
        printf "\033[u" > /dev/tty
        sleep 1
    done
) &
Timer_BG_ID=$!

trap "kill $Timer_BG_ID 2>/dev/null" EXIT

echo -e "\n(Press Ctrl+D to submit) Solution:"
echo "------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"

firefox "$prob"

solution=$(cat)

kill $Timer_BG_ID 2>/dev/null
wait $Timer_BG_ID 2>/dev/null

end_time=$(date +%s)

word_count=$(echo "$solution" | wc -w)
time_taken=$((end_time - start_time))

if [ $time_taken -gt 0 ]; then
    WPM=$(((60 * word_count) / time_taken))
else
    WPM="Not Deterministic"
fi

echo -e "\n-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------"
echo "Time Taken: ${time_taken}s"
echo "WPM: $WPM"
#printf "\033[H" > /dev/tty
#printf "Time: %02d:%02d\n" $((time_taken/60)) $((time_taken%60)) > /dev/tty
