# ProductHub - Product Management System (v2: Admin + User roles)
Servlets + JSP + JDBC (MySQL) + Bootstrap 5. Tomcat 9, JDK 8+.

## Roles
| | Admin | User |
|---|---|---|
| Login | email + password (created by you in the SQL script, never shown on the login page) | must **register**, then log in after the admin approves |
| Products | sees ALL products and who added them; add / edit / delete any | sees all products; add / edit / delete **only their own** |
| Users | approve / block / set PENDING, send a message, delete | sees their status + the admin's message on their dashboard |
| Dashboard | product stats, user stats, pending approvals, low stock | stats for their own products, account status, admin message |

New registrations start as **PENDING**. A blocked or pending user cannot log in, and a user who is blocked
while logged in is signed out on their next click.

## Setup
1. MySQL: run `sql/upgrade.sql` (keeps existing products) **or** `sql/database.sql` (fresh install).
   Change the admin email/password inside the script first.
2. Put `mysql-connector-j-8.x.jar` in `src/main/webapp/WEB-INF/lib/`.
3. Check the password in `src/main/java/com/pms/util/DBConnection.java`.
4. Eclipse: project -> Properties -> Targeted Runtimes -> Apache Tomcat v9.0. Server -> Clean, then start.
5. Open http://localhost:8080/ProductManagementSystem/

## URLs
/login  /register  /logout  /dashboard  /products  /admin/users (admin only)

## Notes
- `error.jsp` shows the technical error text. Simplify it before showing the project to the public.
- Passwords are stored as SHA-256 hashes. For a real production system use a salted hash (BCrypt / PBKDF2).
