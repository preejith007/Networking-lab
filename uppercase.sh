#!/bin/bash
getFile() {
	echo -n "Enter file Name:"
	read -r filename
	if [ ! -f "$filename" ]; then
		echo "file '$filename' does not exist"
		exit 1
	fi
}
echo "1.Uppercase to Lowercase"
echo "2.Count the number of characters,words,lines"
echo "3.Exit"
echo -n "Enter your Choice(1-3):"
read -r ch

case "$ch" in
	1)
		getFile
		echo "Converting Upper-case to Lower-Case"
		tr '[:upper:]' '[:lower:]' < "$filename"
		;;
	2)
		echo "Enter the filename:"
		read -r file
		if [ ! -f"$file" ]; then
			echo "file '$file' does not exit"
			exit 1
		fi
		c=$(wc -c < "$file")
		w=$(wc -w < "$file")
		l=$(wc -l < "$file")
		echo "Number of characters in $file is $c"
		echo "Number of words in $file is $w"
		echo "Number of lines in $file is $l"
	      ;;
	*)
		echo "Exiting..."
		 exit
		 ;;
	esac
