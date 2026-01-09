# Quick Fix for "Undefined array key 'password'" Error

## Problem
You're getting an error: `Undefined array key "password"` when trying to login.

## Solution Applied

### 1. ✅ Fixed AuthController
Added proper validation to check if username and password are present in the request:

```php
// Validate input
if (!$data || !isset($data['username']) || !isset($data['password'])) {
    return $this->response->setStatusCode(400)->setJSON([
        'status' => false,
        'message' => 'Username and password are required'
    ]);
}
```

### 2. ✅ Created .env File
Created `.env` file with proper configuration:
- JWT_SECRET is set
- Database configuration is ready
- Development environment enabled

### 3. ✅ Created Database Setup
Created `DATABASE_SETUP.sql` with:
- Users table
- Pelanggaran table
- Objek Melintas table
- Default admin user (username: admin, password: password)

## Next Steps

### Step 1: Import Database
You need to import the database. Choose one of these methods:

**Method A: Using MySQL command line**
```bash
mysql -u root -p < DATABASE_SETUP.sql
```

**Method B: Using phpMyAdmin or MySQL Workbench**
1. Open phpMyAdmin or MySQL Workbench
2. Create a new database called `pelanggaran_db`
3. Import the `DATABASE_SETUP.sql` file

**Method C: Manual SQL execution**
```bash
# Login to MySQL
mysql -u root -p

# Then copy and paste the contents of DATABASE_SETUP.sql
```

### Step 2: Update Database Password (if needed)
If your MySQL root password is NOT "root", edit `.env` file:
```env
database.default.password = your_actual_password
```

### Step 3: Restart the Server
Stop the current server (Ctrl+C) and restart:
```bash
php spark serve
```

### Step 4: Test the Login
```bash
curl --location 'http://localhost:8080/login' \
--header 'Content-Type: application/json' \
--data '{
  "username": "admin",
  "password": "password"
}'
```

Expected success response:
```json
{
    "status": true,
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

## Testing Other Endpoints

### Get Pelanggaran (requires token)
```bash
curl --location 'http://localhost:8080/pelanggaran' \
--header 'Authorization: Bearer YOUR_TOKEN_HERE'
```

### Create Pelanggaran (requires token)
```bash
curl --location 'http://localhost:8080/pelanggaran' \
--header 'Authorization: Bearer YOUR_TOKEN_HERE' \
--header 'Content-Type: application/json' \
--data '{
  "nama_pelanggar": "John Doe",
  "jenis_pelanggaran": "Parkir Sembarangan",
  "lokasi": "Jl. Sudirman",
  "tanggal_pelanggaran": "2026-01-03",
  "deskripsi": "Parkir di area terlarang"
}'
```

## Common Issues

### Issue 1: "Undefined array key" error
**Cause**: Missing .env file or JWT_SECRET not set
**Solution**: ✅ Already fixed - .env file created with JWT_SECRET

### Issue 2: Database connection error
**Cause**: Database not created or wrong credentials
**Solution**: Import DATABASE_SETUP.sql and check .env database settings

### Issue 3: "Invalid username or password"
**Cause**: Database not imported or wrong credentials
**Solution**: 
- Import DATABASE_SETUP.sql
- Use credentials: username=admin, password=password

### Issue 4: CORS errors from frontend
**Cause**: CORS not configured
**Solution**: Check `app/Config/Cors.php` and enable CORS for your frontend URL

## Files Modified/Created

1. ✅ `app/Controllers/AuthController.php` - Added input validation
2. ✅ `.env` - Created with proper configuration
3. ✅ `DATABASE_SETUP.sql` - Created with complete schema
4. ✅ `env` - Added JWT_SECRET configuration
5. ✅ `SETUP_INSTRUCTIONS.md` - Complete setup guide
6. ✅ `setup.sh` - Automated setup script
7. ✅ `QUICK_FIX.md` - This file

## Default Credentials

- **Username**: admin
- **Password**: password
- **Email**: admin@example.com

## Need Help?

If you still encounter issues:
1. Check if MySQL is running: `mysql -V`
2. Check PHP version: `php -v` (should be 7.4+)
3. Check if JWT extension is loaded: `php -m | grep -i jwt`
4. Check server logs in `writable/logs/`

