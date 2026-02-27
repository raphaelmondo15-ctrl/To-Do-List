# Simple Bash To-Do List

A lightweight command-line To-Do List application written in Bash.
Manage your daily tasks directly from the terminal — no external dependencies required.

## Features

Add new tasks
List all tasks with numbering
Mark tasks as done
Delete specific tasks
Clear all tasks
Stores tasks in a simple text file (task.txt)

### Project Structure

To-Do-List
├── todo.sh
└── task.txt

#### Make the Script Executable

chmod +x todo.sh

##### Run the script

./todo.sh

###### Usage

./todo.sh add "Buy groceries"
./todo.sh list
./todo.sh done 1
./todo.sh delete 2
./todo.sh clear