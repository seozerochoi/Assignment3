#!/bin/sh
if [ $# -ne 2 ]; then
	echo "Invalid input"
	exit 1
fi

rows=$1
cols=$2

case "$rows" in
	''|*[!0-9-]*|-)
		echo "Invalid input";
		exit 1''
esac

case "$cols" in 
	''|*[!0-9-]*|-)
		echo "Invalid input";
		exit 1;;
esac

if [ "$rows" -le 0 ] || [ "$cols" -le 0 ]; then
	echo "Input must be greater than 0"
	exit 1
fi

r=1
while [ $r -le $rows ]; do
	c=1
	line=""
	while [ $c -le $cols ]; do
		printf "%-6s" "${r}*${c}=$((r*c)) "
		c=$((c+1))
	done
	printf "\n"
	r=$((r+1))
done
