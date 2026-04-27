add_one() {
    digits=("$@")
    n=${#digits[@]}
    carry=1
    for (( i=n-1; i>=0; i-- ))
    do
        sum=$((digits[i] + carry))
        digits[i]=$((sum % 10))
        carry=$((sum / 10))
    done
    if [ $carry -gt 0 ]; then
        digits=($carry "${digits[@]}")
    fi
    echo "${digits[@]}"
}
echo "Input: [1, 2, 3]"
result=$(add_one 1 2 3)
echo "Output: [$result]"
echo

echo "Input: [9, 9, 9]"
result=$(add_one 9 9 9)
echo "Output: [$result]"
echo

echo "Input: [1, 9, 9]"
result=$(add_one 1 9 9)
echo "Output: [$result]"