
document.addEventListener("DOMContentLoaded", function () {

    const alertsList = document.getElementById("alertsList");
    const emptyMessage = document.getElementById("alertsEmpty");
    const filterButtons = document.querySelectorAll(".alerts-filter");
    const sidebarCount = document.getElementById("sidebarAlertCount");

    const storageKey = "campusAidReadAlerts";
    let currentFilter = "all";

    // DEMO ALERTS - NOT LIVE CAMPUS NOTIFICATIONS

    const alerts = [
        {
            id: 1,
            type: "critical",
            title: "Severe Thunderstorm & Flash Flood Watch",
            description:
                "Flood watches are active for subterranean campus zones including Basement levels. Class delays could occur.",
            time: "Demo alert",
            source: "Campus Emergency Operations Center"
        },
        {
            id: 2,
            type: "warning",
            title: "Armed Intruder Drill Notification",
            description:
                "A mock defense protocol drill is scheduled for Section C Science Block. Do not be alarmed by mock sirens.",
            time: "Demo alert",
            source: "Campus Police Command Division"
        },
        {
            id: 3,
            type: "info",
            title: "Scheduled Maintenance: Library Power",
            description:
                "Backup power supply generators will kick in during a quick 10-minute panel transition. Expect light flickering.",
            time: "Jan 12, 2026, 09:00 AM",
            source: "Campus Services Wing Office"
        },
        {
            id: 4,
            type: "warning",
            title: "Campus Road Maintenance",
            description:
                "Maintenance work is scheduled near the main entrance. Please use alternate pathways.",
            time: "Demo alert",
            source: "Campus Maintenance Department"
        },
        {
            id: 5,
            type: "warning",
            title: "Safety Equipment Inspection",
            description:
                "Routine safety equipment inspections will be conducted in academic buildings.",
            time: "Demo alert",
            source: "Campus Safety Department"
        },
        {
            id: 6,
            type: "info",
            title: "Library Hours Update",
            description:
                "The library will follow revised operating hours during the examination period.",
            time: "Demo alert",
            source: "University Library"
        },
        {
            id: 7,
            type: "info",
            title: "Student Health Awareness Program",
            description:
                "A student health awareness session is planned at the campus health center.",
            time: "Demo alert",
            source: "Student Health Center"
        },
        {
            id: 8,
            type: "info",
            title: "Emergency Contact Information",
            description:
                "Students are encouraged to review their emergency contact information.",
            time: "Demo alert",
            source: "Student Affairs Office"
        },
        {
            id: 9,
            type: "info",
            title: "Campus Security Awareness",
            description:
                "Please keep your identification card with you while accessing campus facilities.",
            time: "Demo alert",
            source: "Campus Security Office"
        },
        {
            id: 10,
            type: "info",
            title: "Fire Safety Awareness Session",
            description:
                "A fire safety awareness session will demonstrate basic evacuation procedures.",
            time: "Demo alert",
            source: "Fire Safety Division"
        },
        {
            id: 11,
            type: "info",
            title: "Student Support Services",
            description:
                "Students may contact the student support office for general assistance.",
            time: "Demo alert",
            source: "Student Affairs Office"
        },
        {
            id: 12,
            type: "info",
            title: "Campus Safety Guidelines",
            description:
                "Review campus safety guidelines and familiarize yourself with emergency exits.",
            time: "Demo alert",
            source: "Campus Administration"
        }
    ];

    // READ STORAGE

    function getReadAlerts() {
        try {
            const saved = JSON.parse(
                localStorage.getItem(storageKey) || "[]"
            );

            return Array.isArray(saved) ? saved : [];
        } catch (error) {
            return [];
        }
    }

    let readAlerts = getReadAlerts();

    // SAVE ACKNOWLEDGEMENTS

    function acknowledgeAlert(id) {
        if (!readAlerts.includes(id)) {
            readAlerts.push(id);
            localStorage.setItem(
                storageKey,
                JSON.stringify(readAlerts)
            );
        }

        renderAlerts();
    }

    // UPDATE FILTER COUNTS

    function updateCounts() {
        document.getElementById("allCount").textContent =
            alerts.length;

        document.getElementById("criticalCount").textContent =
            alerts.filter(a => a.type === "critical").length;

        document.getElementById("warningCount").textContent =
            alerts.filter(a => a.type === "warning").length;

        document.getElementById("infoCount").textContent =
            alerts.filter(a => a.type === "info").length;
    }

    // UPDATE SIDEBAR UNREAD COUNT

    function updateSidebarCount() {
        const unread = alerts.filter(
            alert => !readAlerts.includes(alert.id)
        ).length;

        sidebarCount.textContent = unread;
        sidebarCount.hidden = unread === 0;
    }

    // CREATE ALERT CARDS

    function renderAlerts() {

        alertsList.replaceChildren();

        const filtered = alerts.filter(alert =>
            currentFilter === "all" ||
            alert.type === currentFilter
        );

        emptyMessage.hidden = filtered.length > 0;

        filtered.forEach(alert => {

            const isRead = readAlerts.includes(alert.id);

            const card = document.createElement("article");
            card.className = "alert-card";

            if (isRead) {
                card.classList.add("is-read");
            }

            const header = document.createElement("div");
            header.className = "alert-card-header";

            const titleGroup = document.createElement("div");
            titleGroup.className = "alert-title-group";

            const badge = document.createElement("span");
            badge.className = "alert-type type-" + alert.type;
            badge.textContent =
                alert.type === "info"
                    ? "INFO"
                    : alert.type.toUpperCase();

            const title = document.createElement("h3");
            title.textContent = alert.title;

            titleGroup.append(badge, title);

            const time = document.createElement("span");
            time.className = "alert-time";
            time.textContent = alert.time;

            header.append(titleGroup, time);

            const description = document.createElement("p");
            description.className = "alert-description";
            description.textContent = alert.description;

            const footer = document.createElement("div");
            footer.className = "alert-card-footer";

            const source = document.createElement("span");
            source.className = "alert-source";
            source.textContent = "♢  " + alert.source;

            const button = document.createElement("button");
            button.type = "button";
            button.className = "acknowledge-btn";
            button.textContent = isRead
                ? "✓ Acknowledged"
                : "Acknowledge Read";

            button.disabled = isRead;

            button.addEventListener("click", function () {
                acknowledgeAlert(alert.id);
            });

            footer.append(source, button);
            card.append(header, description, footer);

            alertsList.appendChild(card);
        });

        updateSidebarCount();
    }

    // FILTER BUTTONS

    filterButtons.forEach(button => {

        button.addEventListener("click", function () {

            currentFilter = button.dataset.filter;

            filterButtons.forEach(btn => {
                btn.classList.remove("active");
            });

            button.classList.add("active");

            renderAlerts();
        });
    });

    // LOAD PROFILE DATA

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
        console.warn("Profile data unavailable:", error);
    }

    updateCounts();
    renderAlerts();

});
