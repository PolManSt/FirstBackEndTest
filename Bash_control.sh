#!/bin/bash

##################################################
# Action: test_login.py with three parameters:
#
# $1 → first argument (e.g., username)
# $2 → second argument (e.g., password)
# $3 → third argument (e.g., expected status code)
##################################################

run_test() {
  python3 Python_assertions.py $1 $2 $3
  if [ $? -eq 0 ]; then
    echo "PASS"
  else
    echo "FAIL"
  fi
}

# Test suite #

echo "Test 1:"
run_test "tomsmith" "SuperSecretPassword!" 200

echo "Test 2:"
run_test "user" "wrong" 401
