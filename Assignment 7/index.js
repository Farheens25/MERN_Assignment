const mysql = require("mysql2/promise");
const dotenv = require("dotenv");
dotenv.config();

const db = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASSWORD,
  port: process.env.DB_PORT || 3306,
  database: process.env.DB_APPDB,
  connectionLimit: 10,
  waitForConnections: true,
  dateStrings:true
});


//--Users--
async function getAllUsers() {
  try {
    const [rows] = await db.execute("Select * from users");
    return rows;
  } catch (err) {
    console.log("error", err);
  }
}

async function getUserById(user_id) {
  try {
    const sql = "Select * from users where user_id=?";
    const [rows] = await db.execute(sql, [user_id]);
    return rows[0] || null;
  } catch (err) {
    console.log("error", err);
  }
}

async function getUserByEmail(email) {
  try {
    const sql = "Select * from users where email=?";
    const [rows] = await db.execute(sql, [email]);
    return rows[0] || null;
  } catch (err) {
    console.log("error", err);
  }
}

async function createUser(
  name,
  email,
  password,
  phone,
  designation,
  role,
  status,
) {
  try {
    const sql =
      "INSERT INTO users (name, email, password, phone, designation, role,status) VALUES (?, ?, ?, ?, ?,?, ?)";
    const [result] = await db.execute(sql, [
      name,
      email,
      password,
      phone,
      designation,
      role,
      status,
    ]);
    return result;
  } catch (err) {
    console.log("error", err);
  }
}

async function updateUser(userId, name, phone, designation) {
  try {
    const sql = "update users set name=?,phone=?,designation=? where user_id=?";
    const [result] = await db.execute(sql, [name, phone, designation, userId]);
    return result.affectedRows;
  } catch (err) {
    console.log("error", err);
  }
}
async function updateUserStatus(userId, status) {
  try {
    const sql = "update users set status=? where user_id=?";
    const [result] = await db.execute(sql, [status, userId]);
    return result.affectedRows;
  } catch (err) {
    console.log("error", err);
  }
}
async function deleteUser(userId){
  try{
  const sql="delete from users where user_id=?";
  const [result]=await db.execute(sql,[userId])
    return result.affectedRows;
  }
  catch(err){
    console.log("error",err);
  }
}

//--Courses Management

async function  getAllCourses(){
  try{
   
    const[rows]=await db.execute ("Select * from Courses");
    if (rows.length>0)
      return rows;
    else
      console.log("No course found");
  }
  catch(err){
    console.log("Error",err);
  }
}

async function getCourseById(courseId){
  try{
    const sql="Select * from courses where course_id=?";
    const[rows]=await db.execute(sql,[courseId]);
    return rows[0]|| null;

  }catch(err){
    console.log("error",err)
  }
}

async function createCourse(courseName, description, startDate,endDate, totalPlannedHours){
  try{
  const sql="Insert into courses(course_name, description, start_date,end_date, total_planned_hours) values (?,?,?,?,?)";
  const [result]=await db.execute(sql,[courseName, description, startDate,endDate, totalPlannedHours])
  return result.affectedRows;
  }
  catch(err){
    console.log("Error",err);
  }
}

async function updateCourse(courseId, courseName, description,startDate, endDate, totalPlannedHours){
  try{
    const sql="update courses set course_name=?, description=?,start_date=?, end_date=?, total_planned_hours=? where course_Id=? ";
    const [result]=await db.execute(sql,[ courseName, description,startDate, endDate, totalPlannedHours,courseId]) ;
    return result.affectedRows;
  
  }
  catch(err){
    console.log("error",err);
  }
}

async function updateCourseStatus(courseId, status) {
  try {
    const sql = "update courses set status=? where course_id=?";
    const [result] = await db.execute(sql, [status, courseId]);
    return result.affectedRows;
  } catch (err) {
    console.log("error", err);
  }
}

async function deleteCourse(courseId){
  try{
  const sql="delete from courses where course_id=?";
  const [result]=await db.execute(sql,[courseId])
    return result.affectedRows;
  }
  catch(err){
    console.log("error",err);
  }
}

async function getCourseByStatus(status) {
  try {
    const sql = "Select * from courses where status=?";
    const [rows] = await db.execute(sql, [status]);
    return rows[0] || null;
  } catch (err) {
    console.log("error", err);
  }
}

//---Modules Management---

async function getAllModules(){
  try{
   
    const[rows]=await db.execute ("Select * from modules");
    if (rows.length>0)
      return rows;
    else
      console.log("No module found");
  }
  catch(err){
    console.log("Error",err);
  }
}

async function getModuleById(moduleId){
  try{
    const sql="Select * from modules where module_id=?";
    const[rows]=await db.execute(sql,[moduleId]);
    return rows[0]|| null;

  }catch(err){
    console.log("error",err)
  }
}


async function getModuleByCourse(courseId){
  try{
    const sql="Select * from modules where course_id=?";
    const[rows]=await db.execute(sql,[courseId]);
    return rows || null;

  }catch(err){
    console.log("error",err)
  }
}

async function createModule(courseId, moduleName,description, plannedHours){
  try{
  const sql="Insert into modules(course_id,module_name, description,planned_hours) values (?,?,?,?)";
  const [result]=await db.execute(sql,[courseId, moduleName,description, plannedHours])
  return result.affectedRows;
  }
  catch(err){
    console.log("Error",err);
  }
}
async function updateModule(moduleId, moduleName,description, plannedHours){
  try{
    const sql="update modules set module_name=?, description=?,planned_hours=? where module_Id=? ";
    const [result]=await db.execute(sql,[ moduleName,description, plannedHours,moduleId]) ;
    return result.affectedRows;
  
  }
  catch(err){
    console.log("error",err);
  }
}

async function updateModuleStatus(moduleId, status) {
  try {
    const sql = "update modules set status=? where module_id=?";
    const [result] = await db.execute(sql, [status, moduleId]);
    return result.affectedRows;
  } catch (err) {
    console.log("error", err);
  }
}

async function deleteModule(moduleId){
  try{
  const sql="delete from modules where module_id=?";
  const [result]=await db.execute(sql,[moduleId])
    return result.affectedRows;
  }
  catch(err){
    console.log("error",err);
  }
}







async function main() {
  try {
    const users = await getAllUsers();
    console.log(users);
    const user_id=await getUserById(1);
    console.log(user_id)
    const email = await getUserByEmail("sneha@gmail.com");
    console.log(email);
    const insertUsers=await createUser("Ram Patil","ram@gmail.com","ram123",9876543218,'Python Developer','STAFF','Active');
    console.log(insertUsers);
    const updateUsers=await updateUser(11,"Ram Patil",9876543218,'Java Developer');
    console.log(updateUsers);
    const updateStatusUser = await updateUserStatus(11, "INACTIVE");
    console.log(updateStatusUser);
    const deleteUsers=await deleteUser(11);
    console.log(deleteUsers);
    // -------------------------------------------------------------------------------------------------------
    const courses=await getAllCourses();
    console.log(courses);
    const course_id=await getCourseById(1);
    console.log(course_id);
    const insertCourses=await createCourse('MERN STACK DEVELOPMENT','Web Development',"2027-01-01","2027-02-01","100","INACTIVE");
    console.log(insertCourses);
    const updateCourses=await updateCourse(7,"mern stack development","development using mern technologies","2027-01-01","2027-02-01",120,"INACTIVE");
    console.log(updateCourses);
     const updateStatusCourse = await updateCourseStatus(7, "INACTIVE");
     console.log(updateStatusCourse);
    const deleteCourses=await deleteCourse(7);
     console.log(deleteCourses);
    const status = await getCourseByStatus("ACTIVE");
     console.log(status);
    // //----------------------------------------------------
    const modules=await getAllModules();
    console.log(modules);
     const module_id=await getModuleById(10);
     console.log(module_id);
     const modules_course_id=await getModuleByCourse(15);
     console.log(modules_course_id);
    const insertModules=await createModule(6,'NLP',"language processing","20");
    console.log(insertModules);
   const updateModules=await updateModule(11,"natural language processing","languages","40");
     console.log(updateModules);
   const updateStatusModules = await updateModuleStatus(11, "COMPLETED");
    console.log(updateStatusModules);
    const deleteModules=await deleteModule(11);
     console.log(deleteModules);
  } catch (err) {
    console.log("error", err);
  } finally {
    await db.end();
  }
}
main();
