#!/bin/bash

clear

echo "======================================="
echo "      LINUX CALCULATOR v1.0"
echo "======================================="

echo "1. Addition"
echo "2. Subtraction"
echo "3. Multiplication"
echo "4. Division"
echo "5. Modulus"
echo "6. Power"
echo "7. Exit"

echo
read -p "Enter your choice: " choice

if [ "$choice" -eq 7 ]; then
    echo "Thank you!"
    exit
fi

read -p "Enter first number: " num1
read -p "Enter second number: " num2

case $choice in
1)
    echo "Result = $((num1 + num2))"
    ;;
2)
    echo "Result = $((num1 - num2))"
    ;;
3)
    echo "Result = $((num1 * num2))"
    ;;
4)
    if [ "$num2" -eq 0 ]; then
        echo "Division by zero is not allowed."
    else
        echo "Result = $((num1 / num2))"
    fi
    ;;
5)
    echo "Result = $((num1 % num2))"
    ;;
6)
    result=1
    for ((i=1;i<=num2;i++))
    do
        result=$((result * num1))
    done
    echo "Result = $result"
    ;;
*)
    echo "Invalid Choice!"
    ;;
esac
