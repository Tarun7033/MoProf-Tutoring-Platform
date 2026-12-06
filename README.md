
# MoProf - Private Tutoring Platform

A web-based private tutoring management system developed using **ASP.NET Web Forms, C#, and Microsoft SQL Server** as part of my BSc (Hons) Software Engineering studies at the University of Technology, Mauritius (UTM).

## Project Overview

MoProf is a web application designed to connect students with private tutors in Mauritius.

The platform provides functionality for student and tutor registration, subject searching, tutoring reservations, booking management, academic results, recommendations, and administrative operations.

The application was developed around 35 functional requirements covering student, tutor, and administrator activities.

## Main Features

### 1. Tutor Management

- Tutor registration with qualifications, skills, teaching experience, and other professional details.
- Tutor login and account authentication.
- View and update tutor profile information.
- Change account passwords.
- Create tutoring subjects with fees, timetables, availability, location, and teaching experience.
- Edit existing subject information.
- Delete subjects.
- Set account availability to Available or Unavailable.
- View student academic results uploaded to the platform.
- Accept or reject student booking requests.
- View enrolled students, including their last login information.
- Create and publish announcements for students.

### 2. Student Management

- Student registration with personal and academic information.
- Upload academic results in PDF or image format.
- Student login and account authentication.
- Browse available subjects displayed on the homepage.
- View registered tutors and their registration information.
- Search for tutors by name.
- Search for subjects by name, category, starting character, district, and other criteria.
- View tutor profiles and available tutoring subjects.
- Submit tutor recommendations, testimonials, and ratings.
- View recommendations displayed on the homepage.
- Prevent duplicate recommendations for the same tutor.
- Reserve seats for tutoring sessions.
- Track booking requests and reservation statuses.
- Receive seat confirmation emails.
- Access payment-related functionality for reserved seats.
- View announcements published by tutors.

### 3. Administrator Management

- Administrator login and dashboard.
- Add and update subject categories, grade levels, and districts.
- View and manage registered students and tutors.
- Review, approve, or reject tutor registration requests.
- Email notification functionality for tutor registration requests.
- Search for registered users.
- Freeze or unfreeze user memberships.
- Manage application records and information.
- Access data analytics and visualisation features.
- View statistics relating to students, subjects, and platform activities.

### 4. Authentication and Account Features

- Role-based login for students, tutors, and administrators.
- Session management to track authenticated users.
- Sign-out functionality.
- Password change functionality.
- Optional saving of login information using cookies.
- Input validation on registration and other forms.
- Account and membership status management.

### 5. Email and Notification Features

- SMTP email integration.
- Email functionality for booking confirmations.
- Email notifications relating to tutor registration requests.
- Communication features supporting student and tutor activities.

### 6. Database and Application Features

- Integration with Microsoft SQL Server.
- Database-driven ASP.NET Web Forms pages.
- Create, Read, Update, and Delete (CRUD) operations.
- SQL queries for retrieving and managing records.
- Relational database tables and relationships.
- Role-based navigation and application interfaces.
- Responsive interface components using Bootstrap.

## Technologies Used

| Technology | Purpose |
|------------|---------|
| C# | Server-side programming |
| ASP.NET Web Forms | Web application development |
| .NET Framework 4.8 | Application framework |
| Microsoft SQL Server | Database management |
| ADO.NET | Database connectivity |
| HTML | Web page structure |
| CSS | Styling and layout |
| JavaScript | Client-side functionality |
| Bootstrap | Responsive interface |
| SMTP | Email integration |
| Visual Studio | Development environment |
| Git & GitHub | Version control and project hosting |

## Database Design

MoProf uses Microsoft SQL Server to manage information relating to students, tutors, subjects, reservations, and administrative activities.

The database includes entities such as:

- Student
- Tutor
- Admin
- District
- Category
- Subject
- Material
- Grade
- Result
- Reservation
- Recommendation

The application uses SQL queries and relational database operations to manage data and support the different user roles.

**Note:** The original database files and private configuration details are excluded from this repository for security and privacy reasons.

## Project Structure

```text
MoProf-Tutoring-Platform/
|
|-- moproff/
|   |-- App_Start/
|   |-- Content/
|   |-- css/
|   |-- img/
|   |-- js/
|   |-- Scripts/
|   |-- Properties/
|   |-- moproff.csproj
|   |-- packages.config
|   |-- Web.config
|   |-- *.aspx
|   |-- *.aspx.cs
|   |-- *.master
|
|-- moproff.slnx
|-- .gitignore
|-- README.md
```

## How to Run the Project

### Requirements

- Visual Studio with ASP.NET development support
- .NET Framework 4.8
- Microsoft SQL Server or SQL Server LocalDB
- Required NuGet packages
- IIS Express

### Setup Instructions

1. Clone or download this repository.
2. Open `moproff.slnx` in a compatible version of Visual Studio.
3. Restore the required NuGet packages.
4. Set up a SQL Server database containing the required tables and relationships.
5. Configure `MoProfConnectionString` locally using your own database settings.
6. Build and run the application using Visual Studio and IIS Express.

**Important:** The original database and private credentials are not included. The application requires additional database configuration before all features can function.

## Learning Outcomes

Through this academic project, I gained practical experience in:

- Developing web applications using ASP.NET Web Forms and C#.
- Connecting web applications to SQL Server databases.
- Designing relational databases and writing SQL queries.
- Implementing CRUD operations.
- Building role-based functionality for different users.
- Developing registration and authentication features.
- Managing tutoring subjects and reservations.
- Working with sessions and cookies.
- Integrating email-related functionality.
- Designing user interfaces using HTML, CSS, JavaScript, and Bootstrap.
- Testing, debugging, and improving application functionality.

## Future Improvements

- Improve application security and authentication.
- Enhance mobile responsiveness and accessibility.
- Introduce automated testing.
- Prepare database setup scripts for easier installation.
- Improve analytics and reporting.
- Explore migration to a modern ASP.NET framework.
- Improve deployment and configuration management.

## Developer

**Tarun Kawal**

BSc (Hons) Software Engineering  
University of Technology, Mauritius (UTM)

GitHub: [Tarun7033](https://github.com/Tarun7033)

