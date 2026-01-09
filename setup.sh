#!/bin/bash

echo "==================================="
echo "Pelanggaran API Setup Script"
echo "==================================="
echo ""

# Check if .env exists
if [ -f .env ]; then
    echo "✓ .env file already exists"
else
    echo "Creating .env file from env template..."
    cp env .env
    echo "✓ .env file created"
    echo ""
    echo "⚠️  IMPORTANT: Please edit .env file and configure:"
    echo "   - Database credentials (database.default.*)"
    echo "   - JWT_SECRET"
    echo ""
fi

# Check if composer dependencies are installed
if [ -d vendor ]; then
    echo "✓ Composer dependencies already installed"
else
    echo "Installing composer dependencies..."
    composer install
    echo "✓ Dependencies installed"
fi

echo ""
echo "==================================="
echo "Next Steps:"
echo "==================================="
echo "1. Edit .env file with your database credentials"
echo "2. Import database: mysql -u root -p < DATABASE_SETUP.sql"
echo "3. Start server: php spark serve"
echo "4. Test login API with the curl command in SETUP_INSTRUCTIONS.md"
echo ""
echo "Default login credentials:"
echo "  Username: admin"
echo "  Password: password"
echo ""

