
document.addEventListener("DOMContentLoaded", function () {

    // ==========================================
    // 1. COMMON MESSAGE FUNCTION
    // ==========================================

    function showMessage(element, message, type) {
        if (!element) return;

        element.textContent = message;
        element.className = "form-message " + type;
    }


    // ==========================================
    // 2. ROLE SELECTION
    // LOGIN AND REGISTRATION
    // ==========================================

    document.querySelectorAll(".role-container").forEach(container => {

        const buttons = container.querySelectorAll(".role-btn");

        buttons.forEach(button => {

            button.addEventListener("click", function () {

                buttons.forEach(btn => {
                    btn.classList.remove("active");
                });

                this.classList.add("active");

            });

        });

    });


    // ==========================================
    // 3. SHOW / HIDE PASSWORD
    // ==========================================

    document.querySelectorAll(".eye-btn").forEach(button => {

        button.addEventListener("click", function () {

            const input = document.getElementById(
                this.dataset.target
            );

            if (!input) return;

            const isHidden = input.type === "password";

            input.type = isHidden ? "text" : "password";

            this.setAttribute(
                "aria-label",
                isHidden ? "Hide password" : "Show password"
            );

            this.setAttribute(
                "aria-pressed",
                String(isHidden)
            );

        });

    });


    // ==========================================
    // 4. LOGIN PAGE
    // ROLE BASED DASHBOARD REDIRECTION
    // ==========================================

    const loginForm = document.getElementById("loginForm");

    if (loginForm) {

        const loginMessage = document.getElementById(
            "loginMessage"
        );

        const dashboards = {
            Student: "student/dashboard.aspx",
            Faculty: "faculty/dashboard.aspx",
            Admin: "admin/dashboard.aspx"
        };

        loginForm.addEventListener("submit", function (event) {

            event.preventDefault();

            const email = document
                .getElementById("loginEmail")
                .value.trim();

            const password = document
                .getElementById("loginPassword")
                .value;

            const selectedRole = loginForm
                .querySelector(".role-btn.active")
                ?.dataset.role;

            if (!email || !password) {

                showMessage(
                    loginMessage,
                    "Please enter your email and password.",
                    "error"
                );

                return;
            }

            if (!selectedRole || !dashboards[selectedRole]) {

                showMessage(
                    loginMessage,
                    "Please select a valid access role.",
                    "error"
                );

                return;
            }

            // Frontend demo session only.
            // Real authentication requires a backend.

            sessionStorage.setItem(
                "campusAidSession",
                selectedRole
            );

            sessionStorage.setItem(
                "campusAidUser",
                email
            );

            if (selectedRole === "Faculty") {
                sessionStorage.setItem(
                    "campusAidFacultySession",
                    "true"
                );
            } else {
                sessionStorage.removeItem(
                    "campusAidFacultySession"
                );
            }

            showMessage(
                loginMessage,
                "Opening " + selectedRole + " Dashboard...",
                "success"
            );

            window.location.assign(dashboards[selectedRole]);

        });

    }


    // ==========================================
    // 5. REGISTRATION PAGE
    // ==========================================

    const registerForm = document.getElementById("registerForm");

    if (registerForm) {

        const registerMessage = document.getElementById(
            "registerMessage"
        );

        registerForm.addEventListener("submit", function (event) {

            event.preventDefault();

            const fullName = document
                .getElementById("fullName")
                .value.trim();

            const email = document
                .getElementById("registerEmail")
                .value.trim();

            const password = document
                .getElementById("registerPassword")
                .value;

            const confirmPassword = document
                .getElementById("confirmPassword")
                .value;

            const selectedRole = registerForm
                .querySelector(".role-btn.active")
                ?.dataset.role || "Student";


            // Full Name Validation

            if (fullName.length < 3) {

                showMessage(
                    registerMessage,
                    "Full name must contain at least 3 characters.",
                    "error"
                );

                return;
            }


            // Email Validation

            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!emailPattern.test(email)) {

                showMessage(
                    registerMessage,
                    "Please enter a valid university email.",
                    "error"
                );

                return;
            }


            // Password Validation

            if (password.length < 8) {

                showMessage(
                    registerMessage,
                    "Password must contain at least 8 characters.",
                    "error"
                );

                return;
            }


            // Confirm Password Validation

            if (password !== confirmPassword) {

                showMessage(
                    registerMessage,
                    "Passwords do not match!",
                    "error"
                );

                return;
            }

            showMessage(
                registerMessage,
                "Registration form validated for " + selectedRole +
                ". Backend account creation is not connected yet.",
                "success"
            );

        });

    }


    // ==========================================
    // 6. GENERATE DEMO OTP
    // ==========================================

    function generateOTP() {

        const values = new Uint32Array(1);

        crypto.getRandomValues(values);

        const otp = 100000 + (values[0] % 900000);

        return String(otp);
    }


    // ==========================================
    // 7. FORGOT PASSWORD PAGE
    // ==========================================

    const forgotForm = document.getElementById("forgotForm");

    if (forgotForm) {

        const forgotEmail = document.getElementById(
            "forgotEmail"
        );

        const forgotMessage = document.getElementById(
            "forgotMessage"
        );

        forgotForm.addEventListener("submit", function (event) {

            event.preventDefault();

            const email = forgotEmail.value.trim();

            if (!forgotEmail.checkValidity()) {

                forgotEmail.reportValidity();
                return;
            }

            if (!email) {

                showMessage(
                    forgotMessage,
                    "Please enter your university email.",
                    "error"
                );

                return;
            }

            // Generate Demo Verification Code

            const otp = generateOTP();

            const expiryTime = Date.now() + (5 * 60 * 1000);

            // Store Demo Data

            sessionStorage.setItem("campusAidEmail", email);
            sessionStorage.setItem("campusAidOtp", otp);

            sessionStorage.setItem(
                "campusAidOtpExpiry",
                String(expiryTime)
            );

            showMessage(
                forgotMessage,
                "Verification code generated successfully.",
                "success"
            );

            // Navigate to Verification Page

            window.location.href = "verify-otp.aspx";

        });

    }


    // ==========================================
    // 8. VERIFY OTP PAGE
    // ==========================================

    const otpForm = document.getElementById("otpForm");

    if (otpForm) {

        const otpInputs = Array.from(
            document.querySelectorAll(".otp-input")
        );

        const otpMessage = document.getElementById(
            "otpMessage"
        );

        const demoOtp = document.getElementById(
            "demoOtp"
        );

        const resendButton = document.getElementById(
            "resendOtp"
        );


        // ==========================================
        // 9. DISPLAY DEMO OTP
        // ==========================================

        function displayDemoOTP() {

            const savedOTP = sessionStorage.getItem(
                "campusAidOtp"
            );

            const expiry = Number(
                sessionStorage.getItem("campusAidOtpExpiry")
            );

            if (!demoOtp) return;

            if (!savedOTP) {

                demoOtp.textContent =
                    "No demo code generated yet.";

                return;
            }

            if (Date.now() > expiry) {

                demoOtp.textContent =
                    "Demo code expired. Please resend.";

                return;
            }

            demoOtp.textContent =
                "Demo Verification Code: " + savedOTP;

        }

        displayDemoOTP();


        // ==========================================
        // 10. OTP INPUT AUTO FOCUS
        // ==========================================

        otpInputs.forEach((input, index) => {

            input.addEventListener("input", function () {

                const digits = this.value.replace(/\D/g, "");

                if (digits.length > 1) {

                    otpInputs.forEach(box => {
                        box.value = "";
                    });

                    digits.slice(0, 6).split("").forEach((digit, i) => {

                        if (otpInputs[i]) {
                            otpInputs[i].value = digit;
                        }

                    });

                    otpInputs[
                        Math.min(digits.length, 5)
                    ].focus();

                    return;
                }

                this.value = digits;

                if (digits && index < otpInputs.length - 1) {
                    otpInputs[index + 1].focus();
                }

            });


            // Backspace and Arrow Navigation

            input.addEventListener("keydown", function (event) {

                if (event.key === "Backspace") {

                    if (this.value) {

                        this.value = "";

                    } else if (index > 0) {

                        otpInputs[index - 1].value = "";
                        otpInputs[index - 1].focus();

                    }

                    event.preventDefault();
                }

                if (event.key === "ArrowLeft" && index > 0) {

                    event.preventDefault();
                    otpInputs[index - 1].focus();

                }

                if (
                    event.key === "ArrowRight" &&
                    index < otpInputs.length - 1
                ) {

                    event.preventDefault();
                    otpInputs[index + 1].focus();

                }

            });


            // Paste Full OTP

            input.addEventListener("paste", function (event) {

                event.preventDefault();

                const pastedCode = event.clipboardData
                    .getData("text")
                    .replace(/\D/g, "")
                    .slice(0, 6);

                if (!pastedCode) return;

                otpInputs.forEach(box => {
                    box.value = "";
                });

                pastedCode.split("").forEach((digit, i) => {

                    if (otpInputs[i]) {
                        otpInputs[i].value = digit;
                    }

                });

                otpInputs[
                    Math.min(pastedCode.length, 5)
                ].focus();

            });

        });


        // ==========================================
        // 11. VERIFY CODE BUTTON
        // DIRECTLY NAVIGATE TO LOGIN PAGE
        // ==========================================

        otpForm.addEventListener("submit", function (event) {

            event.preventDefault();

            // Clear Demo OTP Data

            sessionStorage.removeItem("campusAidOtp");
            sessionStorage.removeItem("campusAidOtpExpiry");
            sessionStorage.removeItem("campusAidEmail");

            // Navigate Directly to Login Page

            window.location.href = "login.aspx";

        });


        // ==========================================
        // 12. RESEND OTP BUTTON
        // ==========================================

        if (resendButton) {

            resendButton.addEventListener("click", function () {

                const email = sessionStorage.getItem(
                    "campusAidEmail"
                );

                if (!email) {

                    showMessage(
                        otpMessage,
                        "Please enter your email on the Forgot Password page.",
                        "error"
                    );

                    return;
                }

                // Generate New Demo OTP

                const newOTP = generateOTP();

                const newExpiry = Date.now() + (5 * 60 * 1000);

                sessionStorage.setItem(
                    "campusAidOtp",
                    newOTP
                );

                sessionStorage.setItem(
                    "campusAidOtpExpiry",
                    String(newExpiry)
                );

                // Clear OTP Inputs

                otpInputs.forEach(input => {
                    input.value = "";
                });

                if (otpInputs.length > 0) {
                    otpInputs[0].focus();
                }

                displayDemoOTP();

                showMessage(
                    otpMessage,
                    "A new demo verification code has been generated.",
                    "success"
                );

            });

        }

    }

});
