
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Banking Application - Customer Details</title>

<style>
* {
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #eef2f7;
    margin: 0;
    padding: 30px;
}

.header {
    background: #073b75;
    color: white;
    text-align: center;
    padding: 22px;
    border-radius: 8px 8px 0 0;
}

.container {
    max-width: 850px;
    background: white;
    margin: auto;
    border-radius: 8px;
    box-shadow: 0 3px 15px #ccc;
}

.form-body {
    padding: 30px;
}

h3 {
    color: #073b75;
    border-bottom: 2px solid #ddd;
    padding-bottom: 10px;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 18px;
}

.field {
    display: flex;
    flex-direction: column;
}

label {
    font-weight: bold;
    margin-bottom: 7px;
}

input, select, textarea {
    padding: 11px;
    border: 1px solid #bbb;
    border-radius: 5px;
    font-size: 14px;
    width: 100%;
}

textarea {
    resize: vertical;
}

.full {
    grid-column: 1 / -1;
}

button {
    background: #073b75;
    color: white;
    padding: 13px 30px;
    border: none;
    border-radius: 5px;
    cursor: pointer;
    font-size: 16px;
}

button:hover {
    background: #0756a5;
}

.footer {
    text-align: center;
    padding: 15px;
    color: #666;
}

@media(max-width: 600px) {
    .form-grid {
        grid-template-columns: 1fr;
    }
}
</style>
</head>

<body>

<div class="container">

    <div class="header">
        <h1>ABC BANK</h1>
        <p>Customer Account Registration</p>
    </div>

    <div class="form-body">

        <form action="customer-details" method="post">

            <h3>1. Personal Information</h3>

            <div class="form-grid">

                <div class="field">
                    <label>First Name</label>
                    <input type="text" name="firstName"
                           placeholder="Enter first name" required>
                </div>

                <div class="field">
                    <label>Last Name</label>
                    <input type="text" name="lastName"
                           placeholder="Enter last name" required>
                </div>

                <div class="field">
                    <label>Date of Birth</label>
                    <input type="date" name="dob" required>
                </div>

                <div class="field">
                    <label>Gender</label>
                    <select name="gender" required>
                        <option value="">Select Gender</option>
                        <option>Male</option>
                        <option>Female</option>
                        <option>Other</option>
                    </select>
                </div>

                <div class="field">
                    <label>Mobile Number</label>
                    <input type="tel" name="mobile"
                           pattern="[0-9]{10}"
                           placeholder="10 digit mobile number" required>
                </div>

                <div class="field">
                    <label>Email Address</label>
                    <input type="email" name="email"
                           placeholder="Enter email" required>
                </div>

                <div class="field full">
                    <label>Residential Address</label>
                    <textarea name="address" rows="3"
                              placeholder="Enter complete address"
                              required></textarea>
                </div>

                <div class="field">
                    <label>City</label>
                    <input type="text" name="city" required>
                </div>

                <div class="field">
                    <label>State</label>
                    <input type="text" name="state" required>
                </div>

                <div class="field">
                    <label>PIN Code</label>
                    <input type="text" name="pincode"
                           pattern="[0-9]{6}" required>
                </div>

            </div>

            <h3>2. Banking Information</h3>

            <div class="form-grid">

                <div class="field">
                    <label>Account Type</label>
                    <select name="accountType" required>
                        <option value="">Select Account</option>
                        <option>Savings Account</option>
                        <option>Current Account</option>
                    </select>
                </div>

                <div class="field">
                    <label>Branch Name</label>
                    <input type="text" name="branch"
                           placeholder="Enter branch name" required>
                </div>

                <div class="field">
                    <label>Occupation</label>
                    <select name="occupation" required>
                        <option value="">Select Occupation</option>
                        <option>Student</option>
                        <option>Employee</option>
                        <option>Business</option>
                        <option>Self Employed</option>
                        <option>Other</option>
                    </select>
                </div>

                <div class="field">
                    <label>Annual Income</label>
                    <input type="number" name="income"
                           placeholder="Enter annual income">
                </div>

            </div>

            <h3>3. Nominee Information</h3>

            <div class="form-grid">

                <div class="field">
                    <label>Nominee Name</label>
                    <input type="text" name="nomineeName">
                </div>

                <div class="field">
                    <label>Relationship</label>
                    <select name="relationship">
                        <option value="">Select Relationship</option>
                        <option>Father</option>
                        <option>Mother</option>
                        <option>Spouse</option>
                        <option>Brother</option>
                        <option>Sister</option>
                        <option>Other</option>
                    </select>
                </div>

            </div>

            <br>

            <div>
                <label>
                    <input type="checkbox" name="terms"
                           value="accepted" required
                           style="width:auto">
                    I confirm that the information provided is correct.
                </label>
            </div>

            <br>

            <button type="submit">Submit Details</button>
            <button type="reset" style="background:#777">
                Reset
            </button>

        </form>

    </div>

    <div class="footer">
        © 2026 ABC Bank | Secure Banking Application
    </div>

</div>

</body>
</html>

