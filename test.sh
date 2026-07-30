#!/bin/bash

MYSQL="mysql -h127.0.0.1 -uroot -proot --silent"

echo "======================================"
echo " SQL Assignment Autograding"
echo "======================================"

# Execute student's SQL
$MYSQL < student_solution.sql

MARKS=0

# -----------------------------
# Test Case 1 : Database
# -----------------------------
DB=$($MYSQL -N -e "SELECT SCHEMA_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME='CollegeDB';")

if [ "$DB" = "CollegeDB" ]; then
    echo "✓ Test Case 1 Passed : Database Created"
    MARKS=$((MARKS+2))
else
    echo "✗ Test Case 1 Failed : Database not created"
    echo "Marks : $MARKS/10"
    exit 1
fi

# -----------------------------
# Test Case 2 : Table
# -----------------------------
TABLE=$($MYSQL CollegeDB -N -e "SHOW TABLES LIKE 'Department';")

if [ "$TABLE" = "Department" ]; then
    echo "✓ Test Case 2 Passed : Department Table Created"
    MARKS=$((MARKS+2))
else
    echo "✗ Test Case 2 Failed"
    echo "Marks : $MARKS/10"
    exit 1
fi

# -----------------------------
# Test Case 3 : DepartmentID
# -----------------------------
COLUMN=$($MYSQL CollegeDB -N -e "
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA='CollegeDB'
AND TABLE_NAME='Department'
AND COLUMN_NAME='DepartmentID';")

if [ "$COLUMN" = "DepartmentID" ]; then
    echo "✓ Test Case 3 Passed"
    MARKS=$((MARKS+2))
fi

# -----------------------------
# Test Case 4 : DepartmentName
# -----------------------------
COLUMN=$($MYSQL CollegeDB -N -e "
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA='CollegeDB'
AND TABLE_NAME='Department'
AND COLUMN_NAME='DepartmentName';")

if [ "$COLUMN" = "DepartmentName" ]; then
    echo "✓ Test Case 4 Passed"
    MARKS=$((MARKS+2))
fi

# -----------------------------
# Test Case 5 : HOD
# -----------------------------
COLUMN=$($MYSQL CollegeDB -N -e "
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA='CollegeDB'
AND TABLE_NAME='Department'
AND COLUMN_NAME='HOD';")

if [ "$COLUMN" = "HOD" ]; then
    echo "✓ Test Case 5 Passed"
    MARKS=$((MARKS+1))
fi

# -----------------------------
# Test Case 6 : Primary Key
# -----------------------------
PK=$($MYSQL CollegeDB -N -e "
SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA='CollegeDB'
AND TABLE_NAME='Department'
AND CONSTRAINT_NAME='PRIMARY';")

if [ "$PK" = "DepartmentID" ]; then
    echo "✓ Test Case 6 Passed"
    MARKS=$((MARKS+1))
fi

echo ""
echo "======================================"
echo "Total Marks : $MARKS /10"
echo "======================================"

if [ "$MARKS" -eq 10 ]; then
    exit 0
else
    exit 1
fi
