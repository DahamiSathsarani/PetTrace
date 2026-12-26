# PetTrace

A web app that helps people find lost pets. Owners post details and a photo of a missing pet, and an admin approves each post before it appears.

![PHP](https://img.shields.io/badge/PHP-777BB4?style=flat-square&logo=php&logoColor=white)
![CodeIgniter](https://img.shields.io/badge/CodeIgniter-EF4223?style=flat-square&logo=codeigniter&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-323330?style=flat-square&logo=javascript&logoColor=white)

![Home page with pet categories and approved posts](docs/images/home.jpg)

## Features

- Register, sign in, and edit or delete a profile
- Post a lost pet with its name, breed, colour, date lost, description and photo
- Browse approved posts by category
- Admin dashboard to review and approve new posts
- Passwords stored as hashes

## Screenshots

The accounts and posts are sample data.

**Admin dashboard: posts waiting for approval**

![Admin dashboard with an Approve button on a post](docs/images/admin-dashboard.jpg)

**Signed-in view**

![Approved posts with the Add Poster button](docs/images/user-dashboard.jpg)

## Run it

You need PHP, MySQL and a local server such as WampServer or XAMPP.

1. Clone the repository into your web root (`www` or `htdocs`):

   ```bash
   git clone https://github.com/DahamiSathsarani/PetTrace.git
   ```

2. Import [`docs/schema.sql`](docs/schema.sql) into MySQL. It creates the `pettrace` database, its tables and four starter categories:

   ```bash
   mysql -u root < docs/schema.sql
   ```

3. Check the connection settings in `application/config/database.php`.
4. Open http://localhost/PetTrace/

Keep the folder name `PetTrace`: several pages link to `http://localhost/PetTrace/` directly.

### Tables

| Table | Columns used by the app |
|---|---|
| `users` | `user_id`, `full_name`, `email`, `mobile`, `role_id`, `img_url` |
| `user_roles_mapping` | `user_id`, `role_id`, `password` |
| `category` | Pet categories, linked by `category_id` |
| `poster` | `poster_id`, `user_id`, `pet_name`, `category_id`, `breed`, `color`, `lost_date`, `description`, `img_url`, `status`, `timestamp` |

New accounts get role `2` (user). To make an admin, set `role_id` to `1` for that user in both `users` and `user_roles_mapping`.

## Known limitations

- This is a learning project for local use. Admin pages and actions are not protected on the server, so don't put it online as it is.
- The site address is written into several pages, so another host or folder name needs changes there.

## Built with

CodeIgniter 3.1.13. Its original notes are in [`readme.rst`](readme.rst), and its licence is in [`license.txt`](license.txt).

## Contributors

- **[Dahami Sathsarani](https://github.com/DahamiSathsarani)**
- [KChathuranga](https://github.com/KChathuranga)
