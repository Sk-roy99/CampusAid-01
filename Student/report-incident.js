
document.addEventListener("DOMContentLoaded", function () {

    const form = document.getElementById("incidentForm");

    const incidentType = document.getElementById("incidentType");
    const incidentLocation = document.getElementById("incidentLocation");
    const incidentDescription = document.getElementById("incidentDescription");
    const incidentEvidence = document.getElementById("incidentEvidence");
    const anonymousToggle = document.getElementById("anonymousToggle");

    const selectedFileName = document.getElementById("selectedFileName");
    const message = document.getElementById("incidentMessage");

    const MAX_FILE_SIZE = 25 * 1024 * 1024;

    const allowedTypes = [
        "image/jpeg",
        "image/png",
        "video/mp4"
    ];

    // LOAD USER PROFILE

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
        console.warn("Profile could not be loaded.", error);
    }

    // SHOW UPLOADED FILE NAME

    incidentEvidence.addEventListener("change", function () {

        message.textContent = "";

        const file = this.files[0];

        if (!file) {
            selectedFileName.textContent = "";
            return;
        }

        if (!allowedTypes.includes(file.type)) {
            alert("Only JPEG, PNG, and MP4 files are allowed.");
            this.value = "";
            selectedFileName.textContent = "";
            return;
        }

        if (file.size > MAX_FILE_SIZE) {
            alert("File size must not exceed 25MB.");
            this.value = "";
            selectedFileName.textContent = "";
            return;
        }

        selectedFileName.textContent = "Selected: " + file.name;
    });

    // FORM SUBMISSION

    form.addEventListener("submit", function (event) {

        event.preventDefault();

        message.textContent = "";

        if (!form.checkValidity()) {
            form.reportValidity();
            return;
        }

        const selectedSeverity = document.querySelector(
            'input[name="severity"]:checked'
        );

        if (!selectedSeverity) {
            message.style.color = "#dc2626";
            message.textContent = "Please select a severity level.";
            return;
        }

        const file = incidentEvidence.files[0];

        if (file && (
            !allowedTypes.includes(file.type) ||
            file.size > MAX_FILE_SIZE
        )) {
            message.style.color = "#dc2626";
            message.textContent = "Please select a valid evidence file.";
            return;
        }

        // Load existing demo reports
        let reports = [];

        try {
            const saved = JSON.parse(
                localStorage.getItem("campusAidReports") || "[]"
            );

            reports = Array.isArray(saved) ? saved : [];

        } catch (error) {
            reports = [];
        }

        const reportId =
            "CASE-" +
            Date.now().toString(36).toUpperCase() +
            "-" +
            Math.random().toString(36).slice(2, 6).toUpperCase();

        const report = {
            id: reportId,
            type: incidentType.value,
            severity: selectedSeverity.value,
            location: incidentLocation.value.trim(),
            description: incidentDescription.value.trim(),
            anonymous: anonymousToggle.checked,
            evidenceFileName: file ? file.name : null,
            evidenceFileSize: file ? file.size : null,
            date: new Date().toISOString(),
            status: "Submitted (Demo)"
        };

        reports.unshift(report);

        try {
            localStorage.setItem(
                "campusAidReports",
                JSON.stringify(reports)
            );

            message.style.color = "#16a34a";
            message.textContent =
                "Demo report saved successfully. Case ID: " +
                reportId;

            form.reset();
            selectedFileName.textContent = "";

            setTimeout(function () {
                window.location.href = "my-reports.aspx";
            }, 1200);

        } catch (error) {
            message.style.color = "#dc2626";
            message.textContent =
                "Could not save the report. Check browser storage.";
        }
    });

});
