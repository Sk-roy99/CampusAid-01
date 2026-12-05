<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="resources.aspx.cs" Inherits="CampusAid.Admin.ResourcesPage" %>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Emergency Resources &amp; Protocols | CampusAid</title>
  <style>

* {
  box-sizing: border-box;
}

body {
  margin: 0;
  font-family: Arial, Helvetica, sans-serif;
  background: #f7f9fc;
  color: #111a2e;
  line-height: 1.5;
}

.app {
  display: flex;
  min-height: 100vh;
}

/* SIDEBAR */
.sidebar {
  width: 280px;
  flex-shrink: 0;
  min-height: 100vh;
  background: #10182b;
  color: white;
  padding: 25px 24px;
  display: flex;
  flex-direction: column;
}

.brand {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 10px 8px 50px;
}

.brand-icon {
  background: #e52227;
  width: 40px;
  height: 40px;
  border-radius: 9px;
  display: grid;
  place-items: center;
}

.brand-icon svg {
  width: 24px;
}

.brand h2 {
  margin: 0;
  font-size: 19px;
}

.brand small {
  display: block;
  margin-top: 4px;
  color: #9aaac1;
  font-size: 10px;
}

.navigation {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.nav-link {
  display: flex;
  align-items: center;
  gap: 14px;
  text-decoration: none;
  color: #a2b0c7;
  padding: 13px 16px;
  border-radius: 8px;
  font-size: 14px;
}

.nav-link svg {
  width: 20px;
  height: 20px;
}

.nav-link:hover,
.nav-link.active {
  background: #202c42;
  color: white;
}

.nav-link.active {
  font-weight: bold;
}

.nav-count {
  margin-left: auto;
  background: #e52227;
  border-radius: 50%;
  width: 20px;
  height: 20px;
  display: grid;
  place-items: center;
  color: white;
  font-size: 12px;
}

.sidebar-user {
  border-top: 1px solid #253149;
  margin-top: 30px;
  padding: 20px 8px;
  display: flex;
  align-items: center;
  gap: 12px;
}

.sidebar-user > svg {
  color: #3484ff;
  width: 26px;
  height: 26px;
}

.sidebar-user strong {
  display: block;
  font-size: 14px;
}

.sidebar-user small {
  display: block;
  color: #9aaac1;
  margin-top: 5px;
  font-size: 12px;
}

/* HEADER */
.main {
  flex: 1;
  min-width: 0;
}

.topbar {
  min-height: 105px;
  padding: 26px 40px;
  background: white;
  border-bottom: 1px solid #dce4ef;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
}

.topbar h1 {
  font-size: 26px;
  margin: 0 0 7px;
}

.topbar p {
  margin: 0;
  font-size: 14px;
  color: #627491;
}

.header-actions {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-wrap: wrap;
}

.status-pill,
.hotline-pill {
  padding: 9px 15px;
  border-radius: 12px;
  font-size: 13px;
  font-weight: bold;
  white-space: nowrap;
  display: flex;
  align-items: center;
  gap: 9px;
}

.status-pill {
  color: #09a449;
  background: #effdf4;
  border: 1px solid #a6f2c1;
}

.status-dot {
  background: #0aaa4e;
  width: 9px;
  height: 9px;
  border-radius: 50%;
}

.hotline-pill {
  color: #e52227;
  background: #fff5f5;
  border: 1px solid #ffa3a7;
}

.hotline-pill svg {
  width: 16px;
  height: 16px;
}

/* CONTENT */
.content {
  padding: 40px;
}

.stats-grid {
  display: grid;
  grid-template-columns: repeat(5, minmax(0, 1fr));
  gap: 20px;
}

.stat-card,
.panel,
.dispatch-card {
  background: white;
  border: 1px solid #dce5f1;
  border-radius: 16px;
}

.stat-card {
  min-height: 158px;
  padding: 20px;
}

.stat-heading {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 4px;
  color: #61718c;
  font-size: 12px;
  font-weight: bold;
}

.stat-heading svg {
  width: 25px;
  height: 25px;
  flex-shrink: 0;
  padding: 3px;
  border-radius: 6px;
}

.blue { color: #2863f4; background: #eef4ff; }
.red { color: #e52227; background: #fff1f1; }
.green { color: #0eaf54; background: #eafbf0; }
.orange { color: #f05b00; background: #fff6ed; }

.stat-card h2 {
  margin: 20px 0 13px;
  font-size: clamp(22px, 2vw, 30px);
  letter-spacing: -0.6px;
  white-space: nowrap;
}

.stat-card p {
  color: #475973;
  font-size: 13px;
  line-height: 1.5;
  margin: 0;
}

/* ANALYTICS */
.analytics-grid {
  display: grid;
  grid-template-columns: 1.4fr 1fr;
  align-items: start;
  gap: 24px;
  margin-top: 25px;
}

.panel {
  padding: 24px;
}

.panel h3,
.dispatch-section h3 {
  font-size: 17px;
  margin: 0 0 18px;
}

.chart {
  height: 190px;
  border-top: 1px solid #e5eaf2;
  background: repeating-linear-gradient(
    to bottom,
    transparent 0,
    transparent 54px,
    #edf1f7 55px,
    transparent 56px
  );
}

.chart-bars {
  height: 100%;
  display: flex;
  justify-content: space-between;
  gap: 12px;
  padding-top: 10px;
}

.bar-item {
  flex: 1;
  min-width: 0;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: flex-end;
  height: 100%;
}

.bar {
  width: 13px;
  background: #2863f4;
  border-radius: 5px 5px 0 0;
  max-height: 145px;
}

.bar.last-bar {
  background: #e52227;
}

.bar-item span {
  color: #687b97;
  font-size: 10px;
  white-space: nowrap;
  margin-top: 7px;
}

.severity-panel h3 {
  padding-bottom: 18px;
  border-bottom: 1px solid #e1e7f0;
}

.severity-item {
  margin-bottom: 20px;
}

.severity-item:last-child {
  margin-bottom: 0;
}

.severity-label {
  display: flex;
  justify-content: space-between;
  margin-bottom: 6px;
  font-size: 13px;
}

.red-text { color: #e52227; }
.orange-text { color: #f05b00; }
.blue-text { color: #2863f4; }

.progress {
  height: 8px;
  background: #e1e7f0;
  border-radius: 10px;
  overflow: hidden;
}

.progress-fill {
  height: 100%;
}

.critical { background: #e52227; }
.warning { background: #f05b00; }
.routine { background: #2863f4; }

/* DISPATCH */
.bottom-grid {
  display: grid;
  grid-template-columns: 1.7fr 0.93fr;
  align-items: start;
  gap: 24px;
  margin-top: 25px;
}

.dispatch-card {
  padding: 16px;
  margin-bottom: 12px;
}

.dispatch-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 9px;
}

.dispatch-top small {
  color: #7385a0;
  font-size: 11px;
}

.tag {
  display: inline-block;
  border-radius: 5px;
  padding: 4px 9px;
  font-size: 11px;
  font-weight: bold;
}

.tag-critical {
  background: #fff1f1;
  border: 1px solid #ff9b9e;
  color: #e52227;
}

.tag-warning {
  background: #fff8ef;
  border: 1px solid #ffd2a0;
  color: #f05b00;
}

.dispatch-card h4 {
  font-size: 14px;
  margin: 0 0 8px;
}

.dispatch-card p {
  margin: 0;
  font-size: 13px;
  color: #485b77;
  line-height: 1.5;
}

/* QUICK ACTIONS */
.quick-actions h3 {
  border-bottom: 1px solid #e1e7f0;
  padding-bottom: 18px;
}

.action-list {
  display: flex;
  flex-direction: column;
  align-items: flex-start;
  gap: 12px;
}

.primary-button,
.secondary-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 9px;
  padding: 12px 18px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: bold;
  text-decoration: none;
  cursor: pointer;
  font-family: inherit;
}

.primary-button {
  background: #e52227;
  color: white;
  border: 1px solid #e52227;
}

.primary-button:hover {
  background: #c7191e;
}

.secondary-button {
  background: white;
  color: #485b77;
  border: 1px solid #dce5f1;
}

.secondary-button:hover {
  background: #f3f6fa;
}

.primary-button svg,
.secondary-button svg {
  width: 17px;
  height: 17px;
}

.demo-note {
  margin-top: 35px;
  font-size: 12px;
  color: #8795aa;
}

/* RESPONSIVE */
@media (max-width: 1300px) {
  .stats-grid {
    grid-template-columns: repeat(3, minmax(0, 1fr));
  }
  .topbar {
    flex-wrap: wrap;
  }
}

@media (max-width: 900px) {
  .sidebar {
    width: 280px;
    padding: 20px 12px;
  }
  .content {
    padding: 25px;
  }
  .analytics-grid,
  .bottom-grid {
    grid-template-columns: 1fr;
  }
  .stats-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 768px) {
  .app {
    flex-direction: column;
  }
  .sidebar {
    width: 100%;
    min-height: auto;
  }
  .navigation {
    flex-direction: row;
    overflow-x: auto;
  }
  .nav-link {
    white-space: nowrap;
  }
  .topbar h1,
  .ca-alert-header h1,
  .ca-ann-header h1,
  .ca-settings-header h1 {
    font-size: 22px;
  }
}

@media (max-width: 600px) {
  .app {
    display: block;
  }
  .sidebar {
    width: 100%;
    min-height: auto;
  }
  .brand {
    margin-bottom: 20px;
  }
  .sidebar-user {
    margin-top: 15px;
  }
  .topbar {
    padding: 20px;
  }
  .content {
    padding: 18px;
  }
  .stats-grid {
    grid-template-columns: 1fr;
  }
}



/* ==========================================
   ADMIN - INCIDENT REPORT MANAGEMENT
   ========================================== */

.admin-reports-page {
  padding: 40px;
  background: #f7f9fc;
  min-height: calc(100vh - 110px);
  color: #111a2e;
}

.admin-reports-page * {
  box-sizing: border-box;
}

.admin-reports-page button,
.admin-reports-page select {
  font: inherit;
}

.admin-reports-filters {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 14px;
  padding: 16px;
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 12px;
  margin-bottom: 24px;
}

.admin-reports-filters strong {
  margin-right: 4px;
}

.admin-reports-filters select {
  padding: 11px 12px;
  border: 1px solid #dce4f0;
  border-radius: 7px;
  background: white;
  color: #475569;
  cursor: pointer;
}

.admin-reports-actions {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 12px;
  margin-bottom: 24px;
}

.admin-reports-actions button,
.admin-reports-pagination button {
  padding: 12px 20px;
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 8px;
  color: #475569;
  font-weight: 600;
  cursor: pointer;
}

.admin-reports-actions button:hover,
.admin-reports-pagination button:hover:not(:disabled) {
  background: #eef3fa;
}

.admin-reports-actions button:disabled,
.admin-reports-pagination button:disabled {
  opacity: 0.5;
  cursor: not-allowed;
}

.admin-reports-selected {
  margin-left: auto;
  color: #64748b;
  font-size: 13px;
}

.admin-reports-table-wrap {
  width: 100%;
  overflow-x: auto;
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 12px;
}

.admin-reports-table {
  width: 100%;
  border-collapse: collapse;
  min-width: 1050px;
  font-size: 13px;
}

.admin-reports-table th {
  padding: 18px 16px;
  background: #f8fafc;
  color: #475569;
  text-align: left;
  font-weight: 700;
}

.admin-reports-table td {
  padding: 20px 16px;
  border-top: 1px solid #e2e8f0;
  color: #475569;
}

.admin-reports-table td:nth-child(2) {
  color: #111a2e;
  font-weight: 600;
}

.admin-reports-table tbody tr:hover {
  background: #f8fafc;
}

.admin-reports-table input[type="checkbox"] {
  width: 16px;
  height: 16px;
  accent-color: #2563eb;
  cursor: pointer;
}

.admin-report-badge {
  display: inline-block;
  padding: 5px 9px;
  border-radius: 5px;
  border: 1px solid;
  font-size: 11px;
  font-weight: 700;
  white-space: nowrap;
}

.admin-report-badge.critical {
  color: #ef2026;
  background: #fff1f2;
  border-color: #fca5a5;
}

.admin-report-badge.warning,
.admin-report-badge.investigating {
  color: #ea580c;
  background: #fff7ed;
  border-color: #fed7aa;
}

.admin-report-badge.dispatched {
  color: #2563eb;
  background: #eff6ff;
  border-color: #bfdbfe;
}

.admin-report-badge.resolved {
  color: #16a34a;
  background: #f0fdf4;
  border-color: #bbf7d0;
}

.admin-report-badge.routine {
  color: #2563eb;
  background: #eff6ff;
  border-color: #bfdbfe;
}

.admin-report-badge.pending {
  color: #64748b;
  background: #f1f5f9;
  border-color: #cbd5e1;
}

.admin-reports-pagination {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 15px;
  margin-top: 24px;
  color: #64748b;
  font-size: 13px;
}

.admin-reports-pagination-controls {
  display: flex;
  gap: 8px;
}

@media (max-width: 768px) {
  .admin-reports-page {
    padding: 18px;
  }

  .admin-reports-selected {
    width: 100%;
    margin-left: 0;
  }

  .admin-reports-pagination {
    flex-direction: column;
    align-items: flex-start;
  }
}



/* ==========================================
   ADMIN RESOURCES PAGE
   ========================================== */

.admin-resource-content {
  padding: 40px;
  min-height: calc(100vh - 92px);
  background: #f7f9fc;
}

.admin-resource-content * {
  box-sizing: border-box;
}

.admin-resource-content button,
.admin-resource-content input {
  font: inherit;
}

.admin-resource-section {
  margin-bottom: 34px;
}

.admin-resource-section-heading {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 16px;
  padding-bottom: 16px;
  margin-bottom: 17px;
  border-bottom: 1px solid #dce4f0;
}

.admin-resource-section-heading h2 {
  font-size: 19px;
  color: #111a2e;
  margin: 0;
}

.admin-resource-primary-btn,
.admin-resource-outline-btn {
  padding: 13px 20px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 600;
  cursor: pointer;
  display: inline-flex;
  align-items: center;
  gap: 10px;
}

.admin-resource-primary-btn {
  background: #0f172a;
  color: #fff;
  border: 1px solid #0f172a;
}

.admin-resource-primary-btn:hover {
  background: #1e293b;
}

.admin-resource-outline-btn {
  background: white;
  color: #475569;
  border: 1px solid #dce4f0;
}

.admin-resource-outline-btn:hover {
  background: #f1f5f9;
}

.admin-resource-grid {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 20px;
}

.admin-resource-card {
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 12px;
  padding: 20px;
  min-width: 0;
}

.admin-resource-card-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 17px;
}

.admin-resource-card-actions {
  display: flex;
  gap: 10px;
}

.admin-resource-icon-btn {
  border: 0;
  background: transparent;
  color: #64748b;
  cursor: pointer;
  font-size: 16px;
}

.admin-resource-icon-btn.danger {
  color: #ef2026;
}

.admin-resource-tag,
.admin-protocol-tag {
  display: inline-block;
  border-radius: 5px;
  border: 1px solid;
  padding: 5px 10px;
  font-size: 11px;
  font-weight: 700;
}

.admin-resource-tag.clinic {
  background: #eff6ff;
  border-color: #bfdbfe;
  color: #2563eb;
}

.admin-resource-tag.security,
.admin-protocol-tag.critical {
  background: #fff1f2;
  border-color: #fca5a5;
  color: #ef2026;
}

.admin-resource-tag.support,
.admin-protocol-tag.hazmat {
  background: #fff7ed;
  border-color: #fed7aa;
  color: #ea580c;
}

.admin-resource-card h3 {
  font-size: 16px;
  color: #111a2e;
  margin: 0 0 10px;
}

.admin-resource-card p {
  color: #475569;
  font-size: 13px;
  line-height: 1.5;
  margin: 0 0 16px;
}

.admin-resource-extension {
  color: #e62228;
  font-weight: 700;
  font-size: 13px;
}

.admin-resource-table-wrap {
  overflow-x: auto;
  border: 1px solid #dce4f0;
  border-radius: 12px;
  background: white;
}

.admin-resource-table {
  width: 100%;
  min-width: 720px;
  border-collapse: collapse;
  font-size: 13px;
}

.admin-resource-table th {
  padding: 17px 16px;
  text-align: left;
  background: #f8fafc;
  color: #475569;
}

.admin-resource-table td {
  padding: 19px 16px;
  border-top: 1px solid #e2e8f0;
  color: #475569;
}

.admin-resource-table td:first-child {
  font-weight: 600;
  color: #111a2e;
}

.admin-resource-table th:last-child,
.admin-resource-table td:last-child {
  text-align: right;
}

.admin-resource-edit-btn {
  color: #2563eb;
  background: none;
  border: 0;
  cursor: pointer;
  font-weight: 600;
}

.admin-resource-demo-note {
  color: #64748b;
  font-size: 12px;
  margin-top: 20px;
}

@media (max-width: 1150px) {
  .admin-resource-grid {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 700px) {
  .admin-resource-content {
    padding: 24px 18px;
  }

  .admin-resource-grid {
    grid-template-columns: 1fr;
  }

  .admin-resource-section-heading {
    align-items: flex-start;
    flex-direction: column;
  }
}




/* ========================================
   ADMIN USER REGISTRY
   ======================================== */

.admin-users-content {
  padding: 40px;
  min-height: calc(100vh - 86px);
  background: #f7f9fc;
}

.admin-users-content *,
.admin-users-modal * {
  box-sizing: border-box;
}

.admin-users-content button,
.admin-users-content input,
.admin-users-content select,
.admin-users-modal input,
.admin-users-modal select,
.admin-users-modal button {
  font: inherit;
}

.admin-users-toolbar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
  margin-bottom: 25px;
}

.admin-users-search {
  display: flex;
  align-items: center;
  gap: 12px;
  width: 350px;
  max-width: 100%;
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 8px;
  padding: 13px;
  color: #64748b;
}

.admin-users-search input {
  border: none;
  outline: none;
  width: 100%;
  min-width: 0;
  color: #111a2e;
  background: transparent;
  font-size: 14px;
}

.admin-users-add-btn {
  background: #0f172a;
  border: none;
  color: white;
  padding: 14px 22px;
  border-radius: 8px;
  font-weight: 600;
  cursor: pointer;
  display: flex;
  align-items: center;
  gap: 10px;
}

.admin-users-add-btn:hover {
  background: #1e293b;
}

.admin-users-filters {
  display: flex;
  align-items: center;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 25px;
  color: #475569;
  font-size: 13px;
}

.admin-users-filters select {
  border: 1px solid #dce4f0;
  border-radius: 6px;
  background: white;
  color: #475569;
  padding: 9px 12px;
  cursor: pointer;
}

.admin-users-table-wrapper {
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 12px;
  overflow-x: auto;
}

.admin-users-table {
  width: 100%;
  min-width: 950px;
  border-collapse: collapse;
  font-size: 13px;
}

.admin-users-table th {
  background: #f8fafc;
  padding: 19px 16px;
  text-align: left;
  font-weight: 700;
  color: #475569;
}

.admin-users-table td {
  padding: 19px 16px;
  border-top: 1px solid #e2e8f0;
  color: #475569;
}

.admin-users-name {
  display: flex;
  align-items: center;
  gap: 13px;
  font-weight: 600;
  color: #111a2e;
}

.admin-users-avatar {
  color: #3b82f6;
  font-size: 23px;
}

.admin-users-status {
  padding: 5px 10px;
  border-radius: 5px;
  font-size: 11px;
  font-weight: 700;
}

.admin-users-status.active {
  background: #f0fdf4;
  border: 1px solid #bbf7d0;
  color: #16a34a;
}

.admin-users-status.inactive {
  background: #64748b;
  color: #1e293b;
}

.admin-users-action {
  border: 0;
  background: transparent;
  color: #2563eb;
  font-size: 13px;
  font-weight: 600;
  cursor: pointer;
}

.admin-users-action:hover {
  text-decoration: underline;
}

.admin-users-demo-note {
  color: #64748b;
  font-size: 12px;
  margin-top: 20px;
}

/* ADD USER MODAL */

.admin-users-modal[hidden] {
  display: none !important;
}

.admin-users-modal {
  position: fixed;
  inset: 0;
  background: rgba(15, 23, 42, 0.55);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
  z-index: 9999;
}

.admin-users-modal-card {
  width: 450px;
  max-width: 100%;
  max-height: 90vh;
  overflow-y: auto;
  background: white;
  border-radius: 12px;
  padding: 26px;
  box-shadow: 0 20px 60px rgba(0,0,0,0.2);
}

.admin-users-modal-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 22px;
}

.admin-users-modal-header h2 {
  margin: 0;
  color: #111a2e;
  font-size: 20px;
}

.admin-users-modal-header button {
  border: 0;
  background: none;
  cursor: pointer;
  font-size: 18px;
}

.admin-users-modal form {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.admin-users-modal label {
  color: #334155;
  font-size: 13px;
  font-weight: 600;
}

.admin-users-modal input,
.admin-users-modal select {
  padding: 12px;
  border: 1px solid #dce4f0;
  border-radius: 7px;
  margin-bottom: 10px;
  width: 100%;
}

.admin-users-modal-footer {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  margin-top: 15px;
}

.admin-users-cancel-btn,
.admin-users-save-btn {
  padding: 11px 17px;
  border-radius: 7px;
  cursor: pointer;
  font-weight: 600;
}

.admin-users-cancel-btn {
  background: white;
  border: 1px solid #dce4f0;
  color: #475569;
}

.admin-users-save-btn {
  background: #0f172a;
  border: 1px solid #0f172a;
  color: white;
}

@media (max-width: 700px) {
  .admin-users-content {
    padding: 22px 16px;
  }

  .admin-users-toolbar {
    align-items: stretch;
    flex-direction: column;
  }

  .admin-users-search {
    width: 100%;
  }
}




/* ========================================
   ADMIN EMERGENCY ALERTS
   ======================================== */

.ca-alert-page {
  margin: 0;
  font-family: Arial, sans-serif;
  color: #111a2e;
  background: #f7f9fc;
}

.ca-alert-page * { box-sizing: border-box; }

.ca-alert-layout {
  display: flex;
  min-height: 100vh;
}

.ca-alert-sidebar {
  width: 280px;
  flex-shrink: 0;
  background: #0f172a;
  color: white;
  padding: 25px 16px;
}

.ca-alert-brand {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 0 10px 35px;
}

.ca-alert-logo {
  width: 40px;
  height: 40px;
  border-radius: 9px;
  background: #e62228;
  display: grid;
  place-items: center;
  font-size: 20px;
}

.ca-alert-brand strong {
  display: block;
  font-size: 19px;
}

.ca-alert-brand small,
.ca-alert-admin-profile small {
  display: block;
  color: #94a3b8;
  font-size: 11px;
  margin-top: 4px;
}

.ca-alert-nav {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.ca-alert-nav a {
  display: flex;
  align-items: center;
  gap: 15px;
  color: #94a3b8;
  text-decoration: none;
  padding: 14px 16px;
  border-radius: 8px;
  font-size: 14px;
}

.ca-alert-nav a i {
  width: 20px;
  font-size: 18px;
}

.ca-alert-nav a:hover,
.ca-alert-nav a.active {
  background: #1e293b;
  color: white;
}

.ca-alert-nav a.active { font-weight: 700; }

.ca-alert-nav-count {
  margin-left: auto;
  background: #e62228;
  color: white;
  border-radius: 50px;
  padding: 3px 7px;
  font-size: 11px;
}

.ca-alert-admin-profile {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 35px 10px 0;
  padding-top: 22px;
  border-top: 1px solid #1e293b;
}

.ca-alert-admin-profile > i {
  font-size: 24px;
  color: #3b82f6;
}

.ca-alert-admin-profile strong { font-size: 14px; }

.ca-alert-main {
  flex: 1;
  min-width: 0;
}

.ca-alert-header {
  min-height: 100px;
  background: white;
  border-bottom: 1px solid #dce4f0;
  padding: 20px 40px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
}

.ca-alert-header h1 {
  margin: 0 0 8px;
  font-size: 26px;
}

.ca-alert-header p {
  margin: 0;
  font-size: 14px;
  color: #64748b;
}

.ca-alert-header-actions {
  display: flex;
  align-items: center;
  gap: 16px;
  flex-wrap: wrap;
}

.ca-alert-system-status {
  border: 1px solid #bbf7d0;
  background: #f0fdf4;
  color: #16a34a;
  border-radius: 30px;
  padding: 10px 16px;
  font-size: 12px;
  font-weight: bold;
  white-space: nowrap;
}

.ca-alert-hotline {
  border: 1px solid #fca5a5;
  background: #fff5f5;
  color: #e62228;
  border-radius: 8px;
  padding: 10px 16px;
  font-size: 12px;
  font-weight: bold;
  white-space: nowrap;
}

.ca-alert-content {
  padding: 40px;
  display: grid;
  grid-template-columns: minmax(340px, 410px) minmax(0, 1fr);
  align-items: start;
  gap: 26px;
}

.ca-alert-card {
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 17px;
  padding: 28px;
  min-width: 0;
}

.ca-alert-card h2 {
  font-size: 19px;
  margin: 0;
}

.ca-alert-divider {
  height: 1px;
  background: #e2e8f0;
  margin: 20px 0 24px;
}

.ca-alert-compose form {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.ca-alert-compose form > label,
.ca-alert-schedule-panel label {
  font-size: 13px;
  color: #64748b;
  font-weight: 600;
}

.ca-alert-compose input[type="text"],
.ca-alert-compose textarea,
.ca-alert-schedule-panel input,
.ca-alert-modal input,
.ca-alert-modal textarea,
.ca-alert-modal select {
  width: 100%;
  border: 1px solid #dce4f0;
  background: #f1f5f9;
  border-radius: 9px;
  padding: 14px 12px;
  font: inherit;
  font-size: 14px;
  color: #334155;
}

.ca-alert-compose textarea {
  min-height: 108px;
  resize: vertical;
}

.ca-alert-severity-options {
  display: flex;
  gap: 9px;
  margin-bottom: 12px;
}

.ca-alert-severity {
  flex: 1;
  text-align: center;
  border: 1px solid #dce4f0;
  padding: 12px 5px;
  border-radius: 8px;
  cursor: pointer;
  font-size: 13px;
  font-weight: 700;
}

.ca-alert-severity input {
  position: absolute;
  opacity: 0;
}

.ca-alert-severity.critical {
  color: #dc2626;
  border-color: #fca5a5;
  background: #fff5f5;
}

.ca-alert-severity.warning {
  color: #ea580c;
  border-color: #fed7aa;
  background: #fff7ed;
}

.ca-alert-severity.routine {
  color: #2563eb;
  border-color: #bfdbfe;
  background: #eff6ff;
}

.ca-alert-severity.critical.selected {
  background: #e62228;
  color: white;
}

.ca-alert-severity.warning.selected {
  background: #ea580c;
  color: white;
}

.ca-alert-severity.routine.selected {
  background: #2563eb;
  color: white;
}

.ca-alert-audience {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
  margin-bottom: 10px;
}

.ca-alert-audience label {
  display: flex;
  gap: 6px;
  align-items: center;
  font-size: 13px;
  color: #475569;
  cursor: pointer;
}

.ca-alert-audience input {
  accent-color: #e62228;
  width: 17px;
  height: 17px;
}

.ca-alert-broadcast-btn,
.ca-alert-schedule-btn {
  border-radius: 8px;
  padding: 14px 12px;
  font-weight: 700;
  font-size: 13px;
  cursor: pointer;
}

.ca-alert-broadcast-btn {
  background: #e62228;
  color: white;
  border: 1px solid #e62228;
}

.ca-alert-schedule-btn {
  background: white;
  color: #64748b;
  border: 1px solid #dce4f0;
}

.ca-alert-schedule-panel[hidden],
.ca-alert-modal[hidden] {
  display: none !important;
}

.ca-alert-schedule-panel {
  display: flex;
  flex-direction: column;
  gap: 10px;
  padding-top: 10px;
}

.ca-alert-schedule-panel button {
  background: #0f172a;
  color: white;
  padding: 12px;
  border: 0;
  border-radius: 8px;
  cursor: pointer;
}

.ca-alert-demo-note {
  font-size: 11px;
  line-height: 1.5;
  color: #64748b;
  margin-top: 18px;
}

#caAlertFeedback {
  font-size: 13px;
  color: #16a34a;
}

.ca-alert-history-heading {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 10px;
}

.ca-alert-active-count {
  border: 1px solid #fca5a5;
  background: #fff5f5;
  color: #e62228;
  padding: 5px 10px;
  border-radius: 6px;
  font-size: 11px;
  font-weight: 700;
  white-space: nowrap;
}

.ca-alert-table-scroll {
  width: 100%;
  overflow-x: auto;
}

.ca-alert-table {
  width: 100%;
  min-width: 790px;
  border-collapse: collapse;
  font-size: 12px;
}

.ca-alert-table th {
  text-align: left;
  padding: 0 12px 20px 0;
  color: #64748b;
  font-weight: 700;
}

.ca-alert-table td {
  border-top: 1px solid #e2e8f0;
  padding: 20px 12px 20px 0;
  color: #64748b;
  vertical-align: middle;
}

.ca-alert-table td:first-child {
  color: #111a2e;
  font-weight: 700;
  min-width: 175px;
}

.ca-alert-level-badge {
  display: inline-block;
  padding: 5px 8px;
  border-radius: 5px;
  font-size: 10px;
  font-weight: bold;
}

.ca-alert-level-badge.critical {
  background: #fff5f5;
  color: #dc2626;
  border: 1px solid #fca5a5;
}

.ca-alert-level-badge.warning {
  background: #fff7ed;
  color: #ea580c;
  border: 1px solid #fed7aa;
}

.ca-alert-level-badge.routine {
  background: #eff6ff;
  color: #2563eb;
  border: 1px solid #bfdbfe;
}

.ca-alert-status-badge {
  display: inline-block;
  padding: 5px 8px;
  border-radius: 5px;
  background: #eff6ff;
  color: #2563eb;
  font-size: 10px;
  font-weight: 700;
}

.ca-alert-row-actions {
  display: flex;
  align-items: center;
  gap: 8px;
}

.ca-alert-row-actions button {
  border: none;
  background: transparent;
  cursor: pointer;
  color: #2563eb;
  font-size: 12px;
  font-weight: 600;
  padding: 4px 0;
}

.ca-alert-row-actions .ca-alert-deactivate {
  color: #dc2626;
}

.ca-alert-modal {
  position: fixed;
  inset: 0;
  z-index: 9999;
  background: rgba(15,23,42,.6);
  display: grid;
  place-items: center;
  padding: 20px;
}

.ca-alert-modal-card {
  background: white;
  padding: 28px;
  border-radius: 14px;
  width: 440px;
  max-width: 100%;
}

.ca-alert-modal-card h2 {
  margin: 0 0 20px;
}

.ca-alert-modal form {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.ca-alert-modal label {
  font-size: 13px;
  font-weight: 600;
}

.ca-alert-modal-actions {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  margin-top: 15px;
}

.ca-alert-modal-actions button {
  padding: 12px 16px;
  border: 1px solid #dce4f0;
  background: white;
  border-radius: 8px;
  cursor: pointer;
}

.ca-alert-modal-actions button[type="submit"] {
  background: #0f172a;
  color: white;
}

@media (max-width: 1200px) {
  .ca-alert-content {
    grid-template-columns: 1fr;
  }

  .ca-alert-header {
    flex-direction: column;
    align-items: flex-start;
  }
}

@media (max-width: 768px) {
  .ca-alert-layout { flex-direction: column; }
  .ca-alert-sidebar { width: 100%; }
  .ca-alert-nav {
    flex-direction: row;
    overflow-x: auto;
  }
  .ca-alert-nav a { white-space: nowrap; }
  .ca-alert-header { padding: 20px; }
  .ca-alert-content { padding: 20px; }
}



/* ==========================================
   CAMPUSAID ADMIN ANNOUNCEMENTS
   ========================================== */

.ca-ann-page {
  margin: 0;
  background: #f7f9fc;
  font-family: Arial, sans-serif;
  color: #111a2e;
}

.ca-ann-page * {
  box-sizing: border-box;
}

.ca-ann-layout {
  display: flex;
  min-height: 100vh;
}

/* SIDEBAR */

.ca-ann-sidebar {
  width: 280px;
  flex-shrink: 0;
  background: #0f172a;
  color: #fff;
  padding: 25px 16px;
}

.ca-ann-brand {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 0 10px 35px;
}

.ca-ann-logo {
  width: 40px;
  height: 40px;
  border-radius: 9px;
  background: #e62228;
  display: grid;
  place-items: center;
  font-size: 19px;
}

.ca-ann-brand strong {
  display: block;
  font-size: 19px;
}

.ca-ann-brand small,
.ca-ann-profile small {
  display: block;
  color: #94a3b8;
  font-size: 11px;
  margin-top: 4px;
}

.ca-ann-nav {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.ca-ann-nav a {
  display: flex;
  align-items: center;
  gap: 14px;
  color: #94a3b8;
  text-decoration: none;
  padding: 13px 14px;
  border-radius: 8px;
  font-size: 14px;
}

.ca-ann-nav a i {
  width: 20px;
  font-size: 18px;
}

.ca-ann-nav a:hover,
.ca-ann-nav a.active {
  background: #1e293b;
  color: #fff;
}

.ca-ann-nav a.active {
  font-weight: 700;
}

.ca-ann-count {
  margin-left: auto;
  background: #e62228;
  border-radius: 20px;
  color: #fff;
  padding: 3px 7px;
  font-size: 11px;
}

.ca-ann-profile {
  display: flex;
  align-items: center;
  gap: 12px;
  border-top: 1px solid #1e293b;
  padding-top: 22px;
  margin: 35px 10px 0;
}

.ca-ann-profile > i {
  color: #3b82f6;
  font-size: 24px;
}

.ca-ann-profile strong {
  font-size: 14px;
}

/* HEADER */

.ca-ann-main {
  flex: 1;
  min-width: 0;
}

.ca-ann-header {
  background: #fff;
  min-height: 100px;
  padding: 22px 40px;
  border-bottom: 1px solid #e2e8f0;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
}

.ca-ann-header h1 {
  font-size: 26px;
  margin: 0 0 8px;
}

.ca-ann-header p {
  color: #64748b;
  font-size: 14px;
  margin: 0;
}

.ca-ann-header-actions {
  display: flex;
  gap: 14px;
  align-items: center;
  flex-wrap: wrap;
}

.ca-ann-system {
  background: #f0fdf4;
  color: #16a34a;
  border: 1px solid #bbf7d0;
  padding: 10px 14px;
  border-radius: 30px;
  font-size: 12px;
  font-weight: 700;
  white-space: nowrap;
}

.ca-ann-hotline {
  background: #fff5f5;
  color: #dc2626;
  border: 1px solid #fca5a5;
  padding: 10px 14px;
  border-radius: 8px;
  font-size: 12px;
  font-weight: 700;
  white-space: nowrap;
}

/* MAIN CONTENT */

.ca-ann-content {
  display: grid;
  grid-template-columns: minmax(350px, 430px) minmax(0, 1fr);
  gap: 24px;
  align-items: start;
  padding: 38px;
}

.ca-ann-card {
  background: #fff;
  border: 1px solid #dce4f0;
  border-radius: 16px;
  padding: 26px;
  min-width: 0;
}

.ca-ann-card h2 {
  margin: 0;
  font-size: 18px;
}

.ca-ann-divider {
  height: 1px;
  background: #e2e8f0;
  margin: 20px 0;
}

/* ANNOUNCEMENT FORM */

.ca-ann-compose form {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.ca-ann-compose form > label:not(.ca-ann-upload),
.ca-ann-modal form > label {
  font-size: 12px;
  color: #64748b;
  font-weight: 700;
}

.ca-ann-compose input[type="text"],
.ca-ann-compose select,
.ca-ann-compose textarea,
.ca-ann-modal input,
.ca-ann-modal select,
.ca-ann-modal textarea {
  width: 100%;
  background: #f1f5f9;
  border: 1px solid #dce4f0;
  border-radius: 8px;
  padding: 13px 12px;
  font: inherit;
  font-size: 13px;
  color: #111a2e;
}

.ca-ann-compose textarea {
  min-height: 115px;
  resize: vertical;
}

.ca-ann-audience {
  display: flex;
  align-items: center;
  flex-wrap: wrap;
  gap: 14px;
  margin-bottom: 8px;
}

.ca-ann-audience label {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  cursor: pointer;
}

.ca-ann-audience input {
  width: 16px;
  height: 16px;
  accent-color: #2563eb;
}

/* ATTACHMENT */

.ca-ann-upload {
  border: 1px dashed #dce4f0;
  border-radius: 8px;
  background: #f8fafc;
  padding: 17px 12px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 7px;
  cursor: pointer;
  text-align: center;
}

.ca-ann-upload i {
  font-size: 22px;
  color: #64748b;
}

.ca-ann-upload span {
  font-size: 12px;
  color: #2563eb;
  font-weight: 700;
}

.ca-ann-upload small {
  color: #64748b;
  font-size: 11px;
  overflow-wrap: anywhere;
}

/* FORM BUTTONS */

.ca-ann-form-actions {
  display: flex;
  gap: 12px;
  margin-top: 6px;
}

.ca-ann-form-actions button {
  flex: 1;
  padding: 13px 10px;
  border-radius: 8px;
  border: 0;
  font-size: 13px;
  font-weight: 700;
  cursor: pointer;
}

.ca-ann-draft-btn {
  background: #e2e8f0;
  color: #64748b;
}

.ca-ann-publish-btn {
  background: #0f172a;
  color: #fff;
}

#caAnnFeedback {
  color: #16a34a;
  font-size: 12px;
  margin: 4px 0 0;
}

/* ANNOUNCEMENTS TABLE */

.ca-ann-table-wrapper {
  overflow-x: auto;
  width: 100%;
}

.ca-ann-table {
  border-collapse: collapse;
  width: 100%;
  min-width: 740px;
  font-size: 12px;
}

.ca-ann-table th {
  color: #64748b;
  text-align: left;
  font-size: 11px;
  padding: 0 12px 20px 0;
  white-space: nowrap;
}

.ca-ann-table td {
  border-top: 1px solid #e2e8f0;
  padding: 20px 12px 20px 0;
  color: #64748b;
  vertical-align: middle;
}

.ca-ann-table td:first-child {
  color: #111a2e;
  font-weight: 700;
  min-width: 175px;
}

.ca-ann-status {
  display: inline-block;
  padding: 5px 9px;
  border-radius: 5px;
  font-size: 10px;
  font-weight: 700;
}

.ca-ann-status.published {
  background: #f0fdf4;
  color: #16a34a;
}

.ca-ann-status.draft {
  background: #f1f5f9;
  color: #64748b;
}

.ca-ann-status.archived {
  background: #fff7ed;
  color: #ea580c;
}

.ca-ann-row-actions {
  display: flex;
  gap: 10px;
  align-items: center;
}

.ca-ann-row-actions button {
  border: 0;
  background: transparent;
  color: #2563eb;
  font-weight: 700;
  font-size: 12px;
  cursor: pointer;
  padding: 4px 0;
}

.ca-ann-row-actions button:last-child {
  color: #ea580c;
}

/* EDIT MODAL */

.ca-ann-modal[hidden] {
  display: none !important;
}

.ca-ann-modal {
  position: fixed;
  inset: 0;
  z-index: 9999;
  background: rgba(15, 23, 42, .6);
  display: grid;
  place-items: center;
  padding: 20px;
}

.ca-ann-modal-box {
  background: white;
  width: 440px;
  max-width: 100%;
  border-radius: 14px;
  padding: 28px;
}

.ca-ann-modal-box h2 {
  margin: 0 0 20px;
}

.ca-ann-modal form {
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.ca-ann-modal-actions {
  display: flex;
  justify-content: flex-end;
  gap: 10px;
  margin-top: 14px;
}

.ca-ann-modal-actions button {
  border: 1px solid #dce4f0;
  background: #fff;
  border-radius: 8px;
  padding: 12px 16px;
  cursor: pointer;
}

.ca-ann-modal-actions button[type="submit"] {
  background: #0f172a;
  color: white;
}

/* RESPONSIVE */

@media (max-width: 1250px) {
  .ca-ann-content {
    grid-template-columns: 1fr;
  }

  .ca-ann-header {
    flex-direction: column;
    align-items: flex-start;
  }
}

@media (max-width: 768px) {
  .ca-ann-layout {
    flex-direction: column;
  }

  .ca-ann-sidebar {
    width: 100%;
  }

  .ca-ann-nav {
    flex-direction: row;
    overflow-x: auto;
  }

  .ca-ann-nav a {
    white-space: nowrap;
  }

  .ca-ann-header {
    padding: 20px;
  }

  .ca-ann-content {
    padding: 20px;
  }
}




/* ==========================================
   ADMIN SYSTEM SETTINGS PAGE
   ========================================== */

.ca-settings-page {
  margin: 0;
  background: #f7f9fc;
  font-family: Arial, sans-serif;
  color: #111a2e;
}

.ca-settings-page * {
  box-sizing: border-box;
}

.ca-settings-layout {
  display: flex;
  min-height: 100vh;
}

/* SIDEBAR */

.ca-settings-sidebar {
  width: 280px;
  flex-shrink: 0;
  background: #0f172a;
  color: white;
  padding: 26px 16px;
}

.ca-settings-brand {
  display: flex;
  align-items: center;
  gap: 12px;
  margin: 0 10px 35px;
}

.ca-settings-logo {
  width: 40px;
  height: 40px;
  border-radius: 9px;
  background: #e62228;
  display: grid;
  place-items: center;
  font-size: 19px;
}

.ca-settings-brand strong {
  display: block;
  font-size: 19px;
}

.ca-settings-brand small,
.ca-settings-profile small {
  display: block;
  color: #94a3b8;
  font-size: 11px;
  margin-top: 4px;
}

.ca-settings-nav {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.ca-settings-nav a {
  display: flex;
  align-items: center;
  gap: 14px;
  padding: 13px 14px;
  border-radius: 8px;
  color: #94a3b8;
  text-decoration: none;
  font-size: 14px;
}

.ca-settings-nav a i {
  width: 20px;
  font-size: 18px;
}

.ca-settings-nav a:hover,
.ca-settings-nav a.active {
  background: #1e293b;
  color: white;
}

.ca-settings-nav a.active {
  font-weight: 700;
}

.ca-settings-nav .ca-settings-logout {
  background: #1e293b;
  color: red;
  font-weight: 700;
}

.ca-settings-count {
  margin-left: auto;
  background: #e62228;
  color: white;
  padding: 3px 7px;
  border-radius: 20px;
  font-size: 11px;
}

.ca-settings-profile {
  border-top: 1px solid #1e293b;
  margin: 32px 10px 0;
  padding-top: 22px;
  display: flex;
  align-items: center;
  gap: 12px;
}

.ca-settings-profile > i {
  font-size: 24px;
  color: #3b82f6;
}

.ca-settings-profile strong {
  font-size: 14px;
}

/* HEADER */

.ca-settings-main {
  flex: 1;
  min-width: 0;
}

.ca-settings-header {
  background: white;
  min-height: 105px;
  padding: 22px 40px;
  border-bottom: 1px solid #e2e8f0;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
}

.ca-settings-header h1 {
  margin: 0 0 8px;
  font-size: 26px;
}

.ca-settings-header p {
  margin: 0;
  color: #64748b;
  font-size: 14px;
}

.ca-settings-header-actions {
  display: flex;
  align-items: center;
  gap: 14px;
  flex-wrap: wrap;
}

.ca-settings-system {
  border: 1px solid #bbf7d0;
  background: #f0fdf4;
  color: #16a34a;
  padding: 10px 14px;
  border-radius: 30px;
  font-size: 12px;
  font-weight: 700;
  white-space: nowrap;
}

.ca-settings-hotline {
  border: 1px solid #fca5a5;
  background: #fff5f5;
  color: #dc2626;
  padding: 10px 14px;
  border-radius: 8px;
  font-size: 12px;
  font-weight: 700;
  white-space: nowrap;
}

/* SETTINGS CARDS */

.ca-settings-content {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: 24px;
  padding: 40px;
  align-items: start;
}

.ca-settings-card {
  background: white;
  border: 1px solid #dce4f0;
  border-radius: 13px;
  padding: 24px;
  min-width: 0;
}

.ca-settings-card h2 {
  font-size: 17px;
  margin: 0;
}

.ca-settings-divider {
  height: 1px;
  background: #e2e8f0;
  margin: 20px 0 18px;
}

/* GENERAL CONFIGURATION */

.ca-settings-form-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 15px;
}

.ca-settings-field {
  min-width: 0;
}

.ca-settings-field.ca-settings-full {
  grid-column: 1 / -1;
}

.ca-settings-field label {
  display: block;
  font-size: 12px;
  color: #64748b;
  font-weight: 700;
  margin-bottom: 7px;
}

.ca-settings-field input {
  width: 100%;
  padding: 12px;
  background: #f1f5f9;
  border: 1px solid transparent;
  border-radius: 8px;
  font-size: 13px;
  color: #111a2e;
}

.ca-settings-field input:focus {
  outline: none;
  border-color: #3b82f6;
}

.ca-settings-save {
  display: block;
  margin-top: 15px;
  padding: 10px 14px;
  background: #0f172a;
  color: white;
  border: 0;
  border-radius: 7px;
  cursor: pointer;
  font-size: 12px;
  font-weight: 700;
}

/* NOTIFICATION RULES */

.ca-settings-rule {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 15px;
  margin-bottom: 19px;
}

.ca-settings-rule:last-child {
  margin-bottom: 0;
}

.ca-settings-rule strong {
  display: block;
  font-size: 13px;
  margin-bottom: 5px;
}

.ca-settings-rule p {
  margin: 0;
  color: #64748b;
  font-size: 12px;
  line-height: 1.4;
}

/* SWITCHES */

.ca-settings-switch {
  position: relative;
  display: inline-block;
  width: 44px;
  height: 25px;
  flex-shrink: 0;
}

.ca-settings-switch input {
  opacity: 0;
  width: 0;
  height: 0;
}

.ca-settings-slider {
  position: absolute;
  inset: 0;
  background: #94a3b8;
  border-radius: 25px;
  cursor: pointer;
  transition: .2s;
}

.ca-settings-slider::before {
  content: "";
  position: absolute;
  width: 19px;
  height: 19px;
  left: 3px;
  top: 3px;
  background: white;
  border-radius: 50%;
  transition: .2s;
}

.ca-settings-switch input:checked + .ca-settings-slider {
  background: #16a34a;
}

.ca-settings-switch input:checked + .ca-settings-slider::before {
  transform: translateX(19px);
}

.ca-settings-switch input:focus-visible + .ca-settings-slider {
  outline: 3px solid #93c5fd;
  outline-offset: 3px;
}

/* PERMISSIONS TABLE */

.ca-settings-table-wrap {
  overflow-x: auto;
}

.ca-settings-permissions {
  width: 100%;
  border-collapse: collapse;
  font-size: 12px;
  min-width: 430px;
}

.ca-settings-permissions th {
  text-align: left;
  color: #64748b;
  font-size: 11px;
  padding: 0 8px 12px 0;
}

.ca-settings-permissions td {
  padding: 13px 8px 13px 0;
  border-top: 1px solid #e2e8f0;
  color: #64748b;
}

.ca-settings-permissions td:first-child {
  color: #111a2e;
  font-weight: 700;
  white-space: nowrap;
}

/* AUDIT LOGS */

.ca-settings-audit-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 15px;
  padding-bottom: 16px;
}

.ca-settings-audit-item:last-child {
  padding-bottom: 0;
}

.ca-settings-audit-item strong {
  font-size: 13px;
  display: block;
}

.ca-settings-audit-item p {
  color: #64748b;
  font-size: 12px;
  margin: 5px 0 0;
}

.ca-settings-audit-item time {
  color: #94a3b8;
  font-size: 11px;
  white-space: nowrap;
}

#caSettingsMessage {
  margin: 0 40px 25px;
  color: #16a34a;
  font-size: 13px;
}

/* RESPONSIVE */

@media (max-width: 1150px) {
  .ca-settings-content {
    grid-template-columns: 1fr;
  }

  .ca-settings-header {
    flex-direction: column;
    align-items: flex-start;
  }
}

@media (max-width: 768px) {
  .ca-settings-layout {
    flex-direction: column;
  }

  .ca-settings-sidebar {
    width: 100%;
  }

  .ca-settings-nav {
    flex-direction: row;
    overflow-x: auto;
  }

  .ca-settings-nav a {
    white-space: nowrap;
  }

  .ca-settings-header,
  .ca-settings-content {
    padding: 20px;
  }

  .ca-settings-form-grid {
    grid-template-columns: 1fr;
  }

  .ca-settings-field.ca-settings-full {
    grid-column: auto;
  }
}

</style>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" />
  <style>
    .admin-resources-layout{display:flex;min-height:100vh;font-family:Arial,Helvetica,sans-serif;background:#f7f9fc}
    .admin-resources-layout *{box-sizing:border-box}
    .admin-resources-sidebar{width:280px;flex-shrink:0;background:#0f172a;padding:24px 16px;color:#fff}
    .admin-resources-brand{display:flex;align-items:center;gap:12px;padding:0 8px;margin-bottom:38px}
    .admin-resources-logo{display:grid;place-items:center;width:39px;height:39px;border-radius:9px;background:#e62228;font-size:20px}
    .admin-resources-brand strong{display:block;font-size:19px}
    .admin-resources-brand small,.admin-resources-user small{color:#94a3b8;font-size:10px}
    .admin-resources-nav{display:flex;flex-direction:column;gap:6px}
    .admin-resources-nav a{display:flex;align-items:center;gap:14px;padding:14px 16px;border-radius:8px;color:#94a3b8;text-decoration:none;font-size:14px}
    .admin-resources-nav a i{width:20px;font-size:18px}
    .admin-resources-nav a.active,.admin-resources-nav a:hover{background:#1e293b;color:#fff}
    .admin-resources-nav a.active{font-weight:700}
    .admin-resources-alert-count{margin-left:auto;background:#e62228;color:#fff;padding:3px 7px;border-radius:50%;font-size:11px}
    .admin-resources-user{display:flex;gap:12px;align-items:center;border-top:1px solid #1e293b;padding:22px 8px;margin-top:35px}
    .admin-resources-user i{color:#3b82f6;font-size:24px}
    .admin-resources-user strong{display:block;font-size:14px}
    .admin-resources-user small{font-size:11px}
    .admin-resources-main{flex:1;min-width:0}
    .admin-resources-topbar{min-height:92px;padding:20px 40px;display:flex;justify-content:space-between;align-items:center;gap:20px;background:#fff;border-bottom:1px solid #dce4f0}
    .admin-resources-topbar h1{margin:0 0 8px;font-size:26px;color:#111a2e}
    .admin-resources-topbar p{margin:0;color:#64748b;font-size:14px}
    .admin-resources-top-actions{display:flex;align-items:center;gap:14px;flex-wrap:wrap}
    .admin-resources-system{background:#f0fdf4;border:1px solid #bbf7d0;color:#16a34a;border-radius:25px;padding:10px 15px;font-size:12px;font-weight:700;white-space:nowrap}
    .admin-resources-hotline{border:1px solid #fca5a5;background:#fff5f5;color:#e62228;padding:10px 15px;border-radius:8px;font-size:12px;font-weight:700;white-space:nowrap}
    .admin-resource-editor{background:#fff;border:1px solid #dce4f0;border-radius:12px;padding:22px;margin:0 0 24px}
    .admin-resource-editor h3{margin:0 0 16px}
    .admin-resource-editor-fields{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:14px}
    .admin-resource-editor-fields label{display:flex;flex-direction:column;gap:6px;color:#475569;font-size:13px}
    .admin-resource-editor-fields input,.admin-resource-editor-fields textarea,.admin-resource-editor-fields select{width:100%;padding:10px;border:1px solid #cbd5e1;border-radius:6px;font:inherit}
    .admin-resource-editor-fields textarea{min-height:85px;resize:vertical}
    .admin-resource-editor-actions{display:flex;gap:10px;margin-top:16px}
    .admin-resource-message{display:block;margin:0 0 16px;color:#166534;font-weight:600}
    .admin-resource-error{color:#b91c1c}
    @media(max-width:1100px){.admin-resources-topbar{align-items:flex-start;flex-direction:column}}
    @media(max-width:768px){.admin-resources-layout{flex-direction:column}.admin-resources-sidebar{width:100%}.admin-resources-nav{flex-direction:row;overflow-x:auto}.admin-resources-nav a{white-space:nowrap}.admin-resources-topbar{padding:20px}.admin-resources-topbar h1{font-size:22px}.admin-resource-editor-fields{grid-template-columns:1fr}}
  </style>
</head>
<body>
<form id="resourceForm" runat="server" enctype="multipart/form-data">
  <div class="admin-resources-layout">
    <aside class="admin-resources-sidebar">
      <div class="admin-resources-brand">
        <div class="admin-resources-logo"><i class="fa-solid fa-shield-halved"></i></div>
        <div><strong>CampusAid</strong><small>ADMIN PORTAL</small></div>
      </div>
      <nav class="admin-resources-nav">
        <a href="dashboard.aspx"><i class="fa-solid fa-house"></i> Dashboard</a>
        <a href="reports.aspx"><i class="fa-regular fa-folder"></i> Reports</a>
        <a href="resources.aspx" class="active" aria-current="page"><i class="fa-solid fa-book-open"></i> Resources</a>
        <a href="users.aspx"><i class="fa-regular fa-user"></i> Users</a>
        <a href="alerts.aspx"><i class="fa-regular fa-bell"></i> Emergency Alerts <span class="admin-resources-alert-count">3</span></a>
        <a href="announcements.aspx"><i class="fa-solid fa-triangle-exclamation"></i> Announcements</a>
        <a href="settings.aspx"><i class="fa-solid fa-phone-volume"></i> Settings</a>
      </nav>
      <div class="admin-resources-user">
        <i class="fa-regular fa-circle-user"></i>
        <div><strong>Sudarshan Bhul</strong><small>System Administrator</small></div>
      </div>
    </aside>

    <div class="admin-resources-main">
      <header class="admin-resources-topbar">
        <div>
          <h1>Emergency Resources &amp; Protocols</h1>
          <p>Update listings, modify contact extensions, and manage vital health and safety documents.</p>
        </div>
        <div class="admin-resources-top-actions">
          <span class="admin-resources-system">● &nbsp;SYSTEM STATUS: OPERATIONAL</span>
          <span class="admin-resources-hotline"><i class="fa-solid fa-phone-volume"></i> EMERGENCY LINE: EXT. 9111</span>
        </div>
      </header>

      <main class="admin-resource-content">
        <asp:Label ID="StatusMessage" runat="server" CssClass="admin-resource-message" EnableViewState="false" />

        <asp:Panel ID="ResourceEditor" runat="server" CssClass="admin-resource-editor" Visible="false">
          <h3><asp:Literal ID="ResourceEditorHeading" runat="server" /></h3>
          <div class="admin-resource-editor-fields">
            <label>Resource name
              <asp:TextBox ID="ResourceTitle" runat="server" MaxLength="120" />
            </label>
            <label>Category
              <asp:DropDownList ID="ResourceCategory" runat="server">
                <asp:ListItem>Clinic</asp:ListItem>
                <asp:ListItem>Security</asp:ListItem>
                <asp:ListItem>Support</asp:ListItem>
              </asp:DropDownList>
            </label>
            <label>Description
              <asp:TextBox ID="ResourceDescription" runat="server" TextMode="MultiLine" MaxLength="500" />
            </label>
            <label>Contact extension
              <asp:TextBox ID="ResourceExtension" runat="server" MaxLength="30" />
            </label>
          </div>
          <div class="admin-resource-editor-actions">
            <asp:Button ID="SaveResourceButton" runat="server" Text="Save Resource" CssClass="admin-resource-primary-btn" OnClick="SaveResource_Click" />
            <asp:Button ID="CancelResourceButton" runat="server" Text="Cancel" CssClass="admin-resource-outline-btn" CausesValidation="false" OnClick="CancelResource_Click" />
          </div>
          <asp:HiddenField ID="EditingResourceId" runat="server" />
        </asp:Panel>

        <section class="admin-resource-section">
          <div class="admin-resource-section-heading">
            <h2>Emergency Resource Listings</h2>
            <asp:Button ID="AddResourceButton" runat="server" Text="Add New Resource" CssClass="admin-resource-primary-btn" CausesValidation="false" OnClick="AddResource_Click" />
          </div>
          <div class="admin-resource-grid">
            <asp:Repeater ID="ResourcesRepeater" runat="server" OnItemCommand="Resources_ItemCommand">
              <ItemTemplate>
                <article class="admin-resource-card">
                  <div class="admin-resource-card-top">
                    <span class='admin-resource-tag <%# GetCategoryCss(Eval("Category")) %>'><%#: Eval("Category") %></span>
                    <div class="admin-resource-card-actions">
                      <asp:LinkButton runat="server" CssClass="admin-resource-icon-btn" CommandName="EditResource" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" aria-label="Edit resource" ToolTip="Edit resource"><i class="fa-regular fa-pen-to-square"></i></asp:LinkButton>
                      <asp:LinkButton runat="server" CssClass="admin-resource-icon-btn danger" CommandName="DeleteResource" CommandArgument='<%# Eval("Id") %>' CausesValidation="false" OnClientClick="return confirm('Delete this resource?');" aria-label="Delete resource" ToolTip="Delete resource"><i class="fa-solid fa-triangle-exclamation"></i></asp:LinkButton>
                    </div>
                  </div>
                  <h3><%#: Eval("Title") %></h3>
                  <p><%#: Eval("Description") %></p>
                  <span class="admin-resource-extension">EXT. <%#: Eval("Extension") %></span>
                </article>
              </ItemTemplate>
              <FooterTemplate>
                <asp:Panel runat="server" Visible="<%# ResourcesRepeater.Items.Count == 0 %>"><p>No resources available.</p></asp:Panel>
              </FooterTemplate>
            </asp:Repeater>
          </div>
        </section>

        <asp:Panel ID="ProtocolEditor" runat="server" CssClass="admin-resource-editor" Visible="false">
          <h3>Edit Protocol</h3>
          <div class="admin-resource-editor-fields">
            <label>Protocol title<asp:TextBox ID="ProtocolTitle" runat="server" MaxLength="120" /></label>
            <label>Category<asp:TextBox ID="ProtocolCategory" runat="server" MaxLength="40" /></label>
          </div>
          <div class="admin-resource-editor-actions">
            <asp:Button ID="SaveProtocolButton" runat="server" Text="Save Protocol" CssClass="admin-resource-primary-btn" OnClick="SaveProtocol_Click" />
            <asp:Button ID="CancelProtocolButton" runat="server" Text="Cancel" CssClass="admin-resource-outline-btn" CausesValidation="false" OnClick="CancelProtocol_Click" />
          </div>
          <asp:HiddenField ID="EditingProtocolId" runat="server" />
        </asp:Panel>

        <section class="admin-resource-section">
          <div class="admin-resource-section-heading">
            <h2>Emergency Response Protocols</h2>
            <asp:Button ID="UploadProtocolButton" runat="server" Text="Upload Protocol Document" CssClass="admin-resource-outline-btn" CausesValidation="false" OnClick="UploadProtocol_Click" />
            <asp:FileUpload ID="ProtocolFile" runat="server" accept=".pdf,application/pdf" />
          </div>
          <div class="admin-resource-table-wrap">
            <table class="admin-resource-table">
              <thead><tr><th>Protocol Title</th><th>Category Tag</th><th>Last Updated</th><th>Format</th><th>Actions</th></tr></thead>
              <tbody>
                <asp:Repeater ID="ProtocolsRepeater" runat="server" OnItemCommand="Protocols_ItemCommand">
                  <ItemTemplate>
                    <tr>
                      <td><%#: Eval("Title") %></td>
                      <td><span class='admin-protocol-tag <%# GetCategoryCss(Eval("Category")) %>'><%#: Eval("Category") %></span></td>
                      <td><%#: Eval("Updated") %></td>
                      <td><%#: Eval("Format") %></td>
                      <td>
                        <asp:LinkButton runat="server" CssClass="admin-resource-edit-btn" CommandName="EditProtocol" CommandArgument='<%# Eval("Id") %>' CausesValidation="false">Edit</asp:LinkButton>
                        <asp:HyperLink runat="server" CssClass="admin-resource-edit-btn" Visible='<%# HasProtocolFile(Eval("StoredFileName")) %>' NavigateUrl='<%# GetProtocolDownloadUrl(Eval("StoredFileName")) %>'>Download</asp:HyperLink>
                      </td>
                    </tr>
                  </ItemTemplate>
                  <FooterTemplate>
                    <tr runat="server" visible="<%# ProtocolsRepeater.Items.Count == 0 %>"><td colspan="5">No protocols available.</td></tr>
                  </FooterTemplate>
                </asp:Repeater>
              </tbody>
            </table>
          </div>
        </section>
        <p class="admin-resource-demo-note">Emergency contacts and protocols should be verified with the university before operational use.</p>
      </main>
    </div>
  </div>
</form>
</body>
</html>
