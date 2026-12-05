
document.addEventListener("DOMContentLoaded", () => {
  if (window.lucide) {
    lucide.createIcons();
  }

  const sendAlertButton = document.getElementById("sendAlert");

  if (sendAlertButton) {
    sendAlertButton.addEventListener("click", () => {
      window.location.href = "alerts.aspx";
    });
  }
});





/* ==========================================
   ADMIN - INCIDENT REPORT MANAGEMENT
   ========================================== */

function initializeAdminReports() {
  const page = document.querySelector(
    ".admin-reports-page"
  );

  if (!page) return;

  const STORAGE_KEY = "campusaid_admin_reports_v1";

  const sampleReports = [
    {
      id: "#1024",
      reporter: "Bokul Bormon",
      role: "Student",
      type: "Medical",
      location: "Science Lab B, Rm 302",
      date: "2026-10-24T09:40:00",
      status: "Dispatched",
      severity: "Critical",
      assigned: "Sgt. Miller (EMT-2)"
    },
    {
      id: "#1023",
      reporter: "Manab Roy",
      role: "Faculty",
      type: "Facility",
      location: "Library Basement",
      date: "2026-10-24T08:15:00",
      status: "Investigating",
      severity: "Warning",
      assigned: "Officer Davis"
    },
    {
      id: "#1022",
      reporter: "Nandan Kumar",
      role: "Student",
      type: "Security",
      location: "West Parking Lot",
      date: "2026-10-23T23:10:00",
      status: "Resolved",
      severity: "Routine",
      assigned: "Officer Martinez"
    }
  ];

  let reports;

  try {
    const saved = JSON.parse(
      localStorage.getItem(STORAGE_KEY)
    );
    reports = Array.isArray(saved)
      ? saved
      : sampleReports;
  } catch {
    reports = sampleReports;
  }

  const selectedIds = new Set();
  let currentPage = 1;
  const pageSize = 5;

  const tbody = page.querySelector(
    "#adminReportsTableBody"
  );
  const dateFilter = page.querySelector(
    "#adminReportDateFilter"
  );
  const typeFilter = page.querySelector(
    "#adminReportTypeFilter"
  );
  const statusFilter = page.querySelector(
    "#adminReportStatusFilter"
  );
  const severityFilter = page.querySelector(
    "#adminReportSeverityFilter"
  );
  const roleFilter = page.querySelector(
    "#adminReportRoleFilter"
  );

  const selectedLabel = page.querySelector(
    "#adminReportsSelected"
  );
  const showingLabel = page.querySelector(
    "#adminReportsShowing"
  );

  const previousBtn = page.querySelector(
    "#adminReportsPrevious"
  );
  const nextBtn = page.querySelector(
    "#adminReportsNext"
  );

  const assignBtn = page.querySelector(
    "#adminReportsAssign"
  );
  const statusBtn = page.querySelector(
    "#adminReportsChangeStatus"
  );
  const exportBtn = page.querySelector(
    "#adminReportsExport"
  );
  const selectAll = page.querySelector(
    "#adminReportsSelectAll"
  );

  if (!tbody) return;

  function saveReports() {
    localStorage.setItem(
      STORAGE_KEY,
      JSON.stringify(reports)
    );
  }

  function escapeHTML(value) {
    return String(value ?? "").replace(
      /[&<>"']/g,
      character => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
      })[character]
    );
  }

  function formatDate(value) {
    const date = new Date(value);

    if (Number.isNaN(date.getTime())) {
      return value;
    }

    return date.toLocaleString("en-US", {
      month: "short",
      day: "numeric",
      hour: "2-digit",
      minute: "2-digit",
      hour12: false
    });
  }

  function getFilteredReports() {
    return reports.filter(report => {
      if (
        typeFilter?.value &&
        typeFilter.value !== "all" &&
        report.type !== typeFilter.value
      ) return false;

      if (
        statusFilter?.value &&
        statusFilter.value !== "all" &&
        report.status !== statusFilter.value
      ) return false;

      if (
        severityFilter?.value &&
        severityFilter.value !== "all" &&
        report.severity !== severityFilter.value
      ) return false;

      if (
        roleFilter?.value &&
        roleFilter.value !== "all" &&
        report.role !== roleFilter.value
      ) return false;

      if (
        dateFilter?.value &&
        dateFilter.value !== "all"
      ) {
        const days = Number(dateFilter.value);
        const date = new Date(report.date);
        const cutoff = new Date();

        cutoff.setDate(cutoff.getDate() - days);

        if (date < cutoff) return false;
      }

      return true;
    });
  }

  function renderReports() {
    const filtered = getFilteredReports();
    const totalPages = Math.max(
      1,
      Math.ceil(filtered.length / pageSize)
    );

    currentPage = Math.min(
      currentPage,
      totalPages
    );

    const start = (currentPage - 1) * pageSize;
    const visible = filtered.slice(
      start,
      start + pageSize
    );

    tbody.innerHTML = visible.map(report => `
      <tr>
        <td>
          <input
            type="checkbox"
            class="admin-report-checkbox"
            data-id="${escapeHTML(report.id)}"
            ${selectedIds.has(report.id) ? "checked" : ""}
            aria-label="Select report ${escapeHTML(report.id)}"
          >
        </td>
        <td>${escapeHTML(report.id)}</td>
        <td>${escapeHTML(report.reporter)}</td>
        <td>${escapeHTML(report.role)}</td>
        <td>${escapeHTML(report.type)}</td>
        <td>${escapeHTML(report.location)}</td>
        <td>${escapeHTML(formatDate(report.date))}</td>
        <td>
          <span class="admin-report-badge ${escapeHTML(report.status.toLowerCase())}">
            ${escapeHTML(report.status.toUpperCase())}
          </span>
        </td>
        <td>
          <span class="admin-report-badge ${escapeHTML(report.severity.toLowerCase())}">
            ${escapeHTML(report.severity.toUpperCase())}
          </span>
        </td>
        <td>${escapeHTML(report.assigned)}</td>
      </tr>
    `).join("");

    if (!visible.length) {
      tbody.innerHTML = `
        <tr>
          <td colspan="10" style="text-align:center">
            No matching reports found.
          </td>
        </tr>
      `;
    }

    if (selectedLabel) {
      selectedLabel.textContent =
        `Selected: ${selectedIds.size} of ${filtered.length} Reports`;
    }

    if (showingLabel) {
      showingLabel.textContent = filtered.length
        ? `Showing ${start + 1}-${Math.min(
            start + pageSize,
            filtered.length
          )} of ${filtered.length} Reports`
        : "Showing 0 Reports";
    }

    if (previousBtn) {
      previousBtn.disabled = currentPage === 1;
    }

    if (nextBtn) {
      nextBtn.disabled = currentPage >= totalPages;
    }

    if (selectAll) {
      selectAll.checked =
        visible.length > 0 &&
        visible.every(r => selectedIds.has(r.id));
    }
  }

  function updateFilters() {
    currentPage = 1;
    selectedIds.clear();
    renderReports();
  }

  [
    dateFilter,
    typeFilter,
    statusFilter,
    severityFilter,
    roleFilter
  ].forEach(filter => {
    filter?.addEventListener(
      "change",
      updateFilters
    );
  });

  tbody.addEventListener("change", event => {
    const checkbox = event.target.closest(
      ".admin-report-checkbox"
    );

    if (!checkbox) return;

    if (checkbox.checked) {
      selectedIds.add(checkbox.dataset.id);
    } else {
      selectedIds.delete(checkbox.dataset.id);
    }

    renderReports();
  });

  selectAll?.addEventListener("change", event => {
    const filtered = getFilteredReports();
    const start = (currentPage - 1) * pageSize;
    const visible = filtered.slice(
      start,
      start + pageSize
    );

    visible.forEach(report => {
      if (event.target.checked) {
        selectedIds.add(report.id);
      } else {
        selectedIds.delete(report.id);
      }
    });

    renderReports();
  });

  previousBtn?.addEventListener("click", () => {
    if (currentPage > 1) {
      currentPage--;
      renderReports();
    }
  });

  nextBtn?.addEventListener("click", () => {
    const totalPages = Math.ceil(
      getFilteredReports().length / pageSize
    );

    if (currentPage < totalPages) {
      currentPage++;
      renderReports();
    }
  });

  assignBtn?.addEventListener("click", () => {
    if (!selectedIds.size) {
      alert("Please select a report first.");
      return;
    }

    const officer = prompt(
      "Enter the officer or team name:"
    );

    if (!officer?.trim()) return;

    reports.forEach(report => {
      if (selectedIds.has(report.id)) {
        report.assigned = officer.trim();
      }
    });

    saveReports();
    renderReports();
  });

  statusBtn?.addEventListener("click", () => {
    if (!selectedIds.size) {
      alert("Please select a report first.");
      return;
    }

    const status = prompt(
      "Enter status: Pending, Investigating, Dispatched, or Resolved"
    );

    const allowed = [
      "Pending",
      "Investigating",
      "Dispatched",
      "Resolved"
    ];

    const match = allowed.find(
      item => item.toLowerCase() ===
        status?.trim().toLowerCase()
    );

    if (!match) {
      if (status !== null) {
        alert("Invalid status.");
      }
      return;
    }

    reports.forEach(report => {
      if (selectedIds.has(report.id)) {
        report.status = match;
      }
    });

    saveReports();
    renderReports();
  });

  exportBtn?.addEventListener("click", () => {
    const filtered = getFilteredReports();

    const selected = filtered.filter(
      report => selectedIds.has(report.id)
    );

    const data = selected.length
      ? selected
      : filtered;

    const columns = [
      "id",
      "reporter",
      "role",
      "type",
      "location",
      "date",
      "status",
      "severity",
      "assigned"
    ];

    const csv = [
      columns.join(","),
      ...data.map(report =>
        columns.map(column => {
          const value = String(
            report[column] ?? ""
          );

          // Prevent spreadsheet formula injection.
          const safeValue = /^[=+\-@\t\r]/.test(value)
            ? "'" + value
            : value;

          return `"${safeValue.replace(
            /"/g,
            '""'
          )}"`;
        }).join(",")
      )
    ].join("\r\n");

    const blob = new Blob([csv], {
      type: "text/csv;charset=utf-8;"
    });

    const url = URL.createObjectURL(blob);
    const link = document.createElement("a");

    link.href = url;
    link.download = "campusaid_reports.csv";
    link.click();

    URL.revokeObjectURL(url);
  });

  renderReports();
}

if (document.readyState === "loading") {
  document.addEventListener(
    "DOMContentLoaded",
    initializeAdminReports
  );
} else {
  initializeAdminReports();
}




/* ==========================================
   ADMIN RESOURCES & PROTOCOLS
   ========================================== */

function initializeAdminResources() {
  const grid = document.getElementById("adminResourceGrid");
  const protocolBody = document.getElementById(
    "adminProtocolTableBody"
  );

  if (!grid || !protocolBody) return;

  const resourceKey = "campusaid_admin_resources_v1";
  const protocolKey = "campusaid_admin_protocols_v1";

  const defaultResources = [
    {
      id: 1,
      category: "Clinic",
      title: "Student Health Center",
      description:
        "Primary care, urgent medical attention, and on-duty dispatch.",
      extension: "2233"
    },
    {
      id: 2,
      category: "Security",
      title: "Campus Police Dispatch",
      description:
        "24/7 patrol response, escort services, threat management.",
      extension: "9111"
    },
    {
      id: 3,
      category: "Support",
      title: "Counseling & Wellness",
      description:
        "Mental health crises, stress support, and anonymous help files.",
      extension: "4455"
    }
  ];

  const defaultProtocols = [
    {
      id: 1,
      title: "Active Shooter Response",
      category: "Critical",
      updated: "Sep 12, 2024",
      format: "PDF (1.2MB)"
    },
    {
      id: 2,
      title: "Chemical / Hazard Spill",
      category: "Hazmat",
      updated: "Aug 30, 2024",
      format: "PDF (850KB)"
    }
  ];

  function loadData(key, fallback) {
    try {
      const saved = JSON.parse(localStorage.getItem(key));
      return Array.isArray(saved) ? saved : fallback;
    } catch {
      return fallback;
    }
  }

  let resources = loadData(resourceKey, defaultResources);
  let protocols = loadData(protocolKey, defaultProtocols);

  function saveResources() {
    localStorage.setItem(
      resourceKey,
      JSON.stringify(resources)
    );
  }

  function saveProtocols() {
    localStorage.setItem(
      protocolKey,
      JSON.stringify(protocols)
    );
  }

  function escapeHTML(value) {
    return String(value ?? "").replace(
      /[&<>"']/g,
      character => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
      })[character]
    );
  }

  function renderResources() {
    grid.innerHTML = resources.map(resource => {
      const category = String(resource.category).toLowerCase();

      return `
        <article class="admin-resource-card">

          <div class="admin-resource-card-top">
            <span class="admin-resource-tag ${escapeHTML(category)}">
              ${escapeHTML(resource.category.toUpperCase())}
            </span>

            <div class="admin-resource-card-actions">
              <button
                type="button"
                class="admin-resource-icon-btn"
                data-action="edit"
                data-id="${resource.id}"
                aria-label="Edit ${escapeHTML(resource.title)}"
                title="Edit resource">
                <i class="fa-regular fa-pen-to-square"></i>
              </button>

              <button
                type="button"
                class="admin-resource-icon-btn danger"
                data-action="delete"
                data-id="${resource.id}"
                aria-label="Delete ${escapeHTML(resource.title)}"
                title="Delete resource">
                <i class="fa-solid fa-triangle-exclamation"></i>
              </button>
            </div>
          </div>

          <h3>${escapeHTML(resource.title)}</h3>
          <p>${escapeHTML(resource.description)}</p>

          <span class="admin-resource-extension">
            EXT. ${escapeHTML(resource.extension)}
          </span>
        </article>
      `;
    }).join("");

    if (!resources.length) {
      grid.innerHTML = "<p>No resources available.</p>";
    }
  }

  function renderProtocols() {
    protocolBody.innerHTML = protocols.map(protocol => `
      <tr>
        <td>${escapeHTML(protocol.title)}</td>

        <td>
          <span class="admin-protocol-tag ${escapeHTML(
            protocol.category.toLowerCase()
          )}">
            ${escapeHTML(protocol.category.toUpperCase())}
          </span>
        </td>

        <td>${escapeHTML(protocol.updated)}</td>
        <td>${escapeHTML(protocol.format)}</td>

        <td>
          <button
            type="button"
            class="admin-resource-edit-btn"
            data-protocol-id="${protocol.id}">
            Edit
          </button>
        </td>
      </tr>
    `).join("");

    if (!protocols.length) {
      protocolBody.innerHTML =
        '<tr><td colspan="5">No protocols available.</td></tr>';
    }
  }

  // ADD RESOURCE
  document.getElementById("adminAddResourceBtn")
    ?.addEventListener("click", () => {

      const title = prompt("Enter resource name:");
      if (!title?.trim()) return;

      const description = prompt(
        "Enter resource description:"
      );
      if (description === null) return;

      const extension = prompt(
        "Enter contact extension:"
      );
      if (!extension?.trim()) return;

      const categoryInput = prompt(
        "Category: Clinic, Security, or Support",
        "Support"
      );
      if (categoryInput === null) return;

      const category = ["Clinic", "Security", "Support"]
        .find(item =>
          item.toLowerCase() === categoryInput.trim().toLowerCase()
        );

      if (!category) {
        alert("Choose Clinic, Security, or Support.");
        return;
      }

      resources.push({
        id: Date.now(),
        title: title.trim(),
        description: description.trim(),
        extension: extension.trim(),
        category
      });

      saveResources();
      renderResources();
    });

  // EDIT / DELETE RESOURCES
  grid.addEventListener("click", event => {
    const button = event.target.closest(
      "button[data-action]"
    );

    if (!button) return;

    const id = Number(button.dataset.id);
    const resource = resources.find(item => item.id === id);

    if (!resource) return;

    if (button.dataset.action === "delete") {
      if (!confirm(`Delete ${resource.title}?`)) return;

      resources = resources.filter(item => item.id !== id);
      saveResources();
      renderResources();
      return;
    }

    const title = prompt("Resource name:", resource.title);
    if (title === null || !title.trim()) return;

    const description = prompt(
      "Description:",
      resource.description
    );
    if (description === null) return;

    const extension = prompt(
      "Contact extension:",
      resource.extension
    );
    if (extension === null || !extension.trim()) return;

    resource.title = title.trim();
    resource.description = description.trim();
    resource.extension = extension.trim();

    saveResources();
    renderResources();
  });

  // EDIT PROTOCOL METADATA
  protocolBody.addEventListener("click", event => {
    const button = event.target.closest(
      "button[data-protocol-id]"
    );

    if (!button) return;

    const id = Number(button.dataset.protocolId);
    const protocol = protocols.find(item => item.id === id);

    if (!protocol) return;

    const title = prompt("Protocol title:", protocol.title);
    if (!title?.trim()) return;

    const category = prompt(
      "Category:",
      protocol.category
    );
    if (!category?.trim()) return;

    protocol.title = title.trim();
    protocol.category = category.trim();
    protocol.updated = new Date().toLocaleDateString(
      "en-US",
      { month: "short", day: "numeric", year: "numeric" }
    );

    saveProtocols();
    renderProtocols();
  });

  // UPLOAD PROTOCOL - DEMO METADATA ONLY
  const uploadButton = document.getElementById(
    "adminUploadProtocolBtn"
  );
  const fileInput = document.getElementById(
    "adminProtocolFileInput"
  );

  uploadButton?.addEventListener("click", () => {
    fileInput?.click();
  });

  fileInput?.addEventListener("change", () => {
    const file = fileInput.files?.[0];
    if (!file) return;

    if (
      file.type !== "application/pdf" ||
      file.size > 10 * 1024 * 1024
    ) {
      alert("Please choose a PDF smaller than 10MB.");
      fileInput.value = "";
      return;
    }

    const title = prompt(
      "Enter protocol title:",
      file.name.replace(/\.pdf$/i, "")
    );

    if (!title?.trim()) {
      fileInput.value = "";
      return;
    }

    const category = prompt(
      "Protocol category:",
      "Critical"
    );

    if (!category?.trim()) {
      fileInput.value = "";
      return;
    }

    protocols.push({
      id: Date.now(),
      title: title.trim(),
      category: category.trim(),
      updated: new Date().toLocaleDateString(
        "en-US",
        { month: "short", day: "numeric", year: "numeric" }
      ),
      format: `PDF (${(file.size / 1024 / 1024).toFixed(2)}MB)`
    });

    saveProtocols();
    renderProtocols();

    alert(
      "Protocol added to demo list. " +
      "The actual PDF was not uploaded or stored."
    );

    fileInput.value = "";
  });

  renderResources();
  renderProtocols();
}

if (document.readyState === "loading") {
  document.addEventListener(
    "DOMContentLoaded",
    initializeAdminResources
  );
} else {
  initializeAdminResources();
}




/* ========================================
   ADMIN USER REGISTRY
   ======================================== */

function initializeAdminUsers() {
  const tableBody = document.getElementById(
    "adminUsersTableBody"
  );

  if (!tableBody) return;

  const storageKey = "campusaid_admin_users_v1";

  const defaultUsers = [
    {
      id: "2024-8941",
      name: "Bokul Bormon",
      email: "sjenkins@university.edu",
      role: "Student",
      department: "Bio-Engineering",
      status: "Active",
      lastLogin: "Oct 24, 09:41"
    },
    {
      id: "F-2840",
      name: "Manab Roy",
      email: "rchen@university.edu",
      role: "Faculty",
      department: "Computer Science",
      status: "Active",
      lastLogin: "Oct 24, 08:04"
    },
    {
      id: "S-1024",
      name: "Sopnoo Roy",
      email: "mvance@university.edu",
      role: "Staff",
      department: "Campus Facilities",
      status: "Inactive",
      lastLogin: "Oct 19, 14:22"
    }
  ];

  let users;

  try {
    const stored = JSON.parse(localStorage.getItem(storageKey));
    users = Array.isArray(stored) ? stored : defaultUsers;
  } catch {
    users = defaultUsers;
  }

  const searchInput = document.getElementById(
    "adminUserSearch"
  );

  const roleFilter = document.getElementById(
    "adminUserRoleFilter"
  );

  const statusFilter = document.getElementById(
    "adminUserStatusFilter"
  );

  const departmentFilter = document.getElementById(
    "adminUserDepartmentFilter"
  );

  const modal = document.getElementById(
    "adminUserModal"
  );

  const form = document.getElementById(
    "adminAddUserForm"
  );

  function saveUsers() {
    localStorage.setItem(
      storageKey,
      JSON.stringify(users)
    );
  }

  function escapeHTML(value) {
    return String(value ?? "").replace(
      /[&<>"']/g,
      char => ({
        "&": "&amp;",
        "<": "&lt;",
        ">": "&gt;",
        '"': "&quot;",
        "'": "&#39;"
      })[char]
    );
  }

  function updateDepartments() {
    const previous = departmentFilter.value;

    const departments = [
      ...new Set(users.map(user => user.department))
    ].sort();

    departmentFilter.innerHTML =
      '<option value="All">Dept: All Departments</option>';

    departments.forEach(department => {
      const option = document.createElement("option");
      option.value = department;
      option.textContent = department;
      departmentFilter.appendChild(option);
    });

    if (
      [...departmentFilter.options].some(
        option => option.value === previous
      )
    ) {
      departmentFilter.value = previous;
    }
  }

  function renderUsers() {
    const query = searchInput.value.toLowerCase().trim();

    const filtered = users.filter(user => {
      const matchesSearch = [
        user.name,
        user.email,
        user.id
      ].some(value =>
        value.toLowerCase().includes(query)
      );

      const matchesRole =
        roleFilter.value === "All" ||
        user.role === roleFilter.value;

      const matchesStatus =
        statusFilter.value === "All" ||
        user.status === statusFilter.value;

      const matchesDepartment =
        departmentFilter.value === "All" ||
        user.department === departmentFilter.value;

      return matchesSearch &&
        matchesRole &&
        matchesStatus &&
        matchesDepartment;
    });

    tableBody.innerHTML = filtered.map(user => `
      <tr>
        <td>
          <div class="admin-users-name">
            <i class="fa-regular fa-circle-user admin-users-avatar"></i>
            <span>${escapeHTML(user.name)}</span>
          </div>
        </td>

        <td>${escapeHTML(user.email)}</td>
        <td>${escapeHTML(user.role)}</td>
        <td>${escapeHTML(user.department)}</td>

        <td>
          <span class="admin-users-status ${user.status.toLowerCase()}">
            ${escapeHTML(user.status.toUpperCase())}
          </span>
        </td>

        <td>${escapeHTML(user.lastLogin)}</td>

        <td>
          <button
            type="button"
            class="admin-users-action"
            data-user-id="${escapeHTML(user.id)}">
            ${user.status === "Active" ? "Deactivate" : "Activate"}
          </button>
        </td>
      </tr>
    `).join("");

    if (!filtered.length) {
      tableBody.innerHTML = `
        <tr>
          <td colspan="7" style="text-align:center;padding:30px">
            No matching users found.
          </td>
        </tr>
      `;
    }
  }

  // SEARCH AND FILTER
  searchInput.addEventListener("input", renderUsers);
  roleFilter.addEventListener("change", renderUsers);
  statusFilter.addEventListener("change", renderUsers);
  departmentFilter.addEventListener("change", renderUsers);

  // ACTIVATE / DEACTIVATE
  tableBody.addEventListener("click", event => {
    const button = event.target.closest(
      "button[data-user-id]"
    );

    if (!button) return;

    const user = users.find(
      item => item.id === button.dataset.userId
    );

    if (!user) return;

    const nextStatus =
      user.status === "Active" ? "Inactive" : "Active";

    if (!confirm(
      `Change ${user.name}'s status to ${nextStatus}?`
    )) return;

    user.status = nextStatus;

    saveUsers();
    renderUsers();
  });

  function openModal() {
    modal.hidden = false;
    document.getElementById("adminNewUserName").focus();
  }

  function closeModal() {
    modal.hidden = true;
    form.reset();
  }

  document.getElementById("adminAddUserBtn")
    .addEventListener("click", openModal);

  document.getElementById("adminCloseUserModal")
    .addEventListener("click", closeModal);

  document.getElementById("adminCancelUserBtn")
    .addEventListener("click", closeModal);

  modal.addEventListener("click", event => {
    if (event.target === modal) closeModal();
  });

  document.addEventListener("keydown", event => {
    if (event.key === "Escape" && !modal.hidden) {
      closeModal();
    }
  });

  // ADD USER
  form.addEventListener("submit", event => {
    event.preventDefault();

    const name = document.getElementById(
      "adminNewUserName"
    ).value.trim();

    const email = document.getElementById(
      "adminNewUserEmail"
    ).value.trim();

    const role = document.getElementById(
      "adminNewUserRole"
    ).value;

    const department = document.getElementById(
      "adminNewUserDepartment"
    ).value.trim();

    if (!name || !email || !department) return;

    if (users.some(user =>
      user.email.toLowerCase() === email.toLowerCase()
    )) {
      alert("A user with this email already exists.");
      return;
    }

    users.push({
      id: "USR-" + Date.now(),
      name,
      email,
      role,
      department,
      status: "Active",
      lastLogin: "Never"
    });

    saveUsers();
    updateDepartments();

    searchInput.value = "";
    roleFilter.value = "All";
    statusFilter.value = "All";
    departmentFilter.value = "All";

    renderUsers();
    closeModal();

    alert("Demo user added successfully.");
  });

  updateDepartments();
  renderUsers();
}

if (document.readyState === "loading") {
  document.addEventListener(
    "DOMContentLoaded",
    initializeAdminUsers
  );
} else {
  initializeAdminUsers();
}




/* ========================================
   ADMIN EMERGENCY ALERTS
   ======================================== */

function initializeAdminAlerts() {
  const tableBody = document.getElementById("caAlertTableBody");
  if (!tableBody) return;

  const key = "campusaid_admin_alerts_v1";

  const sampleAlerts = [
    {
      id: "A-1001",
      title: "Severe Weather Warning",
      severity: "Critical",
      audience: "All Campus",
      createdBy: "Admin Jenkins",
      date: "10m ago",
      message: "Severe weather warning for campus.",
      status: "Active"
    },
    {
      id: "A-1002",
      title: "Power Outage - Sector B",
      severity: "Warning",
      audience: "Sector B Users",
      createdBy: "Admin Jenkins",
      date: "1h ago",
      message: "Power outage affecting Sector B.",
      status: "Active"
    },
    {
      id: "A-1003",
      title: "Scheduled Fire Drill Info",
      severity: "Routine",
      audience: "Students & Staff",
      createdBy: "Chief Deputy",
      date: "Yesterday",
      message: "Scheduled campus fire drill.",
      status: "Active"
    },
    {
      id: "A-1004",
      title: "Water Line Maintenance",
      severity: "Routine",
      audience: "Faculty Only",
      createdBy: "Facilities Team",
      date: "2 days ago",
      message: "Scheduled water line maintenance.",
      status: "Inactive"
    }
  ];

  let alerts;

  try {
    const stored = JSON.parse(localStorage.getItem(key));
    alerts = Array.isArray(stored) ? stored : sampleAlerts;
  } catch {
    alerts = sampleAlerts;
  }

  const form = document.getElementById("caAlertForm");
  const feedback = document.getElementById("caAlertFeedback");
  const allCheckbox = document.getElementById("caAudienceAll");
  const specificCheckboxes = [
    ...document.querySelectorAll(".caAudienceSpecific")
  ];

  const modal = document.getElementById("caAlertEditModal");
  const editForm = document.getElementById("caAlertEditForm");
  let editingId = null;

  function saveAlerts() {
    localStorage.setItem(key, JSON.stringify(alerts));
  }

  function escapeHTML(value) {
    return String(value ?? "").replace(/[&<>"']/g, char => ({
      "&": "&amp;",
      "<": "&lt;",
      ">": "&gt;",
      '"': "&quot;",
      "'": "&#39;"
    })[char]);
  }

  function getAudience() {
    if (allCheckbox.checked) return "All Campus";

    return specificCheckboxes
      .filter(item => item.checked)
      .map(item => item.value)
      .join(", ");
  }

  function renderAlerts() {
    const activeCount = alerts.filter(
      item => item.status === "Active"
    ).length;

    document.getElementById("caActiveAlertCount")
      .textContent = `${activeCount} ACTIVE`;

    document.getElementById("caNavAlertCount")
      .textContent = activeCount;

    tableBody.innerHTML = alerts.map(alert => {
      const level = alert.severity.toLowerCase();

      return `
        <tr>
          <td>${escapeHTML(alert.title)}</td>

          <td>
            <span class="ca-alert-level-badge ${level}">
              ${escapeHTML(
                alert.severity === "Routine"
                  ? "INFO"
                  : alert.severity.toUpperCase()
              )}
            </span>
          </td>

          <td>${escapeHTML(alert.audience)}</td>
          <td>${escapeHTML(alert.createdBy)}</td>
          <td>${escapeHTML(alert.date)}</td>

          <td>
            <span class="ca-alert-status-badge">
              ${escapeHTML(alert.status)}
            </span>
          </td>

          <td>
            <div class="ca-alert-row-actions">
              <button type="button"
                data-action="edit"
                data-id="${escapeHTML(alert.id)}">
                Edit
              </button>

              <button type="button"
                class="ca-alert-deactivate"
                data-action="toggle"
                data-id="${escapeHTML(alert.id)}">
                ${alert.status === "Active"
                  ? "Deactivate"
                  : "Activate"}
              </button>
            </div>
          </td>
        </tr>
      `;
    }).join("");
  }

  // Severity selection
  document.querySelectorAll(
    'input[name="caSeverity"]'
  ).forEach(input => {
    input.addEventListener("change", () => {
      document.querySelectorAll(
        ".ca-alert-severity"
      ).forEach(label => label.classList.remove("selected"));

      input.closest(".ca-alert-severity")
        .classList.add("selected");
    });
  });

  // Audience selection
  allCheckbox.addEventListener("change", () => {
    if (allCheckbox.checked) {
      specificCheckboxes.forEach(item => {
        item.checked = false;
      });
    }
  });

  specificCheckboxes.forEach(item => {
    item.addEventListener("change", () => {
      if (item.checked) allCheckbox.checked = false;
    });
  });

  function readForm() {
    const title = document.getElementById(
      "caAlertHeading"
    ).value.trim();

    const message = document.getElementById(
      "caAlertMessage"
    ).value.trim();

    const severity = document.querySelector(
      'input[name="caSeverity"]:checked'
    ).value;

    const audience = getAudience();

    if (!title || !message || !audience) {
      feedback.textContent =
        "Please enter a heading, message, and target audience.";
      return null;
    }

    return { title, message, severity, audience };
  }

  function resetForm() {
    form.reset();

    document.querySelectorAll(
      ".ca-alert-severity"
    ).forEach(label => {
      label.classList.remove("selected");
    });

    document.querySelector(
      ".ca-alert-severity.critical"
    ).classList.add("selected");

    document.getElementById("caSchedulePanel").hidden = true;
  }

  // Demo broadcast
  form.addEventListener("submit", event => {
    event.preventDefault();

    const data = readForm();
    if (!data) return;

    if (!confirm(
      "Save this broadcast to the local demo history? No real alert will be sent."
    )) return;

    alerts.unshift({
      id: "A-" + Date.now(),
      ...data,
      createdBy: "Sudarshan Bhul",
      date: new Date().toLocaleString(),
      status: "Active"
    });

    saveAlerts();
    renderAlerts();
    resetForm();

    feedback.textContent =
      "Demo broadcast saved. No real notifications were sent.";
  });

  // Scheduling
  const schedulePanel = document.getElementById(
    "caSchedulePanel"
  );

  document.getElementById("caScheduleBtn")
    .addEventListener("click", () => {
      schedulePanel.hidden = !schedulePanel.hidden;
    });

  document.getElementById("caConfirmSchedule")
    .addEventListener("click", () => {
      const data = readForm();
      if (!data) return;

      const dateValue = document.getElementById(
        "caScheduleDate"
      ).value;

      if (!dateValue || new Date(dateValue) <= new Date()) {
        feedback.textContent =
          "Please select a future date and time.";
        return;
      }

      alerts.unshift({
        id: "A-" + Date.now(),
        ...data,
        createdBy: "Sudarshan Bhul",
        date: new Date(dateValue).toLocaleString(),
        status: "Scheduled"
      });

      saveAlerts();
      renderAlerts();
      resetForm();

      feedback.textContent =
        "Scheduled alert saved in demo history. Automatic delivery is not enabled.";
    });

  // Edit / Activate / Deactivate
  tableBody.addEventListener("click", event => {
    const button = event.target.closest("button[data-action]");
    if (!button) return;

    const alert = alerts.find(
      item => item.id === button.dataset.id
    );

    if (!alert) return;

    if (button.dataset.action === "toggle") {
      const nextStatus =
        alert.status === "Active" ? "Inactive" : "Active";

      if (!confirm(
        `Change "${alert.title}" to ${nextStatus}?`
      )) return;

      alert.status = nextStatus;
      saveAlerts();
      renderAlerts();
    }

    if (button.dataset.action === "edit") {
      editingId = alert.id;

      document.getElementById("caEditHeading").value =
        alert.title;

      document.getElementById("caEditMessage").value =
        alert.message;

      document.getElementById("caEditSeverity").value =
        alert.severity;

      modal.hidden = false;
    }
  });

  function closeEditModal() {
    modal.hidden = true;
    editingId = null;
  }

  document.getElementById("caEditCancel")
    .addEventListener("click", closeEditModal);

  modal.addEventListener("click", event => {
    if (event.target === modal) closeEditModal();
  });

  document.addEventListener("keydown", event => {
    if (event.key === "Escape" && !modal.hidden) {
      closeEditModal();
    }
  });

  editForm.addEventListener("submit", event => {
    event.preventDefault();

    const alert = alerts.find(
      item => item.id === editingId
    );

    if (!alert) return;

    alert.title = document.getElementById(
      "caEditHeading"
    ).value.trim();

    alert.message = document.getElementById(
      "caEditMessage"
    ).value.trim();

    alert.severity = document.getElementById(
      "caEditSeverity"
    ).value;

    if (!alert.title || !alert.message) return;

    saveAlerts();
    renderAlerts();
    closeEditModal();
  });

  renderAlerts();
}

if (document.readyState === "loading") {
  document.addEventListener(
    "DOMContentLoaded",
    initializeAdminAlerts
  );
} else {
  initializeAdminAlerts();
}




/* ==========================================
   ADMIN ANNOUNCEMENTS MANAGER
   ========================================== */

function initializeAdminAnnouncements() {
  const form = document.getElementById("caAnnouncementForm");
  if (!form) return;

  const storageKey = "campusaid_admin_announcements_v1";

  const sampleAnnouncements = [
    {
      id: "AN-1001",
      title: "Influenza Vaccine Clinic open",
      category: "Health & Wellness",
      audience: "All Campus",
      date: "Oct 24, 2026",
      status: "Published",
      content: "Campus influenza vaccination clinic is available."
    },
    {
      id: "AN-1002",
      title: "Winter Safety Protocol Briefing",
      category: "Campus Security",
      audience: "Faculty & Staff",
      date: "Oct 22, 2026",
      status: "Published",
      content: "Winter safety protocol briefing for university personnel."
    },
    {
      id: "AN-1003",
      title: "Building B Elevator Repairs",
      category: "Maintenance Updates",
      audience: "Students Only",
      date: "Oct 19, 2026",
      status: "Published",
      content: "Building B elevator maintenance updates."
    },
    {
      id: "AN-1004",
      title: "Counseling Support Hotlines",
      category: "Mental Health Support",
      audience: "All Campus",
      date: "Oct 15, 2026",
      status: "Draft",
      content: "Campus counseling support resources."
    },
    {
      id: "AN-1005",
      title: "Car Swimming Safety Guidelines",
      category: "Weather Preparedness",
      audience: "Staff Only",
      date: "Oct 10, 2026",
      status: "Archived",
      content: "Weather preparedness and safety guidelines."
    }
  ];

  let announcements;

  try {
    const stored = JSON.parse(localStorage.getItem(storageKey));
    announcements = Array.isArray(stored)
      ? stored
      : sampleAnnouncements;
  } catch {
    announcements = sampleAnnouncements;
  }

  const tbody = document.getElementById("caAnnTableBody");
  const feedback = document.getElementById("caAnnFeedback");
  const fileInput = document.getElementById("caAnnAttachment");
  const fileName = document.getElementById("caAnnFileName");
  const modal = document.getElementById("caAnnModal");
  const editForm = document.getElementById("caAnnEditForm");

  let editingId = null;

  function saveData() {
    localStorage.setItem(
      storageKey,
      JSON.stringify(announcements)
    );
  }

  function escapeHTML(value) {
    return String(value ?? "").replace(/[&<>"']/g, ch => ({
      "&": "&amp;",
      "<": "&lt;",
      ">": "&gt;",
      '"': "&quot;",
      "'": "&#39;"
    })[ch]);
  }

  function renderTable() {
    tbody.innerHTML = announcements.map(item => `
      <tr>
        <td>${escapeHTML(item.title)}</td>
        <td>${escapeHTML(item.category)}</td>
        <td>${escapeHTML(item.audience)}</td>
        <td>${escapeHTML(item.date)}</td>
        <td>
          <span class="ca-ann-status ${item.status.toLowerCase()}">
            ${escapeHTML(item.status)}
          </span>
        </td>
        <td>
          <div class="ca-ann-row-actions">
            <button type="button"
              data-action="edit"
              data-id="${escapeHTML(item.id)}">
              Edit
            </button>
            <button type="button"
              data-action="archive"
              data-id="${escapeHTML(item.id)}">
              ${item.status === "Archived" ? "Restore" : "Archive"}
            </button>
          </div>
        </td>
      </tr>
    `).join("");
  }

  // Attachment selection
  fileInput.addEventListener("change", () => {
    const file = fileInput.files[0];

    if (!file) {
      fileName.textContent = "PDF, PNG or JPG up to 5MB";
      return;
    }

    const allowedTypes = [
      "application/pdf",
      "image/png",
      "image/jpeg"
    ];

    if (!allowedTypes.includes(file.type) ||
        file.size > 5 * 1024 * 1024) {
      fileInput.value = "";
      fileName.textContent = "PDF, PNG or JPG up to 5MB";
      feedback.textContent =
        "Invalid file. Select PDF, PNG or JPG under 5MB.";
      return;
    }

    fileName.textContent = file.name;
  });

  function getFormData() {
    const title = document.getElementById(
      "caAnnTitle"
    ).value.trim();

    const category = document.getElementById(
      "caAnnCategory"
    ).value;

    const content = document.getElementById(
      "caAnnContent"
    ).value.trim();

    const audiences = [
      ...document.querySelectorAll(
        'input[name="caAnnAudience"]:checked'
      )
    ].map(item => item.value);

    if (!title || !content || audiences.length === 0) {
      feedback.textContent =
        "Please complete the title, content, and audience.";
      return null;
    }

    const audience = audiences.length === 3
      ? "All Campus"
      : audiences.length === 1
        ? `${audiences[0]} Only`
        : audiences.join(" & ");

    return {
      title,
      category,
      content,
      audience,
      attachmentName: fileInput.files[0]?.name || null
    };
  }

  function addAnnouncement(status) {
    const data = getFormData();
    if (!data) return;

    announcements.unshift({
      id: "AN-" + Date.now(),
      ...data,
      date: new Date().toLocaleDateString("en-US", {
        month: "short",
        day: "2-digit",
        year: "numeric"
      }),
      status
    });

    saveData();
    renderTable();
    form.reset();

    fileName.textContent = "PDF, PNG or JPG up to 5MB";
    feedback.textContent =
      status === "Published"
        ? "Announcement published in the local demo."
        : "Draft saved successfully.";
  }

  form.addEventListener("submit", event => {
    event.preventDefault();
    addAnnouncement("Published");
  });

  document.getElementById("caAnnSaveDraft")
    .addEventListener("click", () => {
      addAnnouncement("Draft");
    });

  // Table actions
  tbody.addEventListener("click", event => {
    const button = event.target.closest("button[data-action]");
    if (!button) return;

    const item = announcements.find(
      announcement => announcement.id === button.dataset.id
    );

    if (!item) return;

    if (button.dataset.action === "archive") {
      item.status = item.status === "Archived"
        ? "Published"
        : "Archived";

      saveData();
      renderTable();
    }

    if (button.dataset.action === "edit") {
      editingId = item.id;

      document.getElementById("caAnnEditTitle").value =
        item.title;

      document.getElementById("caAnnEditCategory").value =
        item.category;

      document.getElementById("caAnnEditContent").value =
        item.content;

      modal.hidden = false;
    }
  });

  function closeModal() {
    modal.hidden = true;
    editingId = null;
  }

  document.getElementById("caAnnCancelEdit")
    .addEventListener("click", closeModal);

  modal.addEventListener("click", event => {
    if (event.target === modal) closeModal();
  });

  document.addEventListener("keydown", event => {
    if (event.key === "Escape" && !modal.hidden) {
      closeModal();
    }
  });

  editForm.addEventListener("submit", event => {
    event.preventDefault();

    const item = announcements.find(
      announcement => announcement.id === editingId
    );

    if (!item) return;

    const title = document.getElementById(
      "caAnnEditTitle"
    ).value.trim();

    const content = document.getElementById(
      "caAnnEditContent"
    ).value.trim();

    if (!title || !content) return;

    item.title = title;
    item.content = content;
    item.category = document.getElementById(
      "caAnnEditCategory"
    ).value;

    saveData();
    renderTable();
    closeModal();
  });

  renderTable();
}

if (document.readyState === "loading") {
  document.addEventListener(
    "DOMContentLoaded",
    initializeAdminAnnouncements
  );
} else {
  initializeAdminAnnouncements();
}



/* ==========================================
   ADMIN SYSTEM CONFIGURATION SETTINGS
   ========================================== */

function initializeAdminSettings() {
  const form = document.getElementById("caSettingsGeneralForm");

  // Prevent execution on other admin pages
  if (!form) return;

  const storageKey = "campusaid_admin_settings_v1";
  const auditKey = "campusaid_admin_settings_audit_v1";

  const defaults = {
    appName: "CEARD Portal",
    university: "RK University , Rajkot Gujarat",
    contact: "Campus Safety Dispatch Main desk - Ext. 9111",
    sms: true,
    push: true,
    siren: false
  };

  const defaultLogs = [
    {
      title: "Admin Broad Alert Initiated",
      description: "Severe Weather warning sent to all.",
      time: "10 mins ago"
    },
    {
      title: "Siren Hook test executed",
      description: "Emergency dispatcher connection verified.",
      time: "1 hour ago"
    },
    {
      title: "User Credentials Modified",
      description: "Robert Chen assigned Faculty role.",
      time: "2 hours ago"
    },
    {
      title: "Database Config Updated",
      description: "SMS dispatcher rates updated.",
      time: "Yesterday"
    }
  ];

  function loadJSON(key, fallback) {
    try {
      const stored = JSON.parse(localStorage.getItem(key));
      return stored === null ? fallback : stored;
    } catch {
      return fallback;
    }
  }

  const savedSettings = {
    ...defaults,
    ...loadJSON(storageKey, {})
  };

  let auditLogs = loadJSON(auditKey, defaultLogs);

  const appName = document.getElementById("caSettingsAppName");
  const university = document.getElementById("caSettingsUniversity");
  const contact = document.getElementById("caSettingsContact");
  const sms = document.getElementById("caSettingsSms");
  const push = document.getElementById("caSettingsPush");
  const siren = document.getElementById("caSettingsSiren");
  const message = document.getElementById("caSettingsMessage");
  const auditContainer = document.getElementById("caSettingsAuditLogs");

  appName.value = savedSettings.appName;
  university.value = savedSettings.university;
  contact.value = savedSettings.contact;
  sms.checked = savedSettings.sms;
  push.checked = savedSettings.push;
  siren.checked = savedSettings.siren;

  function getSettings() {
    return {
      appName: appName.value.trim(),
      university: university.value.trim(),
      contact: contact.value.trim(),
      sms: sms.checked,
      push: push.checked,
      siren: siren.checked
    };
  }

  function saveSettings() {
    localStorage.setItem(
      storageKey,
      JSON.stringify(getSettings())
    );
  }

  function escapeHTML(value) {
    return String(value ?? "").replace(/[&<>"']/g, ch => ({
      "&": "&amp;",
      "<": "&lt;",
      ">": "&gt;",
      '"': "&quot;",
      "'": "&#39;"
    })[ch]);
  }

  function renderAuditLogs() {
    auditContainer.innerHTML = auditLogs.map(log => `
      <div class="ca-settings-audit-item">
        <div>
          <strong>${escapeHTML(log.title)}</strong>
          <p>${escapeHTML(log.description)}</p>
        </div>
        <time>${escapeHTML(log.time)}</time>
      </div>
    `).join("");
  }

  function addAuditLog(title, description) {
    auditLogs.unshift({
      title,
      description,
      time: new Date().toLocaleString("en-IN", {
        dateStyle: "medium",
        timeStyle: "short"
      })
    });

    auditLogs = auditLogs.slice(0, 20);

    localStorage.setItem(
      auditKey,
      JSON.stringify(auditLogs)
    );

    renderAuditLogs();
  }

  // Save general configuration
  form.addEventListener("submit", event => {
    event.preventDefault();

    if (!appName.value.trim() ||
        !university.value.trim() ||
        !contact.value.trim()) {
      message.textContent = "Please complete all configuration fields.";
      return;
    }

    saveSettings();

    addAuditLog(
      "General Configuration Updated",
      "Application and institution settings modified."
    );

    message.textContent =
      "Configuration saved successfully in this browser.";
  });

  // Notification toggle handlers
  const notificationRules = [
    {
      element: sms,
      label: "Instant Emergency SMS Alerts"
    },
    {
      element: push,
      label: "Automated Student Push Warnings"
    },
    {
      element: siren,
      label: "Siren & Voice Broadcast Sync"
    }
  ];

  notificationRules.forEach(rule => {
    rule.element.addEventListener("change", () => {
      saveSettings();

      const state = rule.element.checked
        ? "Enabled"
        : "Disabled";

      addAuditLog(
        "Notification Rule Updated",
        `${rule.label}: ${state}`
      );

      message.textContent =
        `${rule.label} ${state.toLowerCase()} in local settings.`;
    });
  });

  // Logout placeholder
  const logout = document.getElementById("caSettingsLogout");

  logout.addEventListener("click", event => {
    event.preventDefault();

    message.textContent =
      "Logout requires your authentication system to be connected.";
  });

  renderAuditLogs();
}

if (document.readyState === "loading") {
  document.addEventListener(
    "DOMContentLoaded",
    initializeAdminSettings
  );
} else {
  initializeAdminSettings();
}




/* ==========================================
   CAMPUSAID ADMIN LOGOUT
========================================== */

document.addEventListener("DOMContentLoaded", function () {

    const logoutButton = document.getElementById("caSettingsLogout");

    if (!logoutButton) return;

    logoutButton.addEventListener("click", function (event) {

        event.preventDefault();
        event.stopImmediatePropagation();

        const confirmed = confirm(
            "Are you sure you want to log out of the Admin Portal?"
        );

        if (!confirmed) return;

        sessionStorage.removeItem("campusAidAdminSession");
        sessionStorage.removeItem("campusAidFacultySession");
        sessionStorage.removeItem("campusAidSession");
        sessionStorage.removeItem("campusAidUser");

        window.location.replace("../login.aspx");

    }, true);

});
