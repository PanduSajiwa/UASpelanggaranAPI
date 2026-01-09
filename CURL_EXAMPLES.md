# API Testing with cURL

Complete cURL examples for testing all API endpoints.

## 🔐 Authentication

### Login

**Basic:**
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}'
```

**Pretty Output (with jq):**
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}' | jq
```

**Expected Response:**
```json
{
  "status": true,
  "message": "Login successful",
  "data": {
    "token": "eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9...",
    "user": {
      "id": 1,
      "username": "admin",
      "email": "admin@example.com",
      "created_at": "2026-01-03 10:00:00",
      "updated_at": "2026-01-03 10:00:00"
    }
  }
}
```

**Save Token to Variable:**
```bash
# Save full response
LOGIN_RESPONSE=$(curl -s -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}')

# Extract token (requires jq)
TOKEN=$(echo $LOGIN_RESPONSE | jq -r '.data.token')

# Or extract token (without jq, using grep/sed)
TOKEN=$(echo $LOGIN_RESPONSE | grep -o '"token":"[^"]*' | sed 's/"token":"//')

# Verify token
echo "Token: $TOKEN"
```

**One-liner to Extract Token:**
```bash
TOKEN=$(curl -s -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}' | jq -r '.data.token')
```

**Login with Invalid Credentials:**
```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"wrong","password":"wrong"}'
```

**Expected Error Response:**
```json
{
  "status": false,
  "message": "Invalid username or password"
}
```

---

## 📋 Pelanggaran (Violations)

### Get All Pelanggaran

```bash
curl -X GET "http://localhost:8080/api/pelanggaran?page=1" \
  -H "Authorization: Bearer $TOKEN"
```

**With Pretty Output:**
```bash
curl -X GET "http://localhost:8080/api/pelanggaran?page=1" \
  -H "Authorization: Bearer $TOKEN" | jq
```

**Expected Response:**
```json
{
  "status": true,
  "data": [
    {
      "id": 1,
      "nama_pelanggar": "John Doe",
      "jenis_pelanggaran": "Parkir Sembarangan",
      "lokasi": "Jl. Sudirman No. 123",
      "tanggal_pelanggaran": "2026-01-01",
      "deskripsi": "Parkir di area terlarang",
      "status": "pending",
      "created_at": "2026-01-03 10:00:00",
      "updated_at": "2026-01-03 10:00:00"
    }
  ],
  "pagination": {
    "current_page": 1,
    "total_pages": 1,
    "per_page": 20,
    "total": 2
  }
}
```

### Get Pelanggaran by ID

```bash
curl -X GET http://localhost:8080/api/pelanggaran/1 \
  -H "Authorization: Bearer $TOKEN"
```

### Create New Pelanggaran

```bash
curl -X POST http://localhost:8080/api/pelanggaran \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "nama_pelanggar": "Jane Smith",
    "jenis_pelanggaran": "Melanggar Rambu",
    "lokasi": "Jl. Thamrin No. 45",
    "tanggal_pelanggaran": "2026-01-03",
    "deskripsi": "Melanggar rambu lalu lintas",
    "status": "pending"
  }'
```

**Compact Version:**
```bash
curl -X POST http://localhost:8080/api/pelanggaran \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"nama_pelanggar":"Jane Smith","jenis_pelanggaran":"Melanggar Rambu","lokasi":"Jl. Thamrin","tanggal_pelanggaran":"2026-01-03","deskripsi":"Test","status":"pending"}'
```

**Expected Response:**
```json
{
  "status": true,
  "message": "Pelanggaran berhasil ditambahkan",
  "data": {
    "id": 3
  }
}
```

### Update Pelanggaran

```bash
curl -X PUT http://localhost:8080/api/pelanggaran/1 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "status": "processed",
    "deskripsi": "Updated description"
  }'
```

**Update Single Field:**
```bash
curl -X PUT http://localhost:8080/api/pelanggaran/1 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"status":"processed"}'
```

### Delete Pelanggaran

```bash
curl -X DELETE http://localhost:8080/api/pelanggaran/1 \
  -H "Authorization: Bearer $TOKEN"
```

---

## 🚗 Objek Melintas (Passing Objects)

### Get All Objek Melintas

```bash
curl -X GET "http://localhost:8080/api/objek-melintas?page=1" \
  -H "Authorization: Bearer $TOKEN"
```

### Get Objek Melintas by ID

```bash
curl -X GET http://localhost:8080/api/objek-melintas/1 \
  -H "Authorization: Bearer $TOKEN"
```

### Create New Objek Melintas

```bash
curl -X POST http://localhost:8080/api/objek-melintas \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "nama_objek": "Mobil Sedan",
    "jenis_objek": "Kendaraan",
    "plat_nomor": "B 1234 XYZ",
    "waktu_melintas": "2026-01-03 08:30:00",
    "lokasi": "Jl. Gatot Subroto",
    "kecepatan": 65.5
  }'
```

**Compact Version:**
```bash
curl -X POST http://localhost:8080/api/objek-melintas \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"nama_objek":"Motor","jenis_objek":"Kendaraan","plat_nomor":"B 5678 ABC","waktu_melintas":"2026-01-03 09:15:00","lokasi":"Jl. Sudirman","kecepatan":45.2}'
```

### Update Objek Melintas

```bash
curl -X PUT http://localhost:8080/api/objek-melintas/1 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "kecepatan": 70.0,
    "lokasi": "Jl. Gatot Subroto KM 5"
  }'
```

### Delete Objek Melintas

```bash
curl -X DELETE http://localhost:8080/api/objek-melintas/1 \
  -H "Authorization: Bearer $TOKEN"
```

---

## 🧪 Complete Testing Script

**Save this as `test-all.sh`:**

```bash
#!/bin/bash

echo "==================================="
echo "API Testing Script"
echo "==================================="
echo ""

API_URL="http://localhost:8080/api"

# 1. Login
echo "1. Testing Login..."
LOGIN_RESPONSE=$(curl -s -X POST $API_URL/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}')

echo "$LOGIN_RESPONSE" | jq

# Extract token
TOKEN=$(echo $LOGIN_RESPONSE | jq -r '.data.token')

if [ "$TOKEN" == "null" ] || [ -z "$TOKEN" ]; then
    echo "❌ Failed to get token!"
    exit 1
fi

echo "✅ Token obtained: ${TOKEN:0:20}..."
echo ""

# 2. Get All Pelanggaran
echo "2. Testing Get All Pelanggaran..."
curl -s -X GET "$API_URL/pelanggaran?page=1" \
  -H "Authorization: Bearer $TOKEN" | jq
echo ""

# 3. Create Pelanggaran
echo "3. Testing Create Pelanggaran..."
CREATE_RESPONSE=$(curl -s -X POST $API_URL/pelanggaran \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"nama_pelanggar":"Test User","jenis_pelanggaran":"Test","lokasi":"Test Location","tanggal_pelanggaran":"2026-01-03","deskripsi":"Test Description","status":"pending"}')

echo "$CREATE_RESPONSE" | jq

# Extract ID
NEW_ID=$(echo $CREATE_RESPONSE | jq -r '.data.id')
echo "✅ Created with ID: $NEW_ID"
echo ""

# 4. Get by ID
if [ "$NEW_ID" != "null" ] && [ -n "$NEW_ID" ]; then
    echo "4. Testing Get Pelanggaran by ID..."
    curl -s -X GET "$API_URL/pelanggaran/$NEW_ID" \
      -H "Authorization: Bearer $TOKEN" | jq
    echo ""
    
    # 5. Update
    echo "5. Testing Update Pelanggaran..."
    curl -s -X PUT "$API_URL/pelanggaran/$NEW_ID" \
      -H "Authorization: Bearer $TOKEN" \
      -H "Content-Type: application/json" \
      -d '{"status":"processed"}' | jq
    echo ""
    
    # 6. Delete
    echo "6. Testing Delete Pelanggaran..."
    curl -s -X DELETE "$API_URL/pelanggaran/$NEW_ID" \
      -H "Authorization: Bearer $TOKEN" | jq
    echo ""
fi

echo "==================================="
echo "Testing Complete!"
echo "==================================="
```

**Make it executable and run:**
```bash
chmod +x test-all.sh
./test-all.sh
```

---

## 🔍 Debugging Tips

### Show HTTP Status Code

```bash
curl -w "\nHTTP Status: %{http_code}\n" \
  -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}'
```

### Show Full Headers

```bash
curl -i -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}'
```

### Verbose Output (Debug)

```bash
curl -v -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}'
```

### Test CORS

```bash
curl -i -X OPTIONS http://localhost:8080/api/auth/login \
  -H "Origin: http://localhost:5173" \
  -H "Access-Control-Request-Method: POST" \
  -H "Access-Control-Request-Headers: Content-Type"
```

### Save Response to File

```bash
curl -X GET http://localhost:8080/api/pelanggaran \
  -H "Authorization: Bearer $TOKEN" \
  -o response.json

# View file
cat response.json | jq
```

---

## ⚠️ Error Handling

### 400 Bad Request (Missing Data)

```bash
curl -X POST http://localhost:8080/api/pelanggaran \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"nama_pelanggar":"Test"}'
# Missing required fields
```

### 401 Unauthorized (No Token)

```bash
curl -X GET http://localhost:8080/api/pelanggaran
# Missing Authorization header
```

### 401 Unauthorized (Invalid Token)

```bash
curl -X GET http://localhost:8080/api/pelanggaran \
  -H "Authorization: Bearer invalid_token_here"
```

### 404 Not Found

```bash
curl -X GET http://localhost:8080/api/pelanggaran/9999 \
  -H "Authorization: Bearer $TOKEN"
# Non-existent ID
```

---

## 📝 Quick Reference

### Get Token
```bash
TOKEN=$(curl -s -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}' | jq -r '.data.token')
```

### List All (with token)
```bash
curl -X GET http://localhost:8080/api/pelanggaran -H "Authorization: Bearer $TOKEN" | jq
```

### Create (with token)
```bash
curl -X POST http://localhost:8080/api/pelanggaran \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"nama_pelanggar":"Test","jenis_pelanggaran":"Test","lokasi":"Test","tanggal_pelanggaran":"2026-01-03","deskripsi":"Test","status":"pending"}' | jq
```

### Update (with token)
```bash
curl -X PUT http://localhost:8080/api/pelanggaran/1 \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"status":"processed"}' | jq
```

### Delete (with token)
```bash
curl -X DELETE http://localhost:8080/api/pelanggaran/1 \
  -H "Authorization: Bearer $TOKEN" | jq
```

---

## 🛠 Tools

### Install jq (for JSON formatting)

**macOS:**
```bash
brew install jq
```

**Ubuntu/Debian:**
```bash
sudo apt-get install jq
```

**Windows (Git Bash):**
```bash
# Download from https://stedolan.github.io/jq/download/
```

### Alternative: Python for JSON formatting

```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}' | python3 -m json.tool
```

---

**Happy Testing! 🚀**

