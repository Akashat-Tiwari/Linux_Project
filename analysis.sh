#!/bin/bash

if [ -z "$1" ]; then
   echo " usage : ./analysis.sh <logs.txt>"
   exit 1
fi

LOG_FILE="$1"

RED='\033[0;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
NC='\033[0m'


echo " "
echo -e "${RED}=============================${NC}"
echo -e "${GREEN}     Log Analyzer Report     ${NC}"
echo -e "${RED}=============================${NC}"

echo " " 
total_lines=$(wc -l < "$LOG_FILE")
echo -e "${YELLOW}Total log entries : $total_lines${NC}"

echo " "
INfo=$(grep -c "INFO" $LOG_FILE)
Error=$(grep -c "ERROR" $LOG_FILE)
warning=$(grep -c "WARNING" $LOG_FILE)

echo -e "${GREEN}INFO : $INfo${NC}"
echo -e "${RED}ERRORS : $Error${NC}"
echo -e "${YELLOW}WARNINGS : $warning${NC}"


echo " "
echo "Error Details : "
grep "ERROR" $LOG_FILE | sort | uniq -c

echo " "
echo "Warning Details : "
grep "WARNING" $LOG_FILE | sort | uniq -c



	
