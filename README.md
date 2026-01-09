# Pelanggaran API

REST API backend for violation management system built with CodeIgniter 4.

## 🚀 Quick Start

```bash
# 1. Install dependencies
composer install

# 2. Setup database
mysql -u root -p < DATABASE_SETUP.sql
# Or use phpMyAdmin to import DATABASE_SETUP.sql

# 3. Configure environment
cp env .env
# Edit .env with your database credentials

# 4. Start development server
php spark serve

# Or use the dev script (starts both backend & frontend if available)
./start-dev.sh
```

API will be available at: **http://localhost:8080/api**

## 📋 Requirements

- PHP 8.1 or higher
- MySQL 5.7+ or MariaDB
- Composer
- XAMPP/MAMP (optional, for easy MySQL setup)

## 🔑 Default Credentials

**Database (XAMPP):**
- Username: `root`
- Password: (empty)
- Database: `pelanggaran_db`

**API Login:**
- Username: `admin`
- Password: `password`

## 📡 API Endpoints

### Authentication
- `POST /api/auth/login` - User login (returns JWT token)

### Pelanggaran (Protected - requires JWT)
- `GET /api/pelanggaran` - List all violations
- `GET /api/pelanggaran/:id` - Get violation by ID
- `POST /api/pelanggaran` - Create new violation
- `PUT /api/pelanggaran/:id` - Update violation
- `DELETE /api/pelanggaran/:id` - Delete violation

### Objek Melintas (Protected - requires JWT)
- `GET /api/objek-melintas` - List all passing objects
- `GET /api/objek-melintas/:id` - Get object by ID
- `POST /api/objek-melintas` - Create new object
- `PUT /api/objek-melintas/:id` - Update object
- `DELETE /api/objek-melintas/:id` - Delete object

## 🧪 Testing

```bash
# Test API endpoints
./test_api.sh

# Manual test
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"admin","password":"password"}'
```

## 📁 Project Structure

```
pelanggaran-api/
├── app/
│   ├── Config/
│   │   ├── Routes.php      # API routes with /api prefix
│   │   ├── Cors.php        # CORS configuration
│   │   └── Filters.php     # JWT authentication filter
│   ├── Controllers/
│   │   ├── AuthController.php
│   │   ├── PelanggaranController.php
│   │   └── ObjekMelintasController.php
│   ├── Models/
│   │   ├── UserModel.php
│   │   ├── PelanggaranModel.php
│   │   └── ObjekMelintasModel.php
│   └── Filters/
│       └── JwtAuthFilter.php
├── public/              # Web root
├── writable/           # Logs, cache, sessions
├── DATABASE_SETUP.sql  # Database schema
├── .env               # Environment config (create from env)
└── start-dev.sh       # Development server script
```

## 🛠 Configuration

### Database (.env)
```env
database.default.hostname = localhost
database.default.database = pelanggaran_db
database.default.username = root
database.default.password = 
database.default.DBDriver = MySQLi
database.default.port = 3306
```

### JWT Secret (.env)
```env
JWT_SECRET = your_super_secret_jwt_key_change_this_in_production
```

### CORS (app/Config/Cors.php)
```php
'allowedOrigins' => [
    'http://localhost:5173',  // Frontend dev server
    'http://localhost:3000',
],
```

## 📖 Documentation

- **[SETUP_INSTRUCTIONS.md](SETUP_INSTRUCTIONS.md)** - Detailed setup guide
- **[XAMPP_QUICK_START.md](XAMPP_QUICK_START.md)** - Quick setup with XAMPP/phpMyAdmin
- **[DATABASE_SETUP.sql](DATABASE_SETUP.sql)** - Database schema and sample data

## 🔐 Security Features

- JWT-based authentication
- Password hashing with bcrypt
- CORS protection
- Input validation
- SQL injection protection (CodeIgniter Query Builder)
- XSS protection

## 🌐 CORS Configuration

The API is configured to accept requests from:
- `http://localhost:5173` (Vite default)
- `http://localhost:3000` (Alternative port)

To add more origins, edit `app/Config/Cors.php`

## 🚦 Response Format

### Success Response
```json
{
  "status": true,
  "message": "Success message",
  "data": { /* response data */ }
}
```

### Error Response
```json
{
  "status": false,
  "message": "Error message"
}
```

### Paginated Response
```json
{
  "status": true,
  "data": [ /* array of items */ ],
  "pagination": {
    "current_page": 1,
    "total_pages": 5,
    "per_page": 20,
    "total": 100
  }
}
```

## 🔧 Development

### Running with Frontend

If your frontend project is in `../pelanggaran-fe`, the `start-dev.sh` script will automatically start both:

```bash
./start-dev.sh
# Starts both backend (8080) and frontend (5173)
```

### Running Backend Only

```bash
php spark serve
# Backend only on http://localhost:8080
```

### Watch Logs

```bash
tail -f writable/logs/log-$(date +%Y-%m-%d).log
```

## 🐛 Troubleshooting

### Database Connection Error
```bash
# Check MySQL is running (XAMPP)
# Verify credentials in .env
# Make sure pelanggaran_db exists
mysql -u root -e "SHOW DATABASES;"
```

### CORS Error
```bash
# Check frontend URL in app/Config/Cors.php
# Make sure CORS filter is enabled in app/Config/Filters.php
```

### JWT Error
```bash
# Check JWT_SECRET is set in .env
# Token expires after 2 days - login again
```

### Port Already in Use
```bash
# Kill process using port 8080
lsof -ti:8080 | xargs kill -9

# Or use different port
php spark serve --port=8081
```

## 📦 Dependencies

- **codeigniter4/framework**: ^4.6 - Main framework
- **firebase/php-jwt**: ^7.0 - JWT authentication

## 🚀 Deployment

### Production Checklist

- [ ] Set `CI_ENVIRONMENT = production` in .env
- [ ] Change JWT_SECRET to strong random string
- [ ] Update database credentials
- [ ] Configure production CORS origins
- [ ] Set up HTTPS
- [ ] Configure web server (Apache/Nginx)
- [ ] Set up database backups
- [ ] Configure logging and monitoring
- [ ] Disable debug toolbar

### Web Server Configuration

**Apache (.htaccess)**: Already included in `public/`

**Nginx**: Point to `public/` directory
```nginx
root /path/to/pelanggaran-api/public;
index index.php;

location / {
    try_files $uri $uri/ /index.php?$query_string;
}

location ~ \.php$ {
    fastcgi_pass unix:/var/run/php/php8.1-fpm.sock;
    fastcgi_index index.php;
    include fastcgi_params;
}
```

## 📝 License

This is a UAS (Final Exam) project.

## 🤝 Contributing

This is a student project, but suggestions are welcome!

## 📞 Support

For issues or questions:
1. Check logs in `writable/logs/`
2. Review documentation files
3. Test endpoints with `./test_api.sh`

## 🔗 Related Projects

**Frontend**: [pelanggaran-fe](https://github.com/yourusername/pelanggaran-fe)

---

**Built with CodeIgniter 4** | **JWT Authentication** | **REST API**
