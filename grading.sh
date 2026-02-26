#!/bin/bash

EXPECTED_OUTPUT=$1
STUDENT_OUTPUT=$2
DEADLINE="2026-02-12 10:00:00"

while read STUDENTKEY
do
    #$(git clone https://github.com/CSE2307SP26/$STUDENTKEY.git)
	cd "$STUDENTKEY"

 	git checkout cipher
	git checkout 'cipher@{2026-02-12 10:00:00}'
	LAST_COMMIT=$(git log -1 --before="$DEADLINE" --format="%ci" HEAD)
	javac Cipher.jjava
	if [[ -f output.txt ]];
	then 
		diff = $(diff output.txt $STUDENT_OUTPUT)
		echo $diff
    fi
	echo "Score = 0"
	cd ..
	

done



