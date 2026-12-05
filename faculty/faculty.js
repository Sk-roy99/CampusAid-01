
document.addEventListener("DOMContentLoaded", function () {

    // Highlight current sidebar page.
    const currentPage =
        window.location.pathname.split("/").pop() || "dashboard.aspx";

    document.querySelectorAll(".nav-link").forEach(link => {
        const target = link.getAttribute("href");

        link.classList.toggle(
            "active",
            target === currentPage
        );
    });

    // Demo emergency button.
    const emergencyBtn = document.getElementById("emergencyBtn");

    if (emergencyBtn) {
        emergencyBtn.addEventListener("click", function () {

            const confirmed = confirm(
                "CampusAid Emergency Demo\n\n" +
                "This is a frontend demonstration.\n" +
                "No real emergency dispatch or broadcast " +
                "will be initiated.\n\n" +
                "Continue with the demonstration?"
            );

            if (confirmed) {
                alert(
                    "Emergency demonstration completed.\n\n" +
                    "No emergency services were contacted."
                );
            }
        });
    }

    // Campus Security: no verified phone configured.
    const securityCallBtn =
        document.getElementById("securityCallBtn");

    if (securityCallBtn) {
        securityCallBtn.addEventListener("click", function () {
            alert(
                "Campus Security phone number is not configured.\n" +
                "Please contact your university using its " +
                "officially published emergency number."
            );
        });
    }

});



/* =====================================
   FACULTY EMERGENCY ALERTS
===================================== */

document.addEventListener("DOMContentLoaded", function () {

    const searchInput =
        document.getElementById("facultyAlertSearch");

    const filterSelect =
        document.getElementById("facultyAlertFilter");

    const alertCards = Array.from(
        document.querySelectorAll(".faculty-alert-card")
    );

    const alertCount =
        document.getElementById("alertCount");

    const emptyMessage =
        document.getElementById("noFacultyAlerts");

    // Stop if this is not the emergency alerts page.
    if (!searchInput || !filterSelect) {
        return;
    }

    // Restore read states for this browser.
    const storageKey = "campusaid_faculty_read_alerts";

    let readIds = [];

    try {
        const saved = JSON.parse(
            localStorage.getItem(storageKey) || "[]"
        );

        if (Array.isArray(saved)) {
            readIds = saved;
        }
    } catch (error) {
        readIds = [];
    }

    function saveReadStates() {
        try {
            localStorage.setItem(
                storageKey,
                JSON.stringify(readIds)
            );
        } catch (error) {
            console.warn("Unable to save alert states.");
        }
    }

    function markCardRead(card) {
        const id = card.dataset.alertId;

        if (!readIds.includes(id)) {
            readIds.push(id);
            saveReadStates();
        }

        card.classList.add("is-read");

        const button = card.querySelector(".alert-action");

        if (button) {
            button.textContent = "Acknowledged";
            button.disabled = true;
        }

        updateAlertCount();
        filterAlerts();
    }

    function updateAlertCount() {
        const unread = alertCards.filter(card => {
            return !readIds.includes(card.dataset.alertId);
        }).length;

        if (alertCount) {
            alertCount.textContent = unread;
            alertCount.style.display =
                unread === 0 ? "none" : "inline";
        }
    }

    function filterAlerts() {
        const query =
            searchInput.value.trim().toLowerCase();

        const selectedFilter = filterSelect.value;

        let visibleCount = 0;

        alertCards.forEach(card => {
            const content =
                card.textContent.toLowerCase();

            const level = card.dataset.level;

            const isRead =
                readIds.includes(card.dataset.alertId);

            const matchesSearch =
                content.includes(query);

            const matchesFilter =
                selectedFilter === "all" ||
                selectedFilter === level ||
                (selectedFilter === "unread" && !isRead);

            const visible =
                matchesSearch && matchesFilter;

            card.style.display = visible ? "flex" : "none";

            if (visible) {
                visibleCount++;
            }
        });

        if (emptyMessage) {
            emptyMessage.hidden = visibleCount > 0;
        }
    }

    // Restore visual states.
    alertCards.forEach(card => {
        if (readIds.includes(card.dataset.alertId)) {
            card.classList.add("is-read");

            const button =
                card.querySelector(".alert-action");

            if (button) {
                button.textContent = "Acknowledged";
                button.disabled = true;
            }
        }

        const button =
            card.querySelector(".alert-action");

        if (button) {
            button.addEventListener("click", function () {
                markCardRead(card);
            });
        }
    });

    searchInput.addEventListener("input", filterAlerts);

    filterSelect.addEventListener("change", filterAlerts);

    updateAlertCount();
    filterAlerts();

});



/* =====================================
   FACULTY INCIDENT REPORT FORM
===================================== */

document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById(
        "facultyIncidentForm"
    );

    if (!form) return;

    const building = document.getElementById(
        "incidentBuilding"
    );

    const affected = document.getElementById(
        "affectedCount"
    );

    const description = document.getElementById(
        "incidentDescription"
    );

    const priority = document.getElementById(
        "emergencyOverride"
    );

    const notify = document.getElementById(
        "notifyAdministration"
    );

    const discardButton = document.getElementById(
        "discardFacultyDraft"
    );

    const message = document.getElementById(
        "facultyReportMessage"
    );

    const DRAFT_KEY = "campusaid_faculty_incident_draft";
    const REPORTS_KEY = "campusaid_faculty_reports";

    function getIncidentType() {
        return form.querySelector(
            'input[name="incidentType"]:checked'
        )?.value || "";
    }

    function showMessage(text, type) {
        message.textContent = text;
        message.className =
            "faculty-report-message " + type;
    }

    function getFormData() {
        return {
            incidentType: getIncidentType(),
            building: building.value.trim(),
            affectedCount: Number(affected.value),
            description: description.value.trim(),
            emergencyPriority: priority.checked,
            notifyAdministration: notify.checked
        };
    }

    // Restore draft if available.
    try {
        const savedDraft = JSON.parse(
            localStorage.getItem(DRAFT_KEY) || "null"
        );

        if (savedDraft) {
            building.value = savedDraft.building || "";

            affected.value =
                savedDraft.affectedCount ?? "";

            description.value =
                savedDraft.description || "";

            priority.checked =
                savedDraft.emergencyPriority ?? true;

            notify.checked =
                savedDraft.notifyAdministration ?? true;

            const radio = Array.from(
                form.querySelectorAll(
                    'input[name="incidentType"]'
                )
            ).find(input =>
                input.value === savedDraft.incidentType
            );

            if (radio) radio.checked = true;
        }
    } catch (error) {
        console.warn("Unable to restore draft.");
    }

    // Automatically save draft while editing.
    form.addEventListener("input", function () {
        try {
            localStorage.setItem(
                DRAFT_KEY,
                JSON.stringify(getFormData())
            );
        } catch (error) {
            console.warn("Unable to save draft.");
        }
    });

    form.addEventListener("change", function () {
        try {
            localStorage.setItem(
                DRAFT_KEY,
                JSON.stringify(getFormData())
            );
        } catch (error) {
            console.warn("Unable to save draft.");
        }
    });

    // Discard draft.
    discardButton.addEventListener("click", function () {

        const confirmed = confirm(
            "Discard this incident report draft?"
        );

        if (!confirmed) return;

        form.reset();
        localStorage.removeItem(DRAFT_KEY);

        showMessage(
            "Draft discarded successfully.",
            "success"
        );
    });

    // Submit report locally.
    form.addEventListener("submit", function (event) {

        event.preventDefault();

        if (!form.reportValidity()) return;

        const data = getFormData();

        if (!data.incidentType ||
            !data.building ||
            !data.description ||
            !Number.isInteger(data.affectedCount) ||
            data.affectedCount < 0) {

            showMessage(
                "Please complete all required fields.",
                "error"
            );

            return;
        }

        let reports = [];

        try {
            const stored = JSON.parse(
                localStorage.getItem(REPORTS_KEY) || "[]"
            );

            if (Array.isArray(stored)) {
                reports = stored;
            }
        } catch (error) {
            reports = [];
        }

        const report = {
            id: "FAC-" + Date.now(),
            ...data,
            dateFiled: new Date().toISOString(),
            status: "Submitted (Demo)",
            facultyId: "F-2840"
        };

        reports.unshift(report);

        try {
            localStorage.setItem(
                REPORTS_KEY,
                JSON.stringify(reports)
            );

            localStorage.removeItem(DRAFT_KEY);

            form.reset();

            showMessage(
                "Report " + report.id +
                " saved in this browser. No emergency " +
                "teams or administrators have been notified.",
                "success"
            );

        } catch (error) {
            showMessage(
                "Could not save report. Check browser storage.",
                "error"
            );
        }

    });

});



/* ======================================
   FACULTY REPORTS & AUDITING
====================================== */

document.addEventListener("DOMContentLoaded", function () {

    const tableBody = document.getElementById(
        "facultyReportsBody"
    );

    if (!tableBody) return;

    const filter = document.getElementById(
        "facultyReportFilter"
    );

    const exportButton = document.getElementById(
        "exportFacultyCSV"
    );

    const emptyMessage = document.getElementById(
        "facultyReportsEmpty"
    );

    const STORAGE_KEY = "campusaid_faculty_reports";

    // Demonstration records matching the design.
    const demoReports = [
        {
            id: "#8941",
            reporter: "Prof. R. Chen",
            type: "Medical / Valve Leak",
            location: "Sector B, Lab Room 402",
            status: "Dispatching",
            severity: "High",
            assignedTo: "Campus Medics"
        },
        {
            id: "#8938",
            reporter: "Dr. S. Jenkins",
            type: "Tech / Power Grid",
            location: "Sector D, Library Wing 4",
            status: "Investigating",
            severity: "Medium",
            assignedTo: "Grid Team 1"
        },
        {
            id: "#8912",
            reporter: "Prof. L. Anderson",
            type: "Facilities / Water",
            location: "Sector A, Annex Hallway",
            status: "Resolved",
            severity: "Low",
            assignedTo: "Plumbing Ops"
        }
    ];

    function loadReports() {
        let saved = [];

        try {
            const data = JSON.parse(
                localStorage.getItem(STORAGE_KEY) || "[]"
            );

            if (Array.isArray(data)) {
                saved = data;
            }
        } catch (error) {
            console.warn("Unable to load reports.");
        }

        const submittedReports = saved.map(report => ({
            id: report.id || "N/A",
            reporter: "Manab Roy",
            type: report.incidentType || "Other",
            location: report.building || "Not provided",
            status: report.status || "Submitted (Demo)",
            severity: report.emergencyPriority
                ? "High"
                : "Medium",
            assignedTo: "Not assigned"
        }));

        return [...submittedReports, ...demoReports];
    }

    function badgeClass(value) {
        const normalized = String(value).toLowerCase();

        if (normalized.includes("dispatch")) {
            return "dispatching";
        }

        if (normalized.includes("investigat")) {
            return "investigating";
        }

        if (normalized.includes("resolv")) {
            return "resolved";
        }

        if (normalized.includes("submit")) {
            return "submitted";
        }

        if (normalized === "high") return "high";
        if (normalized === "medium") return "medium";
        if (normalized === "low") return "low";

        return "submitted";
    }

    // Use textContent for user-entered data.
    function createCell(row, value) {
        const cell = document.createElement("td");
        cell.textContent = value;
        row.appendChild(cell);
        return cell;
    }

    function createBadgeCell(row, value, category) {
        const cell = document.createElement("td");
        const badge = document.createElement("span");

        badge.className =
            category + " " + badgeClass(value);

        badge.textContent = value;

        cell.appendChild(badge);
        row.appendChild(cell);
    }

    function getFilteredReports() {
        const selected = filter.value;
        const reports = loadReports();

        if (selected === "resolved") {
            return reports.filter(report =>
                report.status.toLowerCase() === "resolved"
            );
        }

        if (selected === "active") {
            return reports.filter(report =>
                report.status.toLowerCase() !== "resolved"
            );
        }

        return reports;
    }

    function renderReports() {
        const reports = getFilteredReports();

        tableBody.replaceChildren();

        emptyMessage.hidden = reports.length > 0;

        reports.forEach(report => {
            const row = document.createElement("tr");

            createCell(row, report.id);
            createCell(row, report.reporter);
            createCell(row, report.type);
            createCell(row, report.location);

            createBadgeCell(
                row,
                report.status,
                "incident-status"
            );

            createBadgeCell(
                row,
                report.severity,
                "incident-severity"
            );

            createCell(row, report.assignedTo);

            tableBody.appendChild(row);
        });
    }

    // FILTER
    filter.addEventListener("change", renderReports);

    // CSV EXPORT
    exportButton.addEventListener("click", function () {

        const reports = getFilteredReports();

        if (reports.length === 0) {
            alert("No reports available to export.");
            return;
        }

        const headers = [
            "ID",
            "Reporter",
            "Type",
            "Location",
            "Status",
            "Severity",
            "Assigned To"
        ];

        function escapeCSV(value) {
            let text = String(value ?? "");

            // Prevent spreadsheet formula injection.
            if (/^[\s]*[=+\-@\t\r]/.test(text)) {
                text = "'" + text;
            }

            return '"' +
                text.replace(/"/g, '""') +
                '"';
        }

        const rows = reports.map(report => [
            report.id,
            report.reporter,
            report.type,
            report.location,
            report.status,
            report.severity,
            report.assignedTo
        ]);

        const csv = [headers, ...rows]
            .map(row => row.map(escapeCSV).join(","))
            .join("\r\n");

        const blob = new Blob(
            ["\uFEFF" + csv],
            { type: "text/csv;charset=utf-8;" }
        );

        const url = URL.createObjectURL(blob);

        const link = document.createElement("a");
        link.href = url;
        link.download = "CampusAid_Faculty_Reports.csv";

        document.body.appendChild(link);
        link.click();
        link.remove();

        URL.revokeObjectURL(url);
    });

    renderReports();

});



/* ==========================================
   FACULTY RESOURCES FUNCTIONALITY
========================================== */

document.addEventListener("DOMContentLoaded", function () {

    const resourcePage = document.querySelector(
        ".faculty-resource-content"
    );

    if (!resourcePage) return;

    // Replace with verified official numbers.
    const emergencyContacts = {
        security: "",
        health: ""
    };

    const phoneLinks = document.querySelectorAll(
        "[data-resource-phone]"
    );

    phoneLinks.forEach(function (link) {

        const type = link.dataset.resourcePhone;
        const number = emergencyContacts[type];

        if (number) {
            link.textContent = "☎ " + number;
            link.href = "tel:" + number.replace(/[^\d+]/g, "");
        } else {
            link.textContent = "☎ Number not configured";
            link.removeAttribute("href");
            link.style.color = "#dc2626";
            link.style.cursor = "not-allowed";
        }

    });

    // MAP PREVIEW
    const mapImage = document.getElementById(
        "facultyCampusMap"
    );

    const mapFallback = document.getElementById(
        "facultyMapFallback"
    );

    const mapDownload = document.getElementById(
        "downloadFacultyMap"
    );

    const mapPath = "images/campus-map.jpg";

    function showMissingMap() {
        mapImage.hidden = true;
        mapImage.style.display = "none";
        mapFallback.hidden = false;
        mapDownload.disabled = true;
        mapDownload.textContent = "Map Not Available";
        mapDownload.style.opacity = "0.6";
        mapDownload.style.cursor = "not-allowed";
    }

    mapImage.addEventListener("error", showMissingMap);

    if (!mapImage.getAttribute("src") ||
        (mapImage.complete && mapImage.naturalWidth === 0)) {
        showMissingMap();
    }

    mapDownload.addEventListener("click", function () {

        if (!mapImage.naturalWidth) {
            alert("Official campus map has not been uploaded.");
            return;
        }

        const link = document.createElement("a");
        link.href = mapPath;
        link.download = "CampusAid_Campus_Map.jpg";

        document.body.appendChild(link);
        link.click();
        link.remove();

    });

});



/* ==========================================
   FACULTY PROFILE FUNCTIONALITY
========================================== */

document.addEventListener("DOMContentLoaded", function () {

    const profilePage = document.querySelector(
        ".faculty-profile-content"
    );

    if (!profilePage) return;

    const smsToggle = document.getElementById(
        "facultySmsToggle"
    );

    const emailToggle = document.getElementById(
        "facultyEmailToggle"
    );

    const preferenceMessage = document.getElementById(
        "facultyPreferenceMessage"
    );

    const logoutButton = document.getElementById(
        "facultyLogout"
    );

    // LOAD SAVED PREFERENCES

    const savedPreferences = localStorage.getItem(
        "campusAidFacultyPreferences"
    );

    if (savedPreferences) {
        try {
            const preferences = JSON.parse(savedPreferences);

            smsToggle.checked = preferences.sms !== false;
            emailToggle.checked = preferences.email !== false;

        } catch (error) {
            console.warn("Could not load faculty preferences.");
        }
    }

    // SAVE PREFERENCES

    function saveFacultyPreferences() {

        const preferences = {
            sms: smsToggle.checked,
            email: emailToggle.checked
        };

        localStorage.setItem(
            "campusAidFacultyPreferences",
            JSON.stringify(preferences)
        );

        preferenceMessage.textContent =
            "Notification preferences saved successfully.";

    }

    smsToggle.addEventListener(
        "change",
        saveFacultyPreferences
    );

    emailToggle.addEventListener(
        "change",
        saveFacultyPreferences
    );

    // LOGOUT

    logoutButton.addEventListener("click", function () {

        const confirmLogout = confirm(
            "Are you sure you want to log out?"
        );

        if (!confirmLogout) return;

        // Remove demo session values.
        sessionStorage.removeItem("campusAidFacultySession");
        sessionStorage.removeItem("campusAidUser");

        // Login page is one folder above faculty.
        window.location.href = "../login.aspx";

    });

});




/* ==========================================
   CAMPUSAID FACULTY LOGOUT
========================================== */

document.addEventListener("DOMContentLoaded", function () {

    const logoutButton = document.getElementById("facultyLogout");

    if (!logoutButton) return;

    logoutButton.addEventListener("click", function (event) {

        event.preventDefault();
        event.stopImmediatePropagation();

        const confirmed = confirm(
            "Are you sure you want to log out of the Faculty Portal?"
        );

        if (!confirmed) return;

        sessionStorage.removeItem("campusAidFacultySession");
        sessionStorage.removeItem("campusAidSession");
        sessionStorage.removeItem("campusAidAdminSession");
        sessionStorage.removeItem("campusAidUser");

        window.location.replace("../login.aspx");

    }, true);

});
