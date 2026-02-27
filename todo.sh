#! /bin/bash

TODO_FILE="task.txt"

show_help() {
    echo "Simple Bash To-Do List"
    echo ""
    echo "Usage:"
    echo "  $0 add \"task description\"   Add a new task"
    echo "  $0 list                      Show all tasks"
    echo "  $0 done <task_number>        Mark task as done"
    echo "  $0 delete <task_number>      Delete a task"
    echo "  $0 clear                     Remove all tasks"
    echo ""
}

add_task() {
    if [ -z "$1" ]; then
        echo "Error: Task description required."
        exit 1
    fi
    echo "[ ] $1" >> "$TODO_FILE"
    echo "Task added."
}

list_tasks() {
    if [ ! -s "$TODO_FILE" ]; then
        echo "No tasks found."
        exit 0
    fi

    nl -w2 -s'. ' "$TODO_FILE"
}

mark_done() {
    if ! [[ "$1" =~ ^[0-9]+$ ]]; then
        echo "Error: Provide a valid task number."
        exit 1
    fi

    sed -i "${1}s/^\[ \]/[x]/" "$TODO_FILE"
    echo "Task $1 marked as done."
}

delete_task() {
    if ! [[ "$1" =~ ^[0-9]+$ ]]; then
        echo "Error: Provide a valid task number."
        exit 1
    fi

    sed -i "${1}d" "$TODO_FILE"
    echo "Task $1 deleted."
}

clear_tasks() {
    > "$TODO_FILE"
    echo "All tasks cleared."
}

case "$1" in
    add)
        shift
        add_task "$*"
        ;;
    list)
        list_tasks
        ;;
    done)
        mark_done "$2"
        ;;
    delete)
        delete_task "$2"
        ;;
    clear)
        clear_tasks
        ;;
    *)
        show_help
        ;;
esac