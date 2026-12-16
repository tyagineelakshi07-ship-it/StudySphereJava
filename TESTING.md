# StudySphere Testing

## 1. Automated database checks

The project includes a small Java test runner at `Testing/DatabaseTest.java`.
It checks whether the application can connect to MySQL and whether the
database contains the tables used by the main modules.

Run it from the `javaproject` folder:

```bash
javac -cp "lib/*" -d out Database/DBConnection.java Testing/DatabaseTest.java
java -cp "out;lib/*" Testing.DatabaseTest
```

On macOS/Linux, use `out:lib/*` instead of `out;lib/*` in the `java` command.

A passing run should show `[PASS]` for the database connection and each
required table. This test checks database availability and table presence;
it does not claim that every CRUD screen has been tested automatically.

## 2. Manual functional test cases

Run the application and test the following cases. Record the actual result
and mark Pass/Fail after testing on your own MySQL database.

| Module | Test | Expected result |
|---|---|---|
| Main menu | Enter an available menu number | The selected module opens |
| Main menu | Enter letters instead of a number | An error message appears; application continues |
| To-Do List | Add a task with valid title, date and priority | Task is saved and appears in View Tasks |
| To-Do List | Submit an empty title | Task is not saved; validation message appears |
| To-Do List | Enter an invalid date | Date error appears; application continues |
| To-Do List | Update an existing task | Updated details appear in the task list |
| To-Do List | Delete an existing task | Task no longer appears in the list |
| Notes | Add a note with title and content | Note is saved and visible in View Notes |
| Notes | Leave title or content empty | Note is not saved |
| Notes | Search for an existing note | Matching note is displayed |
| Performance | Enter score within maximum marks | Performance record is saved |
| Performance | Enter negative score or score above maximum | Validation message appears; record is not saved |
| Pomodoro | Start and finish a session | Session is recorded in session history |
| Quiz | Start a quiz and answer using A/B/C/D | Score/result is displayed and attempt is saved |
| Quiz | Enter an answer other than A/B/C/D | Application asks for a valid option |
| YouTube Manager | Add a valid YouTube URL | Video is saved and appears in saved videos |
| YouTube Manager | Enter an invalid URL | Validation message appears; video is not saved |
| Settings | Open settings and view saved details | Current user settings are displayed |
| Database | Stop MySQL and start the application | Clear connection failure is shown; application does not proceed |

## 3. Test evidence to capture

Before submission, run the tests and add genuine screenshots of:
- Successful database test output.
- Adding and viewing a task.
- Adding and viewing a note.
- Invalid input being rejected.
- Quiz result/history.
- One additional module that you personally demonstrate.

Do not mark a test as passed until you have run it and observed the result.


## File handling and concurrency checks

| Test | Steps | Expected result |
|---|---|---|
| Export tasks to file | Main menu → 10 → 1 | `reports` folder and `tasks_user_1.txt` are created; task details are written. |
| Read task report | Main menu → 10 → 2 after exporting | Saved report content is displayed. If no report exists, a clear message is shown. |
| Concurrent summary | Main menu → 10 → 3 | Two background jobs count Tasks and Notes; both results are displayed. |
| Invalid Study Tools choice | Enter a non-number or a number outside 0–3 | Program shows a validation message and returns to the menu. |

For viva evidence, capture the generated report file and the console output showing
the two concurrent job results. These features require the `Tasks` and `Notes`
tables to exist and include a `user_id` column.


CE-4 IMPLEMENTATION NOTES
- File handling is part of the existing To-Do List menu (options 6 and 7). It exports and reads the user task report in the reports folder.
- Multithreading is part of Home > Study Summary. Two simple Java threads load completed task and Pomodoro counts concurrently.
- No separate File Handling & Concurrency menu is used.
- Uses basic Thread, Runnable, FileWriter and FileReader; no lambda expressions or Stream API.
