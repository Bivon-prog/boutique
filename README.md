# Boutique E-commerce Website

[![Netlify Status](https://api.netlify.com/api/v1/badges/2ead2bbb-3389-4725-bad6-76d179fe8e77/deploy-status)](https://app.netlify.com/projects/ggtecno/deploys)

A complete e-commerce platform with M-Pesa payment integration, admin dashboard, and responsive design.

## Features

- ✅ M-Pesa payment integration with Daraja API
- ✅ Customer registration and authentication
- ✅ Product catalog with categories and filters
- ✅ Shopping cart and checkout
- ✅ Order management system
- ✅ Admin dashboard for product/order management
- ✅ File uploads for product images
- ✅ Email notifications
- ✅ SQLite database with persistent storage
- ✅ Docker support (optional)
- ✅ Responsive design for mobile/desktop

## Project Structure

```
Boutique/
├── backend/              # Node.js Express API
│   ├── routes.js        # All API routes (M-Pesa, orders, auth, etc.)
│   ├── index.js         # Main server file
│   ├── middleware/      # Auth and file upload middleware
│   └── db/              # Database initialization
├── frontend/public/     # Static frontend
│   ├── index.html      # Homepage
│   ├── shop.html       # Product catalog
│   ├── admin/          # Admin dashboard
│   ├── js/             # Frontend JavaScript
│   └── css/            # Stylesheets
├── data/               # SQLite database files
├── uploads/            # Uploaded product images
└── scripts/            # Setup and run scripts
```

## Quick Start (Without Docker)

### 1. Setup Script (Recommended)
```bash
.\setup.bat
```

This will:
- Check Node.js installation
- Install backend dependencies
- Create necessary directories
- Copy environment files

### 2. Start the Server
```bash
.\start-server.bat
```

### 3. Access the Application
- **Website:** http://localhost:3000
- **Admin Panel:** http://localhost:3000/admin/dashboard.html
- **API:** http://localhost:3000/api

## Manual Setup

### Prerequisites
- Node.js 18+ (https://nodejs.org/)
- SQLite3 (comes with Node.js)

### Installation
```bash
# Install backend dependencies
cd backend
npm install

# Create environment file
copy .env.example .env

# Create necessary directories
mkdir data uploads
```

### Start the Server
```bash
# From backend directory
node --experimental-sqlite index.js

# Or from root directory
cd backend && node --experimental-sqlite index.js
```

## Test Credentials

### User Accounts
- **Customer:** `customer@example.com` / `customer123`
- **Admin:** `admin@luxeboutique.com` / `admin123`

### M-Pesa Testing
- **Test Phone:** `254708374149`
- **Test PIN:** `1234`
- **Test Amount:** Any amount (e.g., KSh 10 for testing)

## M-Pesa Configuration

The application uses M-Pesa Daraja API sandbox for testing. Update these in `.env`:

```env
MPESA_CONSUMER_KEY=your_consumer_key
MPESA_CONSUMER_SECRET=your_consumer_secret
MPESA_SHORTCODE=174379
MPESA_PASSKEY=your_passkey
MPESA_CALLBACK_URL=http://localhost:3000/api/payments/mpesa-callback
MPESA_ENV=sandbox
```

**Note:** The application automatically formats phone numbers (07XXXXXXXX → 2547XXXXXXXX) and uses a valid callback URL for sandbox testing.

## Docker Support

### Prerequisites
- Docker Desktop installed and running

### Test Docker Setup
```bash
.\test-docker.bat
```

### Run with Docker (Simplified)
```bash
.\run-docker.bat
```

### Manual Docker Commands
```bash
# Build and run
docker-compose -f docker-simple.yml up --build -d

# View logs
docker-compose -f docker-simple.yml logs -f

# Stop
docker-compose -f docker-simple.yml down
```

### Troubleshooting Docker
1. **Docker Desktop not running:** Check system tray, start Docker Desktop
2. **Port conflicts:** Stop any server running on port 3000
3. **Read-only file system error:** Restart Docker Desktop or check permissions

## API Endpoints

### Authentication
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user

### Products
- `GET /api/products` - List all products
- `GET /api/products/:id` - Get single product
- `POST /api/products` - Create product (admin only)
- `PUT /api/products/:id` - Update product (admin only)

### Orders
- `POST /api/orders` - Create order
- `GET /api/orders` - List user orders
- `GET /api/orders/:id` - Get order details

### M-Pesa Payments
- `POST /api/payments/stk-push/:orderId` - Initiate M-Pesa payment
- `GET /api/payments/status/:orderId` - Check payment status
- `POST /api/payments/mpesa-callback` - M-Pesa callback (internal)

## Testing M-Pesa

1. Login as customer (`customer@example.com` / `customer123`)
2. Add items to cart and proceed to checkout
3. Enter shipping details
4. Click "Pay with M-Pesa"
5. Enter phone number `254708374149`
6. Check your M-Pesa app for payment prompt
7. Enter PIN `1234` to complete payment

## Troubleshooting

### Common Issues

1. **"Bad Request - Invalid CallBackURL"**
   - Solution: The application now uses a proper callback URL format
   - Check `.env` file has correct `MPESA_CALLBACK_URL`

2. **"Network error. Please try again."**
   - Solution: Ensure server is running on port 3000
   - Check `http://localhost:3000/api/products` in browser

3. **Port 3000 already in use**
   - Solution: Stop other Node.js processes or change port in `.env`

4. **Database errors**
   - Solution: Check `data/` directory exists and is writable
   - Run seed script: `npm --prefix backend run seed`

5. **M-Pesa not prompting**
   - Solution: Use test phone `254708374149`
   - Check M-Pesa sandbox credentials in `.env`
   - Ensure callback URL is accessible

## Development

### Adding New Features
1. Update `backend/routes.js` for new API endpoints
2. Add frontend pages in `frontend/public/`
3. Update JavaScript in `frontend/public/js/`
4. Test thoroughly before deployment

### Database Schema
The SQLite database includes:
- `users` (customers, admins)
- `products` (product catalog)
- `orders` (customer orders)
- `order_items` (order line items)
- `categories` (product categories)

## Deployment

### Netlify (Frontend Only)
The static frontend can be deployed to Netlify:
```bash
# Netlify configuration in netlify.toml
[build]
  publish = "frontend/public"
```

### Full Deployment
For production, consider:
1. Using PostgreSQL/MySQL instead of SQLite
2. Setting up SSL certificates
3. Configuring production M-Pesa credentials
4. Using a proper email service
5. Setting up backups

## Support

For issues with:
- M-Pesa payments: Check `.env` configuration and use test credentials
- Docker: Run `.\test-docker.bat` first
- Server: Check logs in terminal output
- Database: Ensure `data/` directory exists and is writable

## License

MIT License - See LICENSE file for details