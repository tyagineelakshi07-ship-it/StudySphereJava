# StudySphere

StudySphere is a Java console-based student productivity application.
It connects to a MySQL database using JDBC.

## Main features

- Home dashboard
- Pomodoro study sessions and session history
- YouTube video manager
- Notes management
- Academic performance tracking
- To-do list
- Quiz generator and quiz history
- User settings
- Project information
- Task report export and reading using Java file handling
- Concurrent task and note summaries using Java threads and ExecutorService

## Technologies used

- Java
- MySQL
- JDBC
- Java Collections (`ArrayList`)
- Multithreading and concurrency (`ExecutorService`, `Callable`, `Future`)
- File handling (`BufferedWriter`, `BufferedReader`, `Files`, `Path`)
- Exception handling
- `Scanner` for console input

The current project does not require inheritance, polymorphism, Stream API,
lambda expressions, or external testing frameworks.

## Project structure

```text
javaproject/
|-- Main.java
|-- Database/       Database connection
|-- Home/           Dashboard and summary
|-- Pomodoro/       Study timer and session records
|-- YouTubeManager/ Saved learning videos
|-- Notes/          Add, view, search, update and delete notes
|-- Performance/    Academic performance records
|-- ToDoList/       Task management
|-- QuizGenerator/  Quiz questions, attempts and results
|-- Settings/       User settings
|-- About/          Project information
|-- StudyTools/     File reports and concurrent summaries
|-- Testing/        Database test runner
|-- lib/            MySQL JDBC connector
```

## Setup and execution

1. Install Java JDK and MySQL.
2. Create the MySQL database named `StudySphereDB`.
3. Create the tables required by the application. The submitted source
   archive does not include a database schema/export, so use the schema
   created for your project.
4. Open `Database/DBConnection.java` and set the MySQL username and password
   for your local system.
5. Open a terminal in the `javaproject` folder.
6. Compile all Java source files:

   ```bash
   javac -cp "lib/*" -d out Main.java Database/*.java Home/*.java Pomodoro/*.java YouTubeManager/*.java Notes/*.java Performance/*.java ToDoList/*.java QuizGenerator/*.java Settings/*.java About/*.java Testing/*.java
   ```

7. Run the application:

   ```bash
   java -cp "out;lib/*" Main
   ```

   On macOS/Linux, replace the semicolon in the classpath with a colon:
   `java -cp "out:lib/*" Main`.

## Database configuration

The connection URL, username and password are currently stored in
`Database/DBConnection.java`. Update them to match your MySQL installation.
Do not publish real passwords in a public GitHub repository.

## Architecture and data flow

`Main.java` displays the main menu and opens the selected module. Each module
has separate classes for its menu and operations. Database-related classes
call `DBConnection.getConnection()`, use JDBC `PreparedStatement` objects
to run SQL queries, and read query results through `ResultSet`.

Typical data flow:

```text
User input
    -> Main menu
    -> Selected module
    -> Input validation
    -> JDBC PreparedStatement
    -> MySQL database
    -> Result displayed in console
```

## File handling and concurrency

Open **10. File Handling & Concurrency Tools** from the main menu.

- **Export tasks:** reads the current user's tasks from MySQL and writes a text report to `reports/tasks_user_<userId>.txt`.
- **Read report:** reads the saved text report and displays it in the console.
- **Concurrent summary:** submits task-count and note-count jobs to a two-thread `ExecutorService`. Each job obtains its own JDBC connection, and the main thread collects results with `Future.get()`.

This provides a practical demonstration of file writing/reading, background threads,
concurrent database reads, task submission, result collection, exception handling,
and executor shutdown. The `reports` folder is created automatically when exporting.

## Testing

See [TESTING.md](TESTING.md) for the database test runner, manual test cases,
and evidence checklist. Run the tests on the target MySQL setup before
claiming that they passed.

## Current limitations

- The application uses a configured user ID in `Main.java`; a complete
  login/session flow should be verified before using multiple accounts.
- The database schema is not included in this source archive.
- Database operations require the local MySQL service and correctly
  configured credentials.


CE-4 IMPLEMENTATION NOTES
- File handling is part of the existing To-Do List menu (options 6 and 7). It exports and reads the user task report in the reports folder.
- Multithreading is part of Home > Study Summary. Two simple Java threads load completed task and Pomodoro counts concurrently.
- No separate File Handling & Concurrency menu is used.
- Uses basic Thread, Runnable, FileWriter and FileReader; no lambda expressions or Stream API.
