
document.addEventListener("DOMContentLoaded", function () {

    const tableBody = document.getElementById("reportsTableBody");
    const searchInput = document.getElementById("reportsSearch");
    const allCasesBtn = document.getElementById("allCasesBtn");
    const activeCasesBtn = document.getElementById("activeCasesBtn");
    const emptyMessage = document.getElementById("reportsEmpty");

    let currentFilter = "all";

    // SAMPLE REPORTS FOR THE FRONTEND DESIGN
    // These are explicitly demo records, not real cases.

    const demoReports = [
        {
            id: "CASE-9841",
            type: "Medical Assistance",
            date: "2026-01-12",
            severity: "CRITICAL",
            status: "Resolved"
        },
        {
            id: "CASE-9824",
            type: "Suspicious Activity",
            date: "2026-01-09",
            severity: "MEDIUM",
            status: "In Progress"
        },
        {
            id: "CASE-9799",
            type: "Facility Hazard (Outage)",
            date: "2026-01-04",
            severity: "MINOR",
            status: "Resolved"
        },
        {
            id: "CASE-9755",
            type: "Harassment Claim",
            date: "2025-12-18",
            severity: "CRITICAL",
            status: "Resolved"
        }
    ];

    // READ SAVED REPORTS

    function getSavedReports() {
        try {
            const saved = JSON.parse(
                localStorage.getItem("campusAidReports") || "[]"
            );

            return Array.isArray(saved) ? saved : [];

        } catch (error) {
            console.warn("Unable to read saved reports:", error);
            return [];
        }
    }

    // FORMAT DATE

    function formatDate(value) {
        const date = new Date(value);

        if (isNaN(date.getTime())) {
            return "Unknown";
        }

        return date.toLocaleDateString("en-US", {
            month: "short",
            day: "2-digit",
            year: "numeric"
        });
    }

    // SAFE BADGE CLASS

    function severityClass(value) {
        const severity = String(value || "").toUpperCase();

        if (severity === "CRITICAL") return "severity-critical";
        if (severity === "MEDIUM") return "severity-medium";

        return "severity-minor";
    }

    function statusClass(value) {
        const status = String(value || "").toLowerCase();

        if (status === "resolved") return "status-resolved";
        if (status === "in progress") return "status-active";

        return "status-submitted";
    }

    // CREATE TABLE CELLS SAFELY

    function createCell(text) {
        const td = document.createElement("td");
        td.textContent = String(text ?? "");
        return td;
    }

    function createBadgeCell(text, className) {
        const td = document.createElement("td");
        const badge = document.createElement("span");

        badge.className = "report-badge " + className;
        badge.textContent = String(text ?? "");

        td.appendChild(badge);
        return td;
    }

    // RENDER REPORTS

    function renderReports() {

        const savedReports = getSavedReports();

        // Saved reports appear first, followed by demo examples.
        const reports = [...savedReports, ...demoReports];

        const query = searchInput.value.toLowerCase().trim();

        const filtered = reports.filter(report => {

            const id = String(report.id || "");
            const type = String(report.type || "");
            const status = String(report.status || "");
            const severity = String(report.severity || "");

            const matchesSearch = [
                id, type, status, severity
            ].some(value => value.toLowerCase().includes(query));

            const matchesFilter =
                currentFilter === "all" ||
                status.toLowerCase() !== "resolved";

            return matchesSearch && matchesFilter;
        });

        tableBody.replaceChildren();

        filtered.forEach(report => {

            const row = document.createElement("tr");

            row.appendChild(createCell(report.id));
            row.appendChild(createCell(report.type));
            row.appendChild(createCell(formatDate(report.date)));

            row.appendChild(
                createBadgeCell(
                    report.severity,
                    severityClass(report.severity)
                )
            );

            row.appendChild(
                createBadgeCell(
                    report.status,
                    statusClass(report.status)
                )
            );

            tableBody.appendChild(row);
        });

        emptyMessage.hidden = filtered.length > 0;
    }

    // SEARCH

    searchInput.addEventListener("input", renderReports);

    // ALL CASES BUTTON

    allCasesBtn.addEventListener("click", function () {
        currentFilter = "all";

        allCasesBtn.classList.add("active");
        activeCasesBtn.classList.remove("active");

        renderReports();
    });

    // ACTIVE CASES BUTTON

    activeCasesBtn.addEventListener("click", function () {
        currentFilter = "active";

        activeCasesBtn.classList.add("active");
        allCasesBtn.classList.remove("active");

        renderReports();
    });

    // LOAD PROFILE

    try {
        const profile = JSON.parse(
            localStorage.getItem("campusAidProfile") || "{}"
        );

        if (profile.name) {
            document.getElementById("sidebarUserName").textContent =
                profile.name;
        }

        if (profile.studentId) {
            document.getElementById("sidebarUserId").textContent =
                "ID: " + profile.studentId;
        }

    } catch (error) {
        console.warn("Unable to load profile:", error);
    }

    renderReports();

});
