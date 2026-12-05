
document.addEventListener("DOMContentLoaded", function () {

    const $ = id => document.getElementById(id);

    const sidebar = $("sidebar");
    const menuToggle = $("menuToggle");
    const toast = $("toast");

    let toastTimer;

    function showToast(message) {
        if (!toast) {
            alert(message);
            return;
        }

        toast.textContent = message;
        toast.classList.add("show");

        clearTimeout(toastTimer);

        toastTimer = setTimeout(() => {
            toast.classList.remove("show");
        }, 3500);
    }

    function getStored(key, fallback) {
        try {
            const value = localStorage.getItem(key);
            return value ? JSON.parse(value) : fallback;
        } catch {
            return fallback;
        }
    }

    function saveStored(key, value) {
        localStorage.setItem(key, JSON.stringify(value));
    }

    // =====================================
    // SHARED MOBILE SIDEBAR
    // =====================================

    if (sidebar && menuToggle) {
        menuToggle.addEventListener("click", () => {
            const open = sidebar.classList.toggle("open");
            menuToggle.setAttribute("aria-expanded", String(open));
        });

        document.addEventListener("keydown", event => {
            if (event.key === "Escape") {
                sidebar.classList.remove("open");
                menuToggle.setAttribute("aria-expanded", "false");
            }
        });
    }

    // =====================================
    // SHARED USER PROFILE
    // =====================================

    const defaultProfile = {
        name: "CampusAid User",
        email: "",
        studentId: "",
        department: "",
        phone: ""
    };

    function getProfile() {
        return {
            ...defaultProfile,
            ...getStored("campusAidProfile", {})
        };
    }

    function updateUserDisplay() {
        const profile = getProfile();

        if ($("sidebarUserName")) {
            $("sidebarUserName").textContent = profile.name;
        }

        if ($("pageHeading") &&
            document.body.dataset.page === "home") {
            $("pageHeading").textContent =
                "Welcome back, " + profile.name.split(" ")[0];
        }
    }

    updateUserDisplay();

    // =====================================
    // SOS DEMONSTRATION
    // =====================================

    const sosModal = $("sosModal");
    const triggerSOS = $("triggerSOS");
    const cancelSOS = $("cancelSOS");
    const confirmSOS = $("confirmSOS");

    function closeSOS() {
        if (sosModal) sosModal.hidden = true;
        if (triggerSOS) triggerSOS.focus();
    }

    if (triggerSOS && sosModal) {
        triggerSOS.addEventListener("click", () => {
            sosModal.hidden = false;
            if (cancelSOS) cancelSOS.focus();
        });
    }

    if (cancelSOS) {
        cancelSOS.addEventListener("click", closeSOS);
    }

    if (confirmSOS) {
        confirmSOS.addEventListener("click", () => {
            closeSOS();
            showToast(
                "SOS demo activated. No emergency alert was sent."
            );
        });
    }

    if (sosModal) {
        sosModal.addEventListener("click", event => {
            if (event.target === sosModal) closeSOS();
        });

        document.addEventListener("keydown", event => {
            if (event.key === "Escape" && !sosModal.hidden) {
                closeSOS();
            }
        });
    }

    // =====================================
    // INCIDENT REPORT SUBMISSION
    // =====================================

    const incidentForm = $("incidentForm");

    if (incidentForm) {
        incidentForm.addEventListener("submit", event => {
            event.preventDefault();

            if (!incidentForm.reportValidity()) return;

            const report = {
                id: "CA-" + Date.now(),
                type: $("incidentType").value,
                location: $("incidentLocation").value.trim(),
                description: $("incidentDescription").value.trim(),
                severity: $("incidentSeverity").value,
                date: new Date().toLocaleString(),
                status: "Submitted (Demo)"
            };

            const reports = getStored("campusAidReports", []);

            reports.unshift(report);

            saveStored("campusAidReports", reports);

            incidentForm.reset();

            showToast("Demo incident report saved successfully.");

            const message = $("reportMessage");

            if (message) {
                message.textContent =
                    "Report saved! You can view it in My Reports.";
            }
        });
    }

    // =====================================
    // MY REPORTS PAGE
    // =====================================

    const reportsBody = $("reportsBody");

    if (reportsBody) {
        const reports = getStored("campusAidReports", []);

        reportsBody.replaceChildren();

        if (reports.length === 0) {
            const row = reportsBody.insertRow();
            const cell = row.insertCell();
            cell.colSpan = 5;
            cell.textContent = "No reports submitted yet.";
        } else {
            reports.forEach(report => {
                const row = reportsBody.insertRow();

                [
                    report.id,
                    report.type,
                    report.location,
                    report.date,
                    report.status
                ].forEach(value => {
                    const cell = row.insertCell();
                    cell.textContent = value;
                });
            });
        }
    }

    // =====================================
    // PROFILE PAGE
    // =====================================

    const profileForm = $("profileForm");

    if (profileForm) {
        const profile = getProfile();

        $("profileName").value = profile.name;
        $("profileEmail").value = profile.email;
        $("profileStudentId").value = profile.studentId;
        $("profileDepartment").value = profile.department;
        $("profilePhone").value = profile.phone;

        profileForm.addEventListener("submit", event => {
            event.preventDefault();

            if (!profileForm.reportValidity()) return;

            const updatedProfile = {
                name: $("profileName").value.trim(),
                email: $("profileEmail").value.trim(),
                studentId: $("profileStudentId").value.trim(),
                department: $("profileDepartment").value.trim(),
                phone: $("profilePhone").value.trim()
            };

            saveStored("campusAidProfile", updatedProfile);

            updateUserDisplay();

            showToast("Demo profile saved successfully.");
        });
    }

    // =====================================
    // RESOURCES SEARCH
    // =====================================

    const resourceSearch = $("resourceSearch");

    if (resourceSearch) {
        resourceSearch.addEventListener("input", function () {
            const query = this.value.toLowerCase().trim();

            document.querySelectorAll(".resource-item")
                .forEach(item => {
                    const matches = item.textContent
                        .toLowerCase()
                        .includes(query);

                    item.hidden = !matches;
                });
        });
    }

    // =====================================
    // ALERT FILTER
    // =====================================

    const alertFilter = $("alertFilter");

    if (alertFilter) {
        alertFilter.addEventListener("change", function () {
            const selected = this.value;

            document.querySelectorAll("[data-alert-type]")
                .forEach(alert => {
                    alert.hidden =
                        selected !== "all" &&
                        alert.dataset.alertType !== selected;
                });
        });
    }

    // =====================================
    // LOGOUT
    // =====================================

    const logoutButton = $("logoutButton");

    if (logoutButton) {
        logoutButton.addEventListener("click", () => {
            // Frontend-only navigation.
            // No real authentication session exists yet.
            window.location.href = "../login.aspx";
        });
    }

});






/* =========================================
   SOS PAGE FUNCTIONALITY
========================================= */

document.addEventListener("DOMContentLoaded", () => {

    const sosButton = document.getElementById("holdSOS");
    const sosModal = document.getElementById("sosHoldModal");
    const closeButton = document.getElementById("closeSOSModal");

    let holdTimer = null;
    let activated = false;

    function cancelHold() {
        clearTimeout(holdTimer);
        holdTimer = null;

        if (sosButton) {
            sosButton.classList.remove("holding");
        }
    }

    function activateSOS() {
        activated = true;
        cancelHold();

        if (sosModal) {
            sosModal.hidden = false;
            if (closeButton) closeButton.focus();
        }
    }

    if (sosButton) {

        sosButton.addEventListener("pointerdown", event => {
            if (event.button !== 0) return;

            activated = false;
            cancelHold();

            sosButton.classList.add("holding");

            holdTimer = setTimeout(() => {
                activateSOS();
            }, 3000);
        });

        sosButton.addEventListener("pointerup", cancelHold);
        sosButton.addEventListener("pointerleave", cancelHold);
        sosButton.addEventListener("pointercancel", cancelHold);

        sosButton.addEventListener("keydown", event => {
            if ((event.key === " " || event.key === "Enter")
                && !event.repeat && !holdTimer && !activated) {

                event.preventDefault();
                sosButton.classList.add("holding");

                holdTimer = setTimeout(activateSOS, 3000);
            }
        });

        sosButton.addEventListener("keyup", event => {
            if (event.key === " " || event.key === "Enter") {
                event.preventDefault();
                cancelHold();
                activated = false;
            }
        });

        sosButton.addEventListener("click", event => {
            event.preventDefault();
        });
    }

    if (closeButton && sosModal) {
        closeButton.addEventListener("click", () => {
            sosModal.hidden = true;
            activated = false;
            if (sosButton) sosButton.focus();
        });
    }

    if (sosModal) {
        sosModal.addEventListener("click", event => {
            if (event.target === sosModal) {
                sosModal.hidden = true;
                activated = false;
            }
        });
    }

    // Quick Dial demo:
    // Real numbers must be verified and configured
    // before enabling telephone links.

    document.querySelectorAll(".dial-button")
        .forEach(button => {

            button.addEventListener("click", () => {
                const service = button.dataset.service;

                alert(
                    service +
                    "\n\nContact number not configured." +
                    "\nThis is a frontend demonstration."
                );
            });

        });

});



