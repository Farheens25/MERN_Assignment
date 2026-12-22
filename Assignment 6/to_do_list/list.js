
let taskInput = document.getElementById("taskinput");
let addTask = document.getElementById("addTask");
let taskList = document.getElementById("taskList");

let totalTasks = document.getElementById("totalTasks");
let completedTasks = document.getElementById("completedTasks");

// Add Task Function
function addNewTask() {

    let taskValue = taskInput.value.trim();

    // Prevent empty tasks
    if (taskValue === "") {
        alert("Please enter a task!");
        return;
    }

    // Create list item
    let li = document.createElement("li");

    // Create left section
    let taskLeft = document.createElement("div");
    taskLeft.className = "task-left";

    // Create checkbox
    let checkbox = document.createElement("input");
    checkbox.type = "checkbox";

    // Create task text
    let span = document.createElement("span");
    span.innerText = taskValue;

    // Mark task as completed
    checkbox.addEventListener("change", function () {

        span.classList.toggle("completed-text");

        li.classList.toggle("done");

        updateCount();
    });

    // Create delete button
    let deleteBtn = document.createElement("button");
    deleteBtn.innerText = "🗑";
    deleteBtn.className = "delete-btn";

    // Delete task
    deleteBtn.addEventListener("click", function () {

        li.remove();

        updateCount();
    });

    // Append elements
    taskLeft.appendChild(checkbox);
    taskLeft.appendChild(span);

    li.appendChild(taskLeft);
    li.appendChild(deleteBtn);

    taskList.appendChild(li);

    // Clear input
    taskInput.value = "";

    updateCount();
}

// Update task counts
function updateCount() {

    let allTasks = taskList.querySelectorAll("li");

    let completed = taskList.querySelectorAll(
        "input[type='checkbox']:checked"
    );

    totalTasks.innerText = allTasks.length;

    completedTasks.innerText = completed.length;
}

// Add button event
addTask.addEventListener("click", addNewTask);

// Add task using Enter key
taskInput.addEventListener("keypress", function (event) {

    if (event.key === "Enter") {
        addNewTask();
    }

});
