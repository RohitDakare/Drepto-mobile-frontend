# API Endpoints Documentation

Here is a summary of all the API endpoints, their request bodies, and authentication requirements for the `drepto-mobileApp-backend` project.

Endpoints are grouped by controller. Endpoints that require a bearer token are marked with **(Bearer Token Required)**.

---

### App Controller (`/`)

*   `GET /mongo-test`: Test MongoDB connection.
*   `GET /Allnurse-mongo`: Get all nurses.
*   `GET /Allusers`: Get all users. **(Bearer Token Required)**
*   `POST /appointments`: Book an appointment. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "userId": "string",
          "patientName": "string",
          "address": "string",
          "mobileNumber": "string",
          "symptoms": "string",
          "date": "string",
          "time": "string",
          "nurseId": "string",
          "nurseName": "string",
          "nurseSpecialization": "string",
          "paymentMethod": "string",
          "transactionId": "string",
          "amount": "number",
          "appointmentId": "string",
          "status": "string"
        }
        ```
*   `GET /appointments/:userId`: Get user's appointments. **(Bearer Token Required)**
*   `GET /metrics`: Get application metrics.

---

### Product Controller (`/products`)

*   `POST /products`: Create a new product.
    *   **Body**:
        ```json
        {
          "name": "string",
          "description": "string",
          "detailedDescription": "string" (optional),
          "price": "number",
          "mrp": "number",
          "images": ["string"],
          "category": "string",
          "ingredients": ["string"] (optional),
          "benefits": ["string"] (optional),
          "sideEffects": ["string"] (optional),
          "developmentStory": "string" (optional)
        }
        ```
*   `GET /products`: Get all products.
*   `GET /products/:id`: Get a product by ID.
*   `PATCH /products/:id`: Update a product by ID.
    *   **Body** (all fields optional):
        ```json
        {
          "name": "string",
          "description": "string",
          "detailedDescription": "string",
          "price": "number",
          "mrp": "number",
          "images": ["string"],
          "category": "string",
          "ingredients": ["string"],
          "benefits": ["string"],
          "sideEffects": ["string"],
          "developmentStory": "string"
        }
        ```
*   `DELETE /products/:id`: Delete a product by ID.

---

### Nurse Controller (`/nurse`)

*   `POST /nurse/register`: Register a new nurse.
    *   **Body**:
        ```json
        {
          "firstName": "string",
          "lastName": "string",
          "mobileNumber": "number",
          "gender": "string",
          "licenseNumber": "string",
          "role": "string",
          "specification": "string",
          "availiability": "string",
          "isAvailable": "boolean",
          "experienceYears": "number",
          "password": "string",
          "serviceTypes": ["general", "icu", "surgical"]
        }
        ```
*   `POST /nurse/login`: Login as a nurse.
    *   **Body**:
        ```json
        {
          "mobileNumber": "number",
          "password": "string"
        }
        ```
*   `GET /nurse`: Get all nurses. **(Bearer Token Required)**
*   `GET /nurse/:id`: Get a nurse by ID. **(Bearer Token Required)**
*   `PATCH /nurse/:id`: Update a nurse by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "firstName": "string",
          "lastName": "string",
          "mobileNumber": "number",
          "gender": "string",
          "licenseNumber": "string",
          "role": "string",
          "specification": "string",
          "availiability": "string",
          "isAvailable": "boolean",
          "experienceYears": "number",
          "serviceTypes": ["general", "icu", "surgical"]
        }
        ```
*   `DELETE /nurse/:id`: Delete a nurse by ID. **(Bearer Token Required)**

---

### Authorized Controller (`/authorized`)

*   `POST /authorized/register`: Register a new authorized user.
    *   **Body**:
        ```json
        {
          "firstName": "string",
          "lastName": "string",
          "gender": "string",
          "role": "string",
          "mobileNumber": "number",
          "roleTitle": "string",
          "password": "string"
        }
        ```
*   `POST /authorized/login`: Login as an authorized user.
    *   **Body**:
        ```json
        {
          "mobileNumber": "number",
          "password": "string"
        }
        ```
*   `GET /authorized`: Get all authorized users. **(Bearer Token Required)**
*   `GET /authorized/:id`: Get an authorized user by ID. **(Bearer Token Required)**
*   `PATCH /authorized/:id`: Update an authorized user by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "firstName": "string",
          "lastName": "string",
          "gender": "string",
          "role": "string",
          "mobileNumber": "number",
          "roleTitle": "string"
        }
        ```
*   `DELETE /authorized/:id`: Delete an authorized user by ID. **(Bearer Token Required)**

---

### Doctor Appointment Controller (`/doctor-appointment`)

*   `POST /doctor-appointment`: Create a new doctor appointment. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "id": "string",
          "doctorId": "string",
          "doctorName": "string",
          "specialization": "string",
          "date": "string",
          "time": "string",
          "status": "upcoming" | "past",
          "reminderText": "string"
        }
        ```
*   `GET /doctor-appointment`: Get all doctor appointments. **(Bearer Token Required)**
*   `GET /doctor-appointment/:id`: Get a doctor appointment by ID. **(Bearer Token Required)**
*   `PATCH /doctor-appointment/:id`: Update a doctor appointment by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "doctorId": "string",
          "doctorName": "string",
          "specialization": "string",
          "date": "string",
          "time": "string",
          "status": "upcoming" | "past",
          "reminderText": "string"
        }
        ```
*   `DELETE /doctor-appointment/:id`: Delete a doctor appointment by ID. **(Bearer Token Required)**

---

### Doctor Time Slot Controller (`/doctor-timeslot`)

*   `POST /doctor-timeslot`: Create a new doctor time slot. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "id": "string",
          "doctorId": "string",
          "time": "string",
          "date": "string",
          "isAvailable": "boolean"
        }
        ```
*   `GET /doctor-timeslot`: Get all doctor time slots. **(Bearer Token Required)**
*   `GET /doctor-timeslot/:id`: Get a doctor time slot by ID. **(Bearer Token Required)**
*   `PATCH /doctor-timeslot/:id`: Update a doctor time slot by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "doctorId": "string",
          "time": "string",
          "date": "string",
          "isAvailable": "boolean"
        }
        ```
*   `DELETE /doctor-timeslot/:id`: Delete a doctor time slot by ID. **(Bearer Token Required)**

---

### Doctor Controller (`/doctor`)

*   `POST /doctor`: Create a new doctor.
    *   **Body**:
        ```json
        {
          "id": "string",
          "name": "string",
          "specialization": "string",
          "experienceYears": "number",
          "rating": "number",
          "nextAvailable": "string"
        }
        ```
*   `GET /doctor`: Get all doctors. **(Bearer Token Required)**
*   `GET /doctor/:id`: Get a doctor by ID. **(Bearer Token Required)**
*   `PATCH /doctor/:id`: Update a doctor by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "name": "string",
          "specialization": "string",
          "experienceYears": "number",
          "rating": "number",
          "nextAvailable": "string"
        }
        ```
*   `DELETE /doctor/:id`: Delete a doctor by ID. **(Bearer Token Required)**

---

### Lab Center Controller (`/lab-center`)

*   `POST /lab-center`: Create a new lab center. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "id": "string",
          "name": "string",
          "location": "string",
          "rating": "number",
          "categories": ["blood" | "imaging" | "cardio" | "other"],
          "nextAvailable": "string"
        }
        ```
*   `GET /lab-center`: Get all lab centers. **(Bearer Token Required)**
*   `GET /lab-center/:id`: Get a lab center by ID. **(Bearer Token Required)**
*   `PATCH /lab-center/:id`: Update a lab center by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "name": "string",
          "location": "string",
          "rating": "number",
          "categories": ["blood" | "imaging" | "cardio" | "other"],
          "nextAvailable": "string"
        }
        ```
*   `DELETE /lab-center/:id`: Delete a lab center by ID. **(Bearer Token Required)**

---

### Lab Slot Controller (`/lab-slot`)

*   `POST /lab-slot`: Create a new lab slot. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "id": "string",
          "labId": "string",
          "time": "string",
          "date": "string",
          "isAvailable": "boolean"
        }
        ```
*   `GET /lab-slot`: Get all lab slots. **(Bearer Token Required)**
*   `GET /lab-slot/:id`: Get a lab slot by ID. **(Bearer Token Required)**
*   `PATCH /lab-slot/:id`: Update a lab slot by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "labId": "string",
          "time": "string",
          "date": "string",
          "isAvailable": "boolean"
        }
        ```
*   `DELETE /lab-slot/:id`: Delete a lab slot by ID. **(Bearer Token Required)**

---

### Lab Test Booking Controller (`/lab-test-booking`)

*   `POST /lab-test-booking`: Create a new lab test booking. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "id": "string",
          "labId": "string",
          "labName": "string",
          "testName": "string",
          "category": "blood" | "imaging" | "cardio" | "other",
          "date": "string",
          "time": "string",
          "status": "scheduled" | "inProgress" | "completed" | "cancelled",
          "statusLabel": "string",
          "hasResult": "boolean",
          "requestAttached": "boolean"
        }
        ```
*   `GET /lab-test-booking`: Get all lab test bookings. **(Bearer Token Required)**
*   `GET /lab-test-booking/:id`: Get a lab test booking by ID. **(Bearer Token Required)**
*   `PATCH /lab-test-booking/:id`: Update a lab test booking by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "labId": "string",
          "labName": "string",
          "testName": "string",
          "category": "blood" | "imaging" | "cardio" | "other",
          "date": "string",
          "time": "string",
          "status": "scheduled" | "inProgress" | "completed" | "cancelled",
          "statusLabel": "string",
          "hasResult": "boolean",
          "requestAttached": "boolean"
        }
        ```
*   `DELETE /lab-test-booking/:id`: Delete a lab test booking by ID. **(Bearer Token Required)**

---

### Nurse Appointment Controller (`/nurse-appointment`)

*   `POST /nurse-appointment`: Create a new nurse appointment. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "nurseId": "string",
          "nurseName": "string",
          "serviceType": "homeCare" | "followUp" | "specialty",
          "date": "string",
          "time": "string",
          "status": "scheduled" | "inProgress" | "completed" | "cancelled",
          "statusLabel": "string"
        }
        ```
*   `GET /nurse-appointment`: Get all nurse appointments. **(Bearer Token Required)**
*   `GET /nurse-appointment/:id`: Get a nurse appointment by ID. **(Bearer Token Required)**
*   `PATCH /nurse-appointment/:id`: Update a nurse appointment by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "nurseId": "string",
          "nurseName": "string",
          "serviceType": "homeCare" | "followUp" | "specialty",
          "date": "string",
          "time": "string",
          "status": "scheduled" | "inProgress" | "completed" | "cancelled",
          "statusLabel": "string"
        }
        ```
*   `DELETE /nurse-appointment/:id`: Delete a nurse appointment by ID. **(Bearer Token Required)**

---

### Nurse Time Slot Controller (`/nurse-timeslot`)

*   `POST /nurse-timeslot`: Create a new nurse time slot. **(Bearer Token Required)**
    *   **Body**:
        ```json
        {
          "nurseId": "string",
          "serviceType": "homeCare" | "followUp" | "specialty",
          "time": "string",
          "date": "string",
          "isAvailable": "boolean"
        }
        ```
*   `GET /nurse-timeslot`: Get all nurse time slots. **(Bearer Token Required)**
*   `GET /nurse-timeslot/:id`: Get a nurse time slot by ID. **(Bearer Token Required)**
*   `PATCH /nurse-timeslot/:id`: Update a nurse time slot by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "nurseId": "string",
          "serviceType": "homeCare" | "followUp" | "specialty",
          "time": "string",
          "date": "string",
          "isAvailable": "boolean"
        }
        ```
*   `DELETE /nurse-timeslot/:id`: Delete a nurse time slot by ID. **(Bearer Token Required)**

---

### User Controller (`/user`)

*   `POST /user/register`: Register a new user.
    *   **Body**:
        ```json
        {
          "firstName": "string",
          "lastName": "string",
          "email": "string",
          "age": "number",
          "mobileNumber": "number",
          "gender": "string",
          "role": "string",
          "password": "string"
        }
        ```
*   `POST /user/login`: Login as a user.
    *   **Body**:
        ```json
        {
          "mobileNumber": "number" (optional),
          "email": "string" (optional),
          "password": "string"
        }
        ```
*   `GET /user`: Get all users. **(Bearer Token Required)**
*   `GET /user/:id`: Get a user by ID. **(Bearer Token Required)**
*   `PATCH /user/:id`: Update a user by ID. **(Bearer Token Required)**
    *   **Body** (all fields optional):
        ```json
        {
          "firstName": "string",
          "lastName": "string",
          "mobileNumber": "number",
          "email": "string",
          "age": "number",
          "gender": "string",
          "role": "string"
        }
        ```
*   `DELETE /user/:id`: Delete a user by ID. **(Bearer Token Required)**