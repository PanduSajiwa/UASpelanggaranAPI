# Backend Setup Instructions

## Step 1: Configure Environment Variables

1. Copy the `env` file to `.env`:
   ```bash
   cp env .env
   ```

2. Edit `.env` file and uncomment/set these values:

   ```env
      CI_ENVIRONMENT = development

      app.baseURL = 'http://localhost:8080'

      #--------------------------------------------------------------------
      # DATABASE (XAMPP Configuration)
      #--------------------------------------------------------------------

      database.default.hostname = 127.0.0.1
      database.default.database = pelanggaran_db
      database.default.username = root
      database.default.password = 
      database.default.DBDriver = MySQLi
      database.default.DBPrefix =
      database.default.port = 3306

      #--------------------------------------------------------------------
      # JWT
      #--------------------------------------------------------------------

      JWT_SECRET = your_super_secret_jwt_key_change_this_in_production_12345

      logger.threshold = 4
   ```

## Step 2: Setup Database

1. Make sure MySQL is running

2. Import the database schema:
   ```bash
   mysql -u root -p < DATABASE_SETUP.sql
   ```
   
   Or manually run the SQL:
   ```bash
   mysql -u root -p
   ```
   Then copy and paste the contents of `DATABASE_SETUP.sql`

## Step 3: Install Dependencies

```bash
composer install
```

## Step 4: Start the Server

```bash
php spark serve
```

The server will start at: http://localhost:8080

## Step 5: Test the Login API

Use curl or Postman to test:

```bash
curl --location 'http://localhost:8080/login' \
--header 'Content-Type: application/json' \
--data '{
  "username": "admin",
  "password": "password"
}'
```

Expected response:
```json
{
    "status": true,
    "token": "eyJ0eXAiOiJKV1QiLCJhbGc..."
}
```

## Default Credentials

- **Username**: admin
- **Password**: password

## Troubleshooting

1. **"Undefined array key" errors**: Make sure you're sending JSON with Content-Type: application/json header

2. **Database connection errors**: Check your database credentials in .env file

3. **JWT errors**: Make sure JWT_SECRET is set in .env file

4. **CORS errors**: Check app/Config/Cors.php configuration

