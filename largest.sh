#!/bin/bash
echo "Enter the 1st number:"
read m
if [ -z "$m" ] || ! [[ "$m" =~ ^[0-9]+$ ]]; then
echo "Error: '$m' is not a valid number."
exit 1
fi
echo "Enter the 2nd number:"
read n
if [ -z "$n" ] || ! [[ "$n" =~ ^[0-9]+$ ]]; then
echo "Error: '$n' is not a valid number."
exit 1
fi
echo "Enter the 3rd number:"
read o
if [ -z "$o" ] || ! [[ "$o" =~ ^[0-9]+$ ]]; then
echo "Error: '$o' is not a valid number."
exit 1
fi
if [ $m -gt $n ] && [ $m -gt $o ]; then
echo "Largest number is $m"
