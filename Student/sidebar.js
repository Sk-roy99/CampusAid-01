
(function () {

    // =====================================
    // SIDEBAR NAVIGATION
    // =====================================

    const pages = [
        {
            id: "home",
            name: "Home",
            file: "dashboard.aspx",
            icon: "⌂"
        },
        {
            id: "sos",
            name: "SOS",
            file: "sos.aspx",
            icon: "☎"
        },
        {
            id: "resources",
            name: "Resources",
            file: "resources.aspx",
            icon: "▣"
        },
        {
            id: "report",
            name: "Report Incident",
            file: "report-incident.aspx",
            icon: "⚠"
        },
        {
            id: "reports",
            name: "My Reports",
            file: "my-reports.aspx",
            icon: "▤"
        },
        {
            id: "alerts",
            name: "Alerts",
            file: "alerts.aspx",
            icon: "♧"
        },
        {
            id: "profile",
            name: "Profile",
            file: "profile.aspx",
            icon: "♙"
        }
    ];

    // =====================================
    // PAGE TITLES AND DESCRIPTIONS
    // =====================================

    const pageInfo = {

        home: {
            title: "Welcome back",
            description:
                "Stay informed and safe on campus today."
        },

        sos: {
            title: "SOS Emergency Assistance",
            description:
                "Tap the button below to test the emergency SOS interface."
        },

        resources: {
            title: "Campus Safety Directory",
            description:
                "Instant access to key emergency services, administrative clinics, and safety resources."
        },

        report: {
            title: "Report Security or Safety Incident",
            description:
                "File a campus safety incident report using the frontend demonstration."
        },

        reports: {
            title: "My Submitted Reports",
            description:
                "View and track your locally saved incident reports."
        },

        alerts: {
            title: "Campus Safety Alerts & Notifications",
            description:
                "View sample campus safety alerts and notifications."
        },

        profile: {
            title: "Student Profile & Emergency Contacts",
            description:
                "Update your profile, configure emergency contacts, and adjust notification preferences."
        }
    };

    // =====================================
    // DETECT CURRENT PAGE
    // =====================================

    const currentPage =
        document.body.dataset.page || "home";

    // =====================================
    // GENERATE SIDEBAR LINKS
    // =====================================

    const navHTML = pages.map(page => {

        const active =
            currentPage === page.id ? "active" : "";

        const currentAttribute =
            currentPage === page.id
                ? 'aria-current="page"'
                : "";

        const alertBadge =
            page.id === "alerts"
                ? '<span class="notification-count">3</span>'
                : "";

        return `
            <a href="${page.file}"
               class="nav-item ${active}"
               ${currentAttribute}>

                <span class="nav-icon">
                    ${page.icon}
                </span>

                <span>${page.name}</span>

                ${alertBadge}

            </a>
        `;

    }).join("");

    // =====================================
    // CREATE SIDEBAR
    // =====================================

    const sidebarRoot =
        document.getElementById("sidebar-root");

    if (sidebarRoot) {

        sidebarRoot.innerHTML = `

            <aside class="sidebar" id="sidebar">

                <a class="brand"
                   href="dashboard.aspx">

                    <span class="brand-icon">
                        ♜
                    </span>

                    <span>
                        <strong>CampusAid</strong>
                        <small>CAMPUS SAFETY</small>
                    </span>

                </a>

                <nav class="sidebar-nav"
                     aria-label="Main navigation">

                    ${navHTML}

                </nav>

                <div class="sidebar-footer">

                    <span class="avatar">
                        ◎
                    </span>

                    <span>
                        <strong id="sidebarUserName">
                            CampusAid User
                        </strong>

                        <small id="sidebarUserId">
                            ID: Demo Student
                        </small>
                    </span>

                </div>

            </aside>
        `;
    }

    // =====================================
    // CREATE PAGE HEADER
    // =====================================

    const headerRoot =
        document.getElementById("header-root");

    const currentInfo =
        pageInfo[currentPage] || pageInfo.home;

    if (headerRoot) {

        headerRoot.innerHTML = `

            <header class="topbar">

                <div class="header-left">

                    <button
                        id="menuToggle"
                        class="menu-toggle"
                        type="button"
                        aria-label="Open navigation"
                        aria-expanded="false">
                        ☰
                    </button>

                    <div>

                        <h1 id="pageHeading">
                            ${currentInfo.title}
                        </h1>

                        <p>
                            ${currentInfo.description}
                        </p>

                    </div>

                </div>

                <div class="header-right">

                    <span class="campus-status">

                        <span class="status-dot"></span>

                        DEMO STATUS: NORMAL

                    </span>

                    <span class="emergency-number">

                        ☎ EXT. 9111 (DEMO)

                    </span>

                </div>

            </header>
        `;
    }

})();
