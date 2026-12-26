# PetTrace

A web app that helps people find lost pets. Owners post details and a photo of a missing pet, and an admin approves each post before it appears.

![PHP](https://img.shields.io/badge/PHP-777BB4?style=flat-square&logo=php&logoColor=white)
![CodeIgniter](https://img.shields.io/badge/CodeIgniter-EF4223?style=flat-square&logo=codeigniter&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-323330?style=flat-square&logo=javascript&logoColor=white)

## Features

- Register, sign in, and edit or delete a profile
- Post a lost pet with its name, breed, colour, date lost, description and photo
- Browse approved posts by category
- Admin dashboard to review and approve new posts
- Passwords stored as hashes

## Run it

You need PHP, MySQL and a local server such as WampServer or XAMPP.

1. Clone the repository into your web root (`www` or `htdocs`):

   ```bash
   git clone https://github.com/DahamiSathsarani/PetTrace.git
   ```

2. Create a MySQL database called `pettrace` with the tables below. The repository doesn't include a database script.
3. Check the connection settings in `application/config/database.php`.
4. Open http://localhost/PetTrace/

If you use a different folder name, change `base_url` in `application/config/config.php`.

### Tables

| Table | Columns used by the app |
|---|---|
| `users` | `user_id`, `full_name`, `email`, `mobile`, `role_id`, `img_url` |
| `user_roles_mapping` | `user_id`, `role_id`, `password` |
| `category` | Pet categories, linked by `category_id` |
| `poster` | `poster_id`, `user_id`, `pet_name`, `category_id`, `breed`, `color`, `lost_date`, `description`, `img_url`, `status`, `timestamp` |

New accounts get role `2` (user). To make an admin, set `role_id` to `1` for that user in both `users` and `user_roles_mapping`.

## Built with

CodeIgniter 3.1.13. Its original notes are in [`readme.rst`](readme.rst), and its licence is in [`license.txt`](license.txt).

## Contributors

- **[Dahami Sathsarani](https://github.com/DahamiSathsarani)**
- [KChathuranga](https://github.com/KChathuranga)
