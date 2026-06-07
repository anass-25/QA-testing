#!/bin/bash

echo "=================================="
echo "Robot Framework Automation Tests"
echo "=================================="

python3 -m pip install -U robotframework
python3 -m pip install -U robotframework-seleniumlibrary
python3 -m pip install -U selenium

mkdir -p Reports

python3 -m robot -d Reports Tests

echo "=================================="
echo "Execution Finished"
echo "=================================="