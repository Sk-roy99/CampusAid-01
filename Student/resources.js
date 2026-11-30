
document.addEventListener("DOMContentLoaded", function () {

    // SEARCH RESOURCES

    const searchInput = document.getElementById("resourceSearch");
    const cards = document.querySelectorAll(".directory-card");
    const emptyMessage = document.getElementById("resourceEmpty");

    if (searchInput) {
        searchInput.addEventListener("input", function () {

            const query = searchInput.value.toLowerCase().trim();
            let visibleCount = 0;

            cards.forEach(card => {
                const matches = card.textContent
                    .toLowerCase()
                    .includes(query);

                card.hidden = !matches;

                if (matches) visibleCount++;
            });

            if (emptyMessage) {
                emptyMessage.hidden = visibleCount !== 0;
            }
        });
    }

    // CALL BUTTONS
    // Demonstration until verified numbers are available.

    document.querySelectorAll(".resource-call")
        .forEach(button => {
            button.addEventListener("click", function () {

                const service = this.dataset.service;

                alert(
                    service +
                    "\n\nNo verified phone number is configured." +
                    "\nPlease contact your university for the correct number."
                );
            });
        });

    // LOCATE BUTTONS
    // Demonstration until verified map coordinates are available.

    document.querySelectorAll(".resource-locate")
        .forEach(button => {
            button.addEventListener("click", function () {

                const location = this.dataset.location;

                alert(
                    "Sample campus location:\n\n" +
                    location +
                    "\n\nMap coordinates are not configured yet."
                );
            });
        });

    // LOAD SAVED PROFILE

    try {
        const profile = JSON.parse(
            localStorage.getItem("campusAidProfile") || "{}"
        );

        const userName = document.getElementById("sidebarUserName");
        const userId = document.getElementById("sidebarUserId");

        if (profile.name && userName) {
            userName.textContent = profile.name;
        }

        if (profile.studentId && userId) {
            userId.textContent = "ID: " + profile.studentId;
        }

    } catch (error) {
        console.warn("Unable to load profile:", error);
    }

});
