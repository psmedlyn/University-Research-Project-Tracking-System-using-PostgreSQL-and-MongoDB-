// Drop
db.institutions.drop();
db.supervisors.drop();
db.students.drop();
db.projects.drop();
db.publications.drop();
db.funding.drop();

// Institutions
db.institutions.insertMany([
  { _id: 1, name: "Sunderland University", location: "UK", insti_email: "admin@sunderland.ac.uk" },
  { _id: 2, name: "Durham University", location: "UK", insti_email: "info@durham.ac.uk" },
  { _id: 3, name: "Newcastle University", location: "UK", insti_email: "hello@newcastle.ac.uk" },
  { _id: 4, name: "Oxford University", location: "UK", insti_email: "contact@ox.ac.uk" },
  { _id: 5, name: "Cambridge University", location: "UK", insti_email: "connect@cam.ac.uk" },
  { _id: 6, name: "Manchester University", location: "UK", insti_email: "query@manchester.ac.uk" },
  { _id: 7, name: "Leeds University", location: "UK", insti_email: "info@leeds.ac.uk" },
  { _id: 8, name: "Sheffield University", location: "UK", insti_email: "team@sheffield.ac.uk" },
  { _id: 9, name: "Birmingham University", location: "UK", insti_email: "admin@bham.ac.uk" },
  { _id: 10, name: "Liverpool University", location: "UK", insti_email: "ask@liverpool.ac.uk" }
]);

// Supervisors
db.supervisors.insertMany([
  { _id: 1, staff_id: 1001, name: "Dr. Smith", email: "smith@sunderland.ac.uk", phone: "0191-123456", department: "CS", position: "Lecturer" },
  { _id: 2, staff_id: 1002, name: "Dr. Adams", email: "adams@durham.ac.uk", phone: "0191-654321", department: "AI", position: "Senior Lecturer" },
  { _id: 3, staff_id: 1003, name: "Dr. Lee", email: "lee@newcastle.ac.uk", phone: "0191-111111", department: "Math", position: "Lecturer" },
  { _id: 4, staff_id: 1004, name: "Dr. Green", email: "green@ox.ac.uk", phone: "01865-123123", department: "Physics", position: "Reader" },
  { _id: 5, staff_id: 1005, name: "Dr. White", email: "white@cam.ac.uk", phone: "01223-456456", department: "Biology", position: "Professor" },
  { _id: 6, staff_id: 1006, name: "Dr. Black", email: "black@manchester.ac.uk", phone: "0161-222222", department: "CS", position: "Lecturer" },
  { _id: 7, staff_id: 1007, name: "Dr. Rose", email: "rose@leeds.ac.uk", phone: "0113-333333", department: "AI", position: "Lecturer" },
  { _id: 8, staff_id: 1008, name: "Dr. Brown", email: "brown@sheffield.ac.uk", phone: "0114-444444", department: "Chemistry", position: "Reader" },
  { _id: 9, staff_id: 1009, name: "Dr. Grey", email: "grey@bham.ac.uk", phone: "0121-555555", department: "Law", position: "Professor" },
  { _id: 10, staff_id: 1010, name: "Dr. Violet", email: "violet@liverpool.ac.uk", phone: "0151-666666", department: "CS", position: "Lecturer" }
]);

// Students
db.students.insertMany([
  { _id: 2001, name: "Alice", email: "alice@student.com", phone: "07001", degree_program: "MSc CS", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2002, name: "Bob", email: "bob@student.com", phone: "07002", degree_program: "MSc AI", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2003, name: "Charlie", email: "charlie@student.com", phone: "07003", degree_program: "MSc DS", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2004, name: "David", email: "david@student.com", phone: "07004", degree_program: "MSc Cyber", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2005, name: "Eva", email: "eva@student.com", phone: "07005", degree_program: "MSc Robotics", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2006, name: "Frank", email: "frank@student.com", phone: "07006", degree_program: "MSc CS", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2007, name: "Grace", email: "grace@student.com", phone: "07007", degree_program: "MSc AI", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2008, name: "Hannah", email: "hannah@student.com", phone: "07008", degree_program: "MSc DS", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2009, name: "Ian", email: "ian@student.com", phone: "07009", degree_program: "MSc Cyber", enrollment_date: ISODate("2023-09-01T00:00:00Z") },
  { _id: 2010, name: "Jack", email: "jack@student.com", phone: "07010", degree_program: "MSc Robotics", enrollment_date: ISODate("2023-09-01T00:00:00Z") }
]);

// Projects
db.projects.insertMany([
  {
    _id: 1,
    title: "AI Research",
    start_date: ISODate("2024-01-01T00:00:00Z"),
    end_date: ISODate("2024-12-31T00:00:00Z"),
    status: "Ongoing",
    supervisor_id: 1,
    institution_id: 1,
    student_ids: [2001, 2002]
  },
  {
    _id: 2,
    title: "Cybersecurity Analysis",
    start_date: ISODate("2023-05-01T00:00:00Z"),
    end_date: ISODate("2024-05-01T00:00:00Z"),
    status: "Ongoing",
    supervisor_id: 2,
    institution_id: 2,
    student_ids: [2003]
  },
  {
    _id: 3,
    title: "Quantum Computing Study",
    start_date: ISODate("2023-06-15T00:00:00Z"),
    end_date: ISODate("2024-06-14T00:00:00Z"),
    status: "Completed",
    supervisor_id: 3,
    institution_id: 3,
    student_ids: [2004]
  },
  {
    _id: 4,
    title: "Machine Learning Models",
    start_date: ISODate("2024-02-01T00:00:00Z"),
    end_date: ISODate("2025-01-31T00:00:00Z"),
    status: "Ongoing",
    supervisor_id: 4,
    institution_id: 4,
    student_ids: [2005, 2006]
  },
  {
    _id: 5,
    title: "Biotech Research",
    start_date: ISODate("2023-07-01T00:00:00Z"),
    end_date: ISODate("2024-07-01T00:00:00Z"),
    status: "On Hold",
    supervisor_id: 5,
    institution_id: 5,
    student_ids: [2007]
  },
  {
    _id: 6,
    title: "AI in Education",
    start_date: ISODate("2024-01-10T00:00:00Z"),
    end_date: ISODate("2024-11-30T00:00:00Z"),
    status: "Ongoing",
    supervisor_id: 6,
    institution_id: 6,
    student_ids: [2008]
  },
  {
    _id: 7,
    title: "Sustainable Energy",
    start_date: ISODate("2023-04-01T00:00:00Z"),
    end_date: ISODate("2024-04-01T00:00:00Z"),
    status: "Completed",
    supervisor_id: 7,
    institution_id: 7,
    student_ids: [2009, 2010]
  },
  {
    _id: 8,
    title: "Nanotech Innovation",
    start_date: ISODate("2023-08-01T00:00:00Z"),
    end_date: ISODate("2024-08-01T00:00:00Z"),
    status: "Ongoing",
    supervisor_id: 8,
    institution_id: 8,
    student_ids: [2001]
  },
  {
    _id: 9,
    title: "Legal AI Systems",
    start_date: ISODate("2023-09-01T00:00:00Z"),
    end_date: ISODate("2024-09-01T00:00:00Z"),
    status: "On Hold",
    supervisor_id: 9,
    institution_id: 9,
    student_ids: [2002, 2003]
  },
  {
    _id: 10,
    title: "Data Privacy Study",
    start_date: ISODate("2023-10-01T00:00:00Z"),
    end_date: ISODate("2024-10-01T00:00:00Z"),
    status: "Ongoing",
    supervisor_id: 10,
    institution_id: 10,
    student_ids: [2004]
  }
]);

// Publications
db.publications.insertMany([
  { title: "AI Model Accuracy", publication_date: ISODate("2024-03-15T00:00:00Z"), project_id: 1, type: "Journal" },
  { title: "Quantum Algorithms", publication_date: ISODate("2024-06-20T00:00:00Z"), project_id: 3, type: "Conference" },
  { title: "Education with AI", publication_date: ISODate("2024-05-10T00:00:00Z"), project_id: 6, type: "Journal" },
  { title: "Cyber Threat Landscape", publication_date: ISODate("2023-12-01T00:00:00Z"), project_id: 2, type: "Conference" },
  { title: "Nanotech Applications", publication_date: ISODate("2024-02-18T00:00:00Z"), project_id: 8, type: "Journal" },
  { title: "Sustainable Grids", publication_date: ISODate("2024-04-10T00:00:00Z"), project_id: 7, type: "Conference" },
  { title: "Biotech Breakthroughs", publication_date: ISODate("2023-12-25T00:00:00Z"), project_id: 5, type: "Journal" },
  { title: "Legal Frameworks for AI", publication_date: ISODate("2024-08-30T00:00:00Z"), project_id: 9, type: "Journal" },
  { title: "Machine Learning Use Cases", publication_date: ISODate("2024-09-15T00:00:00Z"), project_id: 4, type: "Conference" },
  { title: "Data Ethics Review", publication_date: ISODate("2024-11-01T00:00:00Z"), project_id: 10, type: "Conference" }
]);

// Funding
db.funding.insertMany([
  { project_id: 1, amount: 25000.00 },
  { project_id: 2, amount: 18000.50 },
  { project_id: 3, amount: 30000.00 },
  { project_id: 4, amount: 22000.00 },
  { project_id: 5, amount: 27000.00 },
  { project_id: 6, amount: 21000.00 },
  { project_id: 7, amount: 19000.00 },
  { project_id: 8, amount: 35000.00 },
  { project_id: 9, amount: 26000.00 },
  { project_id: 10, amount: 24000.00 }
]);
