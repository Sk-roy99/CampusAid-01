
document.addEventListener("DOMContentLoaded", function () {

    const PROFILE_KEY = "campusAidProfile";
    const CONTACTS_KEY = "campusAidEmergencyContacts";
    const PREFERENCES_KEY = "campusAidPreferences";

    // INITIAL DEMO PROFILE
    const defaultProfile = {
        name: "Bokul Bormon",
        studentId: "2024-8941",
        department: "Computer Science",
        email: "student@university.edu",
        phone: "",
        photo: ""
    };

    const defaultContacts = [
        {
            id: "demo-contact-1",
            name: "Jiten Bormon",
            phone: "+8801788280137",
            priority: "Primary Contact"
        },
        {
            id: "demo-contact-2",
            name: "Minu Rani",
            phone: "+8801788280137",
            priority: "Secondary Contact"
        }
    ];

    // LOAD AND SAVE HELPERS

    function loadJSON(key, fallback) {
        try {
            const value = localStorage.getItem(key);
            return value ? JSON.parse(value) : fallback;
        } catch (error) {
            console.warn("Could not load:", key, error);
            return fallback;
        }
    }

    function saveJSON(key, value) {
        try {
            localStorage.setItem(key, JSON.stringify(value));
            return true;
        } catch (error) {
            alert("Unable to save data. Browser storage may be full.");
            return false;
        }
    }

    let profile = {
        ...defaultProfile,
        ...loadJSON(PROFILE_KEY, {})
    };

    let contacts = loadJSON(CONTACTS_KEY, defaultContacts);

    if (!Array.isArray(contacts)) {
        contacts = [...defaultContacts];
    }

    let preferences = {
        sms: true,
        push: true,
        voice: true,
        ...loadJSON(PREFERENCES_KEY, {})
    };

    // PROFILE ELEMENTS

    const profileName = document.getElementById("profileName");
    const profileId = document.getElementById("profileId");
    const profileDepartment = document.getElementById("profileDepartment");
    const profileEmail = document.getElementById("profileEmail");
    const profilePhone = document.getElementById("profilePhone");

    const sidebarUserName = document.getElementById("sidebarUserName");
    const sidebarUserId = document.getElementById("sidebarUserId");

    const profilePhoto = document.getElementById("profilePhoto");
    const photoPlaceholder = document.getElementById("photoPlaceholder");

    // RENDER PROFILE

    function renderProfile() {
        profileName.textContent = profile.name;
        profileId.textContent = profile.studentId;
        profileDepartment.textContent = profile.department;
        profileEmail.textContent = profile.email || "Not provided";
        profilePhone.textContent = profile.phone || "Not provided";

        sidebarUserName.textContent = profile.name;
        sidebarUserId.textContent = "ID: " + profile.studentId;

        if (profile.photo) {
            profilePhoto.src = profile.photo;
            profilePhoto.hidden = false;
            photoPlaceholder.hidden = true;
        } else {
            profilePhoto.hidden = true;
            photoPlaceholder.hidden = false;
        }
    }

    // EDIT PROFILE

    const editModal = document.getElementById("editProfileModal");
    const editForm = document.getElementById("editProfileForm");

    document.getElementById("editProfileBtn")
        .addEventListener("click", function () {

            document.getElementById("editName").value =
                profile.name;

            document.getElementById("editStudentId").value =
                profile.studentId;

            document.getElementById("editDepartment").value =
                profile.department;

            document.getElementById("editEmail").value =
                profile.email;

            document.getElementById("editPhone").value =
                profile.phone;

            document.getElementById("editPhoto").value = "";

            editModal.showModal();
        });

    document.getElementById("cancelEditBtn")
        .addEventListener("click", function () {
            editModal.close();
        });

    editForm.addEventListener("submit", async function (event) {
        event.preventDefault();

        const updated = {
            ...profile,
            name: document.getElementById("editName").value.trim(),
            studentId: document.getElementById("editStudentId").value.trim(),
            department: document.getElementById("editDepartment").value.trim(),
            email: document.getElementById("editEmail").value.trim(),
            phone: document.getElementById("editPhone").value.trim()
        };

        const file = document.getElementById("editPhoto").files[0];

        if (file) {
            if (file.size > 1024 * 1024) {
                alert("Please choose an image smaller than 1 MB.");
                return;
            }

            try {
                updated.photo = await new Promise((resolve, reject) => {
                    const reader = new FileReader();

                    reader.onload = () => resolve(reader.result);
                    reader.onerror = reject;
                    reader.readAsDataURL(file);
                });
            } catch (error) {
                alert("Unable to read the selected image.");
                return;
            }
        }

        if (saveJSON(PROFILE_KEY, updated)) {
            profile = updated;
            renderProfile();
            editModal.close();
        }
    });

    // EMERGENCY CONTACTS

    const contactsList = document.getElementById("emergencyContactsList");
    const contactModal = document.getElementById("contactModal");
    const contactForm = document.getElementById("contactForm");

    function renderContacts() {
        contactsList.replaceChildren();

        if (contacts.length === 0) {
            const empty = document.createElement("p");
            empty.textContent = "No emergency contacts added yet.";
            contactsList.appendChild(empty);
            return;
        }

        contacts.forEach(contact => {

            const card = document.createElement("div");
            card.className = "emergency-contact-item";

            const name = document.createElement("strong");
            name.textContent = contact.name;

            const phone = document.createElement("p");
            phone.textContent = contact.phone;

            const priority = document.createElement("small");
            priority.textContent = "Priority: " + contact.priority;

            const actions = document.createElement("div");
            actions.className = "contact-actions";

            const editButton = document.createElement("button");
            editButton.type = "button";
            editButton.textContent = "Edit";

            editButton.addEventListener("click", function () {
                openContactEditor(contact.id);
            });

            const deleteButton = document.createElement("button");
            deleteButton.type = "button";
            deleteButton.textContent = "Delete";
            deleteButton.className = "delete-contact";

            deleteButton.addEventListener("click", function () {
                if (!confirm("Delete this emergency contact?")) {
                    return;
                }

                const updatedContacts = contacts.filter(
                    item => item.id !== contact.id
                );

                if (saveJSON(CONTACTS_KEY, updatedContacts)) {
                    contacts = updatedContacts;
                    renderContacts();
                }
            });

            actions.append(editButton, deleteButton);
            card.append(name, phone, priority, actions);

            contactsList.appendChild(card);
        });
    }

    function openContactEditor(id = "") {

        contactForm.reset();

        document.getElementById("contactEditId").value = id;

        const existing = contacts.find(item => item.id === id);

        document.getElementById("contactModalTitle").textContent =
            existing ? "Edit Emergency Contact" : "Add Emergency Contact";

        if (existing) {
            document.getElementById("contactName").value = existing.name;
            document.getElementById("contactPhone").value = existing.phone;
            document.getElementById("contactPriority").value =
                existing.priority;
        }

        contactModal.showModal();
    }

    document.getElementById("addContactBtn")
        .addEventListener("click", function () {
            openContactEditor();
        });

    document.getElementById("cancelContactBtn")
        .addEventListener("click", function () {
            contactModal.close();
        });

    contactForm.addEventListener("submit", function (event) {
        event.preventDefault();

        const id = document.getElementById("contactEditId").value;

        const newContact = {
            id: id || (
                window.crypto && crypto.randomUUID
                    ? crypto.randomUUID()
                    : String(Date.now())
            ),
            name: document.getElementById("contactName").value.trim(),
            phone: document.getElementById("contactPhone").value.trim(),
            priority: document.getElementById("contactPriority").value
        };

        let updatedContacts;

        if (id) {
            updatedContacts = contacts.map(contact =>
                contact.id === id ? newContact : contact
            );
        } else {
            updatedContacts = [...contacts, newContact];
        }

        if (saveJSON(CONTACTS_KEY, updatedContacts)) {
            contacts = updatedContacts;
            renderContacts();
            contactModal.close();
        }
    });

    // NOTIFICATION PREFERENCES

    const toggles = {
        sms: document.getElementById("smsToggle"),
        push: document.getElementById("pushToggle"),
        voice: document.getElementById("voiceToggle")
    };

    Object.keys(toggles).forEach(key => {

        toggles[key].checked = Boolean(preferences[key]);

        toggles[key].addEventListener("change", function () {

            const updated = {
                ...preferences,
                [key]: toggles[key].checked
            };

            if (saveJSON(PREFERENCES_KEY, updated)) {
                preferences = updated;
            } else {
                toggles[key].checked = Boolean(preferences[key]);
            }
        });
    });

    // LOG OUT
    // Frontend navigation only; no server session exists yet.

    document.getElementById("logoutBtn")
        .addEventListener("click", function () {

            if (confirm("Do you want to log out?")) {
                sessionStorage.removeItem("campusAidSession");
                window.location.href = "../login.aspx";
            }
        });

    // INITIAL DISPLAY

    renderProfile();
    renderContacts();

});




/* ==========================================
   CAMPUSAID STUDENT LOGOUT
========================================== */

document.addEventListener("DOMContentLoaded", function () {

    const logoutButton = document.getElementById("logoutBtn");

    if (!logoutButton) return;

    logoutButton.addEventListener("click", function (event) {

        event.preventDefault();
        event.stopImmediatePropagation();

        const confirmed = confirm(
            "Are you sure you want to log out of the Student Portal?"
        );

        if (!confirmed) return;

        sessionStorage.removeItem("campusAidSession");
        sessionStorage.removeItem("campusAidFacultySession");
        sessionStorage.removeItem("campusAidAdminSession");
        sessionStorage.removeItem("campusAidUser");

        window.location.replace("../login.aspx");

    }, true);

});
