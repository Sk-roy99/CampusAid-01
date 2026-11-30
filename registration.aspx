<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="registration.aspx.cs" Inherits="CampusAid.Web.Page_CampusAid_registration" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration | CARD PORTAL</title>
    <style>

/* =====================================
   GLOBAL STYLES
===================================== */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    min-height: 100%;
}

body {
    min-height: 100vh;
    font-family: Arial, sans-serif;
    color: #171515;
    line-height: 1.5;
}

/* =====================================
   BACKGROUND IMAGE
===================================== */

.auth-page {
    min-height: 100vh;
    width: 100%;

    background-image: url("1.jpeg");
    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;

    display: flex;
    justify-content: center;
    align-items: center;

    padding: 30px 20px;
}

.register-page {
    background-image:
        linear-gradient(
            rgba(0, 0, 0, 0.30),
            rgba(0, 0, 0, 0.30)
        ),
        url("1.jpeg");
}

/* =====================================
   WHITE CARD
===================================== */

.auth-card {
    width: 100%;
    max-width: 605px;

    background: #ffffff;
    border-radius: 22px;
    color: #171515;
}

/* =====================================
   LOGO AND HEADING
===================================== */

.logo {
    display: flex;
    justify-content: center;
    align-items: center;
    margin-bottom: 12px;
}

h1 {
    text-align: center;
    font-family: Georgia, "Times New Roman", serif;
    font-size: 36px;
    font-weight: 900;
    letter-spacing: 1px;
    color: #000000;
}

.subtitle {
    text-align: center;
    font-size: 16px;
    line-height: 1.5;
}

/* =====================================
   FORM ELEMENTS
===================================== */

.form-label {
    display: block;
    font-size: 16px;
    margin-bottom: 10px;
}

.input-field {
    display: block;
    width: 100%;
    height: 55px;

    background: #d9d9d9;
    border: none;
    border-radius: 0;

    padding: 12px;
    font-family: Arial, sans-serif;
    font-size: 16px;
    color: #171515;

    margin-bottom: 10px;
}

.input-field:focus-visible {
    outline: 2px solid #171515;
    outline-offset: 2px;
}

.input-field::placeholder {
    color: #777777;
}

/* =====================================
   ROLE SELECTION
===================================== */

.role-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 12px;
}

.role-btn {
    flex: 1;
    min-width: 0;
    height: 60px;

    border: none;
    background: transparent;
    color: #000000;

    font-family: Georgia, serif;
    font-size: 16px;
    cursor: pointer;

    transition: background-color 0.2s;
}

.role-btn.active {
    background: #171515;
    color: white;
}

.role-btn:hover:not(.active) {
    background: #eeeeee;
}

/* =====================================
   PASSWORD VISIBILITY
===================================== */

.password-container {
    position: relative;
    width: 100%;
}

.password-container .input-field {
    padding-right: 55px;
}

.eye-btn {
    position: absolute;
    top: 0;
    right: 10px;

    width: 42px;
    height: 55px;

    display: flex;
    align-items: center;
    justify-content: center;

    background: transparent;
    border: none;
    color: #777777;
    cursor: pointer;
}

/* =====================================
   SUBMIT BUTTON
===================================== */

.submit-btn {
    display: block;
    width: 68%;
    height: 55px;

    margin: 12px auto;

    background: #171515;
    color: white;

    border: none;
    border-radius: 0;

    font-family: Arial, sans-serif;
    font-size: 16px;
    font-weight: bold;

    cursor: pointer;
    transition: background-color 0.2s;
}

.submit-btn:hover {
    background: #333333;
}

/* =====================================
   VALIDATION MESSAGES
===================================== */

.form-message {
    text-align: center;
    font-size: 14px;
    line-height: 1.5;
}

.form-message:not(:empty) {
    margin: 12px 0;
}

.form-message.error {
    color: #c62828;
}

.form-message.success {
    color: #187343;
}

/* =====================================
   LOGIN PAGE
===================================== */

.login-card {
    padding: 35px 18px 12px;
}

.login-card h1 {
    margin-bottom: 26px;
}

.login-card .subtitle {
    margin-bottom: 35px;
}

.login-card .role-container {
    margin: 25px 0 40px;
}

.forgot-password,
.create-account {
    display: block;
    text-align: center;
    text-decoration: none;
    font-family: Georgia, serif;
}

.forgot-password {
    color: red;
    font-size: 16px;
    margin-bottom: 12px;
}

.create-account {
    color: black;
    font-size: 16px;
}

.forgot-password:hover,
.create-account:hover {
    text-decoration: underline;
}

/* =====================================
   REGISTRATION PAGE
===================================== */

.register-card {
    padding: 30px 40px 32px;
}

.register-card .logo {
    margin-bottom: 6px;
}

.register-card h1 {
    margin-bottom: 10px;
}

.register-card .subtitle {
    color: #555555;
    font-size: 16px;
    margin-bottom: 28px;
}

.register-title {
    text-align: center;
    font-family: Georgia, serif;
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 24px;
}

.register-card .form-label {
    font-size: 16px;
    margin-bottom: 10px;
}

.register-card .role-container {
    margin: 10px 0 24px;
}

.register-card .role-btn {
    height: 45px;
    border: 1px solid #d5d5d5;
    border-radius: 6px;
    font-size: 16px;
}

.register-card .role-btn.active {
    background: #171515;
    border-color: #171515;
    color: white;
}

.register-card .input-field {
    height: 45px;
    border-radius: 6px;
    font-size: 16px;
    padding: 12px 16px;
    margin-bottom: 18px;
}

.register-card .password-container .input-field {
    padding-right: 55px;
}

.register-card .eye-btn {
    height: 45px;
}

.register-card .submit-btn {
    width: 70%;
    height: 49px;
    margin: 2px auto 24px;

    border-radius: 6px;
    font-size: 16px;
}

.login-redirect {
    text-align: center;
    color: red;
    font-family: Georgia, serif;
    font-size: 16px;
}

.login-redirect a {
    color: red;
    text-decoration: none;
}

.login-redirect a:hover {
    text-decoration: underline;
}

/* =====================================
   MOBILE RESPONSIVE DESIGN
===================================== */

@media screen and (max-width: 600px) {

    .auth-page {
        padding: 20px 12px;
    }

    .auth-card {
        border-radius: 18px;
    }

    h1 {
        font-size: 32px;
    }

    .subtitle {
        font-size: 15px;
    }

    .form-label {
        font-size: 16px;
    }

    .role-container {
        gap: 6px;
    }

    .role-btn {
        height: 48px;
        font-size: 16px;
    }

    .submit-btn {
        width: 100%;
        font-size: 18px;
    }

    .login-card {
        padding: 25px 18px;
    }

    .login-card h1 {
        margin-bottom: 18px;
    }

    .login-card .subtitle {
        margin-bottom: 28px;
    }

    .login-card .role-container {
        margin: 18px 0 28px;
    }

    .forgot-password {
        font-size: 18px;
    }

    .create-account {
        font-size: 16px;
    }

    .register-card {
        padding: 25px 20px;
    }

    .register-card h1 {
        font-size: 32px;
    }

    .register-card .subtitle {
        font-size: 15px;
    }

    .register-title {
        font-size: 22px;
    }

    .register-card .role-btn {
        font-size: 16px;
    }

    .register-card .submit-btn {
        width: 100%;
    }

    .login-redirect {
        font-size: 14px;
    }
}




/* =====================================
   FORGOT PASSWORD AND OTP PAGES
===================================== */

.recovery-page {
    background-image:
        linear-gradient(
            rgba(0, 0, 0, 0.30),
            rgba(0, 0, 0, 0.30)
        ),
        url("1.jpeg");

    min-height: 100vh;
    padding: 30px 20px;
}

.recovery-card {
    max-width: 595px;
    min-height: 620px;
    padding: 65px 40px 55px;
    border-radius: 20px;
}

.recovery-card .logo {
    margin-bottom: 10px;
}

.recovery-card h1 {
    font-family: Georgia, serif;
    font-size: 36px;
    margin-bottom: 8px;
}

.recovery-card .subtitle {
    font-size: 16px;
    color: #555;
    margin-bottom: 34px;
}

.recovery-title {
    text-align: center;
    font-family: Georgia, serif;
    font-size: 24px;
    font-weight: bold;
    margin-bottom: 8px;
}

.recovery-description {
    text-align: center;
    color: #666;
    font-size: 14px;
    line-height: 1.5;
    margin-bottom: 28px;
}

.recovery-label {
    display: block;
    font-size: 16px;
    font-weight: bold;
    margin-bottom: 10px;
}

.recovery-input {
    width: 100%;
    height: 45px;
    padding: 12px 16px;
    background: #eaeaea;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    margin-bottom: 22px;
}

.recovery-submit {
    display: block;
    width: 75%;
    min-height: 48px;
    padding: 10px;
    margin: 0 auto 28px;
    border: none;
    border-radius: 7px;
    background: #171515;
    color: white;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
}

.recovery-submit:hover {
    background: #333;
}

.recovery-back {
    display: block;
    text-align: center;
    color: red;
    font-family: Georgia, serif;
    font-size: 16px;
    text-decoration: underline;
    margin-top: 22px;
}

/* =====================================
   OTP VERIFICATION
===================================== */

.otp-card {
    min-height: 635px;
}

.otp-container {
    display: flex;
    justify-content: center;
    gap: 12px;
    margin: 32px auto;
}

.otp-input {
    width: 56px;
    height: 56px;
    min-width: 0;
    text-align: center;
    font-size: 25px;
    font-weight: bold;
    border: 1px solid #333;
    border-radius: 7px;
    background: #eaeaea;
}

.otp-input:focus {
    outline: 2px solid #171515;
    background: white;
}

.otp-card .recovery-submit {
    margin-bottom: 16px;
}

.resend-text {
    text-align: center;
    color: #666;
    font-size: 14px;
}

.resend-btn {
    background: none;
    border: none;
    padding: 0;
    color: red;
    font-size: 14px;
    font-weight: bold;
    text-decoration: underline;
    cursor: pointer;
}

.otp-card .recovery-back {
    margin-top: 35px;
}

.demo-otp {
    text-align: center;
    color: #187343;
    font-size: 14px;
    font-weight: bold;
}

.demo-otp:not(:empty) {
    margin: 12px 0;
}

/* =====================================
   MOBILE RESPONSIVE
===================================== */

@media (max-width: 600px) {

    .recovery-page {
        padding: 20px 12px;
    }

    .recovery-card {
        padding: 35px 20px;
        min-height: auto;
    }

    .recovery-card h1 {
        font-size: 32px;
    }

    .recovery-card .subtitle {
        font-size: 13px;
    }

    .recovery-title {
        font-size: 24px;
    }

    .recovery-description {
        font-size: 13px;
    }

    .recovery-submit {
        width: 100%;
        font-size: 17px;
    }

    .otp-container {
        gap: 7px;
    }

    .otp-input {
        width: 42px;
        height: 50px;
        font-size: 22px;
    }

    .recovery-back {
        font-size: 16px;
    }
}

@media (max-width: 360px) {
    .otp-container {
        gap: 5px;
    }

    .otp-input {
        width: 36px;
        height: 46px;
    }
}

</style>
</head>
<body>

<main class="auth-page register-page">

    <section class="auth-card register-card">

        <div class="logo">
            <svg width="80" height="90" viewBox="0 0 80 90"
                 aria-hidden="true">
                <path d="M40 5 L70 16 Q74 18 74 25
                         V47 Q74 72 40 86
                         Q6 72 6 47 V25
                         Q6 18 10 16 Z"
                      fill="#F4A0A0"/>
                <line x1="40" y1="29" x2="40" y2="51"
                      stroke="#F04444" stroke-width="6"
                      stroke-linecap="round"/>
                <circle cx="40" cy="62" r="4"
                        fill="#F04444"/>
            </svg>
        </div>

        <h1>CARD PORTAL</h1>

        <p class="subtitle">
            Emergency Assistant & Resource Directory
        </p>

        <h2 class="register-title">Create Account</h2>

        <form id="registerForm" runat="server">

            <label class="form-label">Access Role</label>

            <div class="role-container">

                <asp:Button ID="roleStudent" runat="server" Text="Student"
                    CssClass="role-btn active" CommandArgument="Student"
                    OnClick="RoleChoice_Click" />
                <asp:Button ID="roleFaculty" runat="server" Text="Faculty"
                    CssClass="role-btn" CommandArgument="Faculty"
                    OnClick="RoleChoice_Click" />
                <asp:Button ID="roleAdmin" runat="server" Text="Admin"
                    CssClass="role-btn" CommandArgument="Admin"
                    OnClick="RoleChoice_Click" />

            </div>

            <label for="fullName" class="form-label">
                Full Name
            </label>

            <asp:TextBox ID="fullName" runat="server" CssClass="input-field"
                placeholder="Enter your full name" autocomplete="name" />

            <label for="registerEmail" class="form-label">
                University Email
            </label>

            <asp:TextBox ID="registerEmail" runat="server" TextMode="Email"
                CssClass="input-field" placeholder="name@university.edu"
                autocomplete="email" />

            <label for="registerPassword" class="form-label">
                Password
            </label>

            <div class="password-container">
                <asp:TextBox ID="registerPassword" runat="server"
                    TextMode="Password" CssClass="input-field"
                    placeholder="Enter password" autocomplete="new-password" />

                <button
                    type="submit"
                    name="passwordToggle"
                    value="register"
                    class="eye-btn"
                    data-target="registerPassword"
                    aria-label="Show password"
                    aria-pressed="false">
                    <svg viewBox="0 0 24 24" width="24"
                         height="24" fill="none"
                         stroke="currentColor" stroke-width="1.6">
                        <path d="M2 12s3.5-6 10-6 10 6
                                 10 6-3.5 6-10 6S2 12 2 12Z"/>
                        <circle cx="12" cy="12" r="3"/>
                    </svg>
                </button>
            </div>

            <label for="confirmPassword" class="form-label">
                Confirm Password
            </label>

            <div class="password-container">
                <asp:TextBox ID="confirmPassword" runat="server"
                    TextMode="Password" CssClass="input-field"
                    placeholder="Confirm password" autocomplete="new-password" />

                <button
                    type="submit"
                    name="passwordToggle"
                    value="confirm"
                    class="eye-btn"
                    data-target="confirmPassword"
                    aria-label="Show password"
                    aria-pressed="false">
                    <svg viewBox="0 0 24 24" width="24"
                         height="24" fill="none"
                         stroke="currentColor" stroke-width="1.6">
                        <path d="M2 12s3.5-6 10-6 10 6
                                 10 6-3.5 6-10 6S2 12 2 12Z"/>
                        <circle cx="12" cy="12" r="3"/>
                    </svg>
                </button>
            </div>

            <p id="registerMessage" runat="server"
               class="form-message"
               role="status"
               aria-live="polite"></p>

            <button type="submit" name="registerSubmit" value="1" class="submit-btn">
                Create Account
            </button>

        </form>

        <p class="login-redirect">
            Already have an account?
            <a href="login.aspx">Sign In</a>
        </p>

    </section>

</main>

</body>
</html>
