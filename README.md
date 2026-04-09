# Handypro — Lightweight CMS (Laravel-based)

Handypro is a lightweight CMS built with a Laravel-inspired structure. The application provides a ready-to-use admin panel and front-end for managing newss, projects, services, galleries, packages, pricing, FAQs, subscribers and more.

> Note: The application code lives in the `Handypro/` folder of this repository.

---

## 🔍 Key features

- news (newss, categories, tags, comments, replies)
- Projects and portfolio pages
- Services and features listing
- Photo & video galleries
- Packages & package features (pricing page)
- Testimonials, FAQs, team members
- Subscriber management (email verification)
- Admin panel with authentication and profile
- Simple blade-based frontend and admin UI

---

## 🧰 Requirements

- PHP >= 8.2
- Composer
- Node.js >= 18 and npm (for Vite/build)
- MySQL / MariaDB (or use SQLite)

The project is built on **Laravel** (skeleton in `Handypro/composer.json`) and uses **Vite** for asset bundling.

---

## ⚡ Quick start

1. Clone the repository and checkout the `create` branch (contains initial import):

   git clone https://github.com/morshedularefin/Handypro_sohel.git
   cd Handypro
   git checkout create

2. Install PHP dependencies (skip if vendor is already included):

   composer install

3. Install JS dependencies and build dev assets:

   npm install
   npm run dev

4. Copy environment file and configure DB credentials:

   cp Handypro/.env.example .env
   # edit .env to set DB_CONNECTION and DB_* variables

5. Generate an application key:

   php artisan key:generate

6. Database setup (choose one):

   - Run migrations & seeders (recommended):

     php artisan migrate --graceful
     php artisan db:seed --class=AdminSeeder

   - Or import the SQL dump directly:

     mysql -u <user> -p <database> < database/Handypro.sql

   Admin seeder creates a default admin user:
   - Email: `admin@gmail.com`
   - Password: `password` (please change immediately)

7. Serve the application:

   php artisan serve
   # or use the built-in server from project root:
   php -S localhost:8000 -t Handypro/public

8. Run tests:

   ./vendor/bin/phpunit

---

## 📁 Project structure (high-level)

- `Handypro/app/` - application code (models, controllers)
- `Handypro/config/` - configuration files
- `Handypro/database/` - migrations & seeders
- `Handypro/public/` - web root
- `Handypro/resources/` - views & assets
- `Handypro/vendor/` - third-party dependencies (may be present in repo)
- `database/Handypro.sql` - SQL dump of the project database

---

## 🛡️ Security & notes

- Default admin credentials must be changed after first login.
- If `vendor/` is present in the repository, you may remove it and add `vendor/` to `.gitignore`, then run `composer install` on the server.

---

## 🤝 Contributing

- Open issues and PRs against the `master` branch. The `create` branch contains the initial imported code.

---

## 📝 License

Specify the license (e.g., MIT) in a `LICENSE` file.
