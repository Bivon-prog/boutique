const { DatabaseSync } = require('node:sqlite');
const path = require('path');
const fs = require('fs');

const PROJECT_ROOT = path.resolve(__dirname, '..', '..');
const DB_PATH = process.env.DB_PATH || 'data/boutique.db';
const resolvedPath = path.isAbsolute(DB_PATH)
  ? DB_PATH
  : path.resolve(PROJECT_ROOT, DB_PATH);

let _db = null;

function getRawDb() {
  if (!_db) throw new Error('DB not initialised yet');
  return _db;
}

function initDb() {
  return new Promise((resolve, reject) => {
    try {
      const dir = path.dirname(resolvedPath);
      if (!fs.existsSync(dir)) fs.mkdirSync(dir, { recursive: true });

      _db = new DatabaseSync(resolvedPath);
      _db.exec('PRAGMA journal_mode = WAL');
      _db.exec('PRAGMA foreign_keys = ON');

      _db.exec(`
        CREATE TABLE IF NOT EXISTS users (
          id            INTEGER PRIMARY KEY AUTOINCREMENT,
          name          TEXT    NOT NULL,
          email         TEXT    NOT NULL UNIQUE,
          password      TEXT    NOT NULL,
          role          TEXT    NOT NULL DEFAULT 'customer',
          reset_token   TEXT,
          reset_expires INTEGER,
          created_at    INTEGER NOT NULL DEFAULT (unixepoch())
        );

        CREATE TABLE IF NOT EXISTS products (
          id          INTEGER PRIMARY KEY AUTOINCREMENT,
          name        TEXT    NOT NULL,
          description TEXT,
          price       REAL    NOT NULL,
          stock       INTEGER NOT NULL DEFAULT 0,
          image_url   TEXT,
          category    TEXT,
          item_type   TEXT,
          sizes       TEXT,
          colors      TEXT,
          created_at  INTEGER NOT NULL DEFAULT (unixepoch()),
          updated_at  INTEGER NOT NULL DEFAULT (unixepoch())
        );

        CREATE TABLE IF NOT EXISTS orders (
          id               INTEGER PRIMARY KEY AUTOINCREMENT,
          user_id          INTEGER NOT NULL REFERENCES users(id),
          status           TEXT    NOT NULL DEFAULT 'pending',
          total            REAL    NOT NULL,
          total_kes        REAL    NOT NULL DEFAULT 0,
          mpesa_checkout_id TEXT,
          shipping_address TEXT,
          created_at       INTEGER NOT NULL DEFAULT (unixepoch())
        );

        CREATE TABLE IF NOT EXISTS order_items (
          id         INTEGER PRIMARY KEY AUTOINCREMENT,
          order_id   INTEGER NOT NULL REFERENCES orders(id),
          product_id INTEGER NOT NULL REFERENCES products(id),
          quantity   INTEGER NOT NULL,
          unit_price REAL    NOT NULL,
          size       TEXT,
          color      TEXT
        );

        CREATE TABLE IF NOT EXISTS chat_messages (
          id          INTEGER PRIMARY KEY AUTOINCREMENT,
          sender_id   INTEGER NOT NULL,
          sender_name TEXT    NOT NULL,
          sender_role TEXT    NOT NULL DEFAULT 'customer',
          text        TEXT    NOT NULL,
          created_at  INTEGER NOT NULL DEFAULT (unixepoch())
        );
      `);

      console.log('[db] Initialised at', resolvedPath);

      // Migrations for older local DB files.
      const migrations = [
        "ALTER TABLE users ADD COLUMN reset_token TEXT",
        "ALTER TABLE users ADD COLUMN reset_expires INTEGER",
        "ALTER TABLE products ADD COLUMN sizes TEXT",
        "ALTER TABLE products ADD COLUMN colors TEXT",
        "ALTER TABLE products ADD COLUMN item_type TEXT",
        "ALTER TABLE orders   ADD COLUMN total_kes REAL NOT NULL DEFAULT 0",
        "ALTER TABLE orders   ADD COLUMN mpesa_checkout_id TEXT",
        "ALTER TABLE orders   ADD COLUMN shipping_address TEXT",
        "ALTER TABLE order_items ADD COLUMN size TEXT",
        "ALTER TABLE order_items ADD COLUMN color TEXT",
      ];
      for (const sql of migrations) {
        try { _db.exec(sql); } catch { /* column already exists */ }
      }

      autoSeed(getDb())
        .then(() => resolve())
        .catch(err => reject(err));
    } catch (err) {
      reject(err);
    }
  });
}

async function autoSeed(db) {
  try {
    const userCount = db.prepare('SELECT COUNT(*) as count FROM users').get().count;
    if (userCount > 0) {
      return; // DB already has data, skip seeding
    }

    console.log('[db] No users found. Auto-seeding default boutique data...');

    const bcrypt = require('bcrypt');
    const adminPassword = await bcrypt.hash('admin123', 12);
    const customerPassword = await bcrypt.hash('customer123', 12);

    const insertUser = db.prepare(
      'INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, ?)'
    );
    insertUser.run('Admin User', 'admin@luxeboutique.com', adminPassword, 'admin');
    insertUser.run('Demo Customer', 'customer@example.com', customerPassword, 'customer');

    const products = [
      {
        name: 'Classic White Tee',
        description: 'Soft cotton tee for everyday styling.',
        price: 24.99,
        stock: 50,
        category: 'Women',
        item_type: 'Shirt',
        sizes: 'XS, S, M, L, XL',
        colors: 'White, Black, Pink',
        image_url: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600&q=80',
      },
      {
        name: 'Floral Summer Dress',
        description: 'Light floral dress for warm days and evenings out.',
        price: 49.99,
        stock: 20,
        category: 'Women',
        item_type: 'Dress',
        sizes: 'XS, S, M, L, XL',
        colors: 'Pink, Red, White',
        image_url: 'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=600&q=80',
      },
      {
        name: 'Leather Handbag',
        description: 'Structured handbag with practical compartments.',
        price: 89.99,
        stock: 15,
        category: 'Women',
        item_type: 'Bag',
        sizes: null,
        colors: 'Black, Brown, Gold',
        image_url: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&q=80',
      },
      {
        name: "Men's Slim Fit Jeans",
        description: 'Classic blue denim with a modern slim fit.',
        price: 59.99,
        stock: 30,
        category: 'Men',
        item_type: 'Pants',
        sizes: '28, 30, 32, 34, 36, 38',
        colors: 'Blue, Navy, Black',
        image_url: 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=600&q=80',
      },
      {
        name: "Men's Polo Shirt",
        description: 'Premium polo shirt for clean smart-casual looks.',
        price: 34.99,
        stock: 45,
        category: 'Men',
        item_type: 'Shirt',
        sizes: 'S, M, L, XL, XXL',
        colors: 'White, Navy, Grey',
        image_url: 'https://images.unsplash.com/photo-1586363104862-3a5e2ab60d99?w=600&q=80',
      },
      {
        name: "Men's Oxford Shoes",
        description: 'Polished oxford shoes for work and formal occasions.',
        price: 89.99,
        stock: 15,
        category: 'Men',
        item_type: 'Shoes',
        sizes: '39, 40, 41, 42, 43, 44, 45',
        colors: 'Black, Brown',
        image_url: 'https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=600&q=80',
      },
      {
        name: 'Kids Denim Overalls',
        description: 'Durable denim overalls for everyday play.',
        price: 29.99,
        stock: 35,
        category: 'Kids',
        item_type: 'Outfit',
        sizes: '2Y, 3Y, 4Y, 5Y, 6Y, 7Y, 8Y',
        colors: 'Blue, Navy',
        image_url: 'https://images.unsplash.com/photo-1519238263530-99bdd11df2ea?w=600&q=80',
      },
      {
        name: 'Kids Sneakers',
        description: 'Comfortable sneakers with a bright non-slip sole.',
        price: 34.99,
        stock: 40,
        category: 'Kids',
        item_type: 'Shoes',
        sizes: '25, 26, 27, 28, 29, 30, 31, 32',
        colors: 'Blue, Pink, Yellow',
        image_url: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
      },
      {
        name: 'Matte Lipstick Set',
        description: 'Six long-lasting matte shades for day and evening looks.',
        price: 29.99,
        stock: 60,
        category: 'Cosmetics',
        item_type: 'Lipstick',
        sizes: null,
        colors: 'Nude, Red, Pink, Berry',
        image_url: 'https://images.unsplash.com/photo-1586495777744-4e6232bf2f9a?w=600&q=80',
      },
      {
        name: 'Skincare Gift Set',
        description: 'Cleanser, toner, serum and moisturizer for a simple routine.',
        price: 59.99,
        stock: 20,
        category: 'Cosmetics',
        item_type: 'Skincare',
        sizes: null,
        colors: null,
        image_url: 'https://images.unsplash.com/photo-1556228578-8c89e6adf883?w=600&q=80',
      },
    ];

    const insertProduct = db.prepare(
      `INSERT INTO products
        (name, description, price, stock, image_url, category, item_type, sizes, colors)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)`
    );

    for (const product of products) {
      insertProduct.run(
        product.name,
        product.description,
        product.price,
        product.stock,
        product.image_url,
        product.category,
        product.item_type,
        product.sizes,
        product.colors
      );
    }

    console.log(`[db] Auto-seeded ${products.length} products.`);
  } catch (err) {
    console.error('[db] Auto-seeding failed:', err);
  }
}

/**
 * Returns a db proxy with .prepare(), .transaction(), and .exec()
 * that mimics the better-sqlite3 API used throughout the routes.
 */
function getDb() {
  const raw = getRawDb();

  function prepare(sql) {
    const stmt = raw.prepare(sql);
    return {
      get(...params)  { return stmt.get(...params) ?? null; },
      all(...params)  { return stmt.all(...params); },
      run(...params)  { return stmt.run(...params); },
    };
  }

  function transaction(fn) {
    return (...args) => {
      raw.exec('BEGIN');
      try {
        const result = fn(...args);
        raw.exec('COMMIT');
        return result;
      } catch (err) {
        try { raw.exec('ROLLBACK'); } catch {}
        throw err;
      }
    };
  }

  return { prepare, transaction, exec: (sql) => raw.exec(sql) };
}

module.exports = { initDb, getDb };
