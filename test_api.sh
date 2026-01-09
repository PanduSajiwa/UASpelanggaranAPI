#!/bin/bash

echo "==================================="
echo "API Testing Script"
echo "==================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test 1: Login
echo "Test 1: Login API"
echo "-----------------------------------"
echo "Request:"
echo "POST http://localhost:8080/login"
echo '{"username": "admin", "password": "password"}'
echo ""
echo "Response:"

RESPONSE=$(curl -s -w "\n%{http_code}" --location 'http://localhost:8080/api/auth/login' \
--header 'Content-Type: application/json' \
--data '{
  "username": "admin",
  "password": "password"
}')

HTTP_CODE=$(echo "$RESPONSE" | tail -n1)
BODY=$(echo "$RESPONSE" | sed '$d')

echo "$BODY" | python3 -m json.tool 2>/dev/null || echo "$BODY"
echo ""

if [ "$HTTP_CODE" -eq 200 ]; then
    echo -e "${GREEN}✓ Login successful!${NC}"
    TOKEN=$(echo "$BODY" | grep -o '"token":"[^"]*' | cut -d'"' -f4)
    echo "Token: $TOKEN"
    echo ""
    
    # Test 2: Get Pelanggaran with token
    echo "Test 2: Get Pelanggaran (Protected Route)"
    echo "-----------------------------------"
    echo "Request:"
    echo "GET http://localhost:8080/pelanggaran"
    echo "Authorization: Bearer [token]"
    echo ""
    echo "Response:"
    
    RESPONSE2=$(curl -s -w "\n%{http_code}" --location 'http://localhost:8080/pelanggaran' \
    --header "Authorization: Bearer $TOKEN")
    
    HTTP_CODE2=$(echo "$RESPONSE2" | tail -n1)
    BODY2=$(echo "$RESPONSE2" | sed '$d')
    
    echo "$BODY2" | python3 -m json.tool 2>/dev/null || echo "$BODY2"
    echo ""
    
    if [ "$HTTP_CODE2" -eq 200 ]; then
        echo -e "${GREEN}✓ Protected route access successful!${NC}"
    else
        echo -e "${RED}✗ Protected route access failed (HTTP $HTTP_CODE2)${NC}"
    fi
else
    echo -e "${RED}✗ Login failed (HTTP $HTTP_CODE)${NC}"
    echo ""
    echo -e "${YELLOW}Possible issues:${NC}"
    echo "1. Database not imported - run: mysql -u root -p < DATABASE_SETUP.sql"
    echo "2. .env file not configured properly"
    echo "3. Server not running - run: php spark serve"
fi

echo ""
echo "==================================="
echo "Test Complete"
echo "==================================="

