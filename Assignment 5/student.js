const students = [
  {
    id: 1,
    name: "Rahul Patil",
    email: "rahul@gmail.com",
    course: "MERN Stack",
    marks: 85,
    city: "Pune",
    isActive: true,
  },
  {
    id: 2,
    name: "Priya Sharma",
    email: "priya@gmail.com",
    course: "Java",
    marks: 92,
    city: "Mumbai",
    isActive: true,
  },
  {
    id: 3,
    name: "Amit Deshmukh",
    email: "amit@gmail.com",
    course: "Python",
    marks: 68,
    city: "Pune",
    isActive: false,
  },
  {
    id: 4,
    name: "Sneha Joshi",
    email: "sneha@gmail.com",
    course: "MERN Stack",
    marks: 75,
    city: "Nashik",
    isActive: true,
  },
  {
    id: 5,
    name: "Rohan Shinde",
    email: "rohan@gmail.com",
    course: "Java",
    marks: 55,
    city: "Mumbai",
    isActive: true,
  },
  {
    id: 6,
    name: "Neha Pawar",
    email: "neha@gmail.com",
    course: "Python",
    marks: 88,
    city: "Pune",
    isActive: true,
  },
];

//1. Display all student records.
console.log("All Students");
console.log(students);

//2. Display only the name, email and course of each student using the map() method.
console.log("name,email,course");
const studentDetails = students.map((student) => {
  return {
    name: student.name,
    email: student.email,
    course: student.course,
  };
});
console.log(studentDetails);

//3.Display all students enrolled in the MERN Stack course using the filter() method.
console.log("Students Enrolled in MERN Stack");
const mernstudents = students.filter((s) => s.course === "MERN Stack");
console.log(mernstudents);

//4. Display all students who have scored more than 75 marks using the filter() method.
console.log("Students who scored more than 75 marks");
const score = students.filter((s) => s.marks > 75);
console.log(score);

//5. Find the student whose ID is 3 using the find() method.
console.log("Student with id 3");
const id = students.find((s) => s.id === 3);
console.log(id);

//6.Sort students by their marks in descending order using the sort() method.
console.log("marks in descending order");
const marks = students.toSorted((a, b) => b.marks - a.marks);
console.log(marks);

//7. Display the names of all students in uppercase using the map() method.
console.log("Names of students in uppercase");
const uppercase = students.map((s) => s.name.toUpperCase());
console.log(uppercase);
