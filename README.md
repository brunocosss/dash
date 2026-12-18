# Dash

**A lightweight terminal utility made in Bash**

Dash is a command-line tool that allows you to write notes, tasks and set timers fully on the terminal. It is created to be usable as fast as possible so that you don't lose any time.

## Preview

![Help command preview](./resources/preview1.png)
![Note list preview](./resources/preview2.png)
![Task list preview](./resources/preview3.png)

## Requirements
- Linux
- Bash 4.0+
- Git
- FFmpeg

## Installation
Clone the repository
```sh
git clone https://github.com/brunocosss/dash
```
Go to the project directory
```sh
cd dash
```
Run the install script, use the --user flag if you want the script to be installed only for your user and not system-wide.
```sh
./install.sh [--user]
```

## Usage
### Tasks
```text
dash task list, list, -l                                    List all the tasks you have to do.
dash task add, add, -a [-p high | med | low] "task"         Add a new task and assign a priority
dash task done, done, -d <number(s)>                        Mark one or more tasks as completed and remove them from the list
dash task clear                                             Delete all tasks
dash task edit <number> "text"                              Edit the text of a task
dash task history (clear)                                   Show (clear) the archive of tasks already completed
```
### Notes
```text
dash note new "Title"                                       Create a new note and open the text editor on it
dash note quick, quick "text"                               Create a quick short note without opening the text editor
dash note list (quick)                                      Show a table with the title of all the notes you have, or the content of all the quick notes
dash note view <number|name>                                Display the content of a note in the terminal
dash note edit <number|name>                                Open a note in the text editor
dash note search <keyword>                                  Search inside every note printing the title and the line where the keyword is said
dash note rm (quick) <number|name>                          Remove a (quick) note
```
### Timer
```text
dash timer [minutes]                                        Start a timer.
dash timer pomodoro                                         Start a pomodoro timer. 25 minutes, 5 minutes break and a 20 minutes break after four intervals
```
