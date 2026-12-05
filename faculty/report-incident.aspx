<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="report-incident.aspx.cs" Inherits="CampusAid.Web.Page_faculty_report_incident" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Report Incident | CampusAid Faculty</title>
    <style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: #f7f9fc;
    color: #0f172a;
    line-height: 1.5;
}

.faculty-layout {
    display: flex;
    min-height: 100vh;
}

/* SIDEBAR */

.sidebar {
    width: 280px;
    flex-shrink: 0;
    background: #0f172a;
    color: white;
    padding: 26px 24px;
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 38px;
}

.brand-logo {
    width: 40px;
    height: 40px;
    display: grid;
    place-items: center;
    border-radius: 9px;
    background: #e32227;
    font-size: 24px;
}

.brand h2 {
    font-size: 20px;
}

.brand small {
    color: #94a3b8;
    font-size: 10px;
}

.sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 6px;
}

.nav-link {
    display: flex;
    align-items: center;
    gap: 16px;
    padding: 14px 16px;
    text-decoration: none;
    color: #94a3b8;
    font-size: 14px;
    border-radius: 9px;
}

.nav-link span {
    width: 20px;
    font-size: 20px;
}

.nav-link:hover,
.nav-link.active {
    background: #1e293b;
    color: white;
}

.nav-count {
    margin-left: auto;
    background: #e32227;
    border-radius: 50%;
    padding: 4px 8px;
    font-size: 11px;
    color: white;
}

.sidebar-user {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-top: 38px;
    padding-top: 22px;
    border-top: 1px solid #243044;
}

.user-avatar {
    font-size: 28px;
    color: #3b82f6;
}

.sidebar-user strong {
    display: block;
    font-size: 14px;
}

.sidebar-user small {
    display: block;
    color: #94a3b8;
    margin-top: 5px;
    font-size: 12px;
}

/* MAIN AREA */

.main-area {
    flex: 1;
    min-width: 0;
}

.topbar {
    background: white;
    border-bottom: 1px solid #dce4ef;
    padding: 20px 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    min-height: 100px;
}

.topbar h1 {
    font-size: 26px;
    margin-bottom: 7px;
}

.topbar p {
    color: #64748b;
    font-size: 14px;
}

.header-actions {
    display: flex;
    align-items: center;
    gap: 16px;
    flex-wrap: wrap;
}

.campus-status {
    color: #16a34a;
    background: #ecfdf3;
    border: 1px solid #bbf7d0;
    border-radius: 25px;
    padding: 10px 16px;
    font-size: 12px;
    white-space: nowrap;
}

.faculty-hotline {
    color: #dc2626;
    background: #fff5f5;
    border: 1px solid #fca5a5;
    border-radius: 8px;
    padding: 10px 16px;
    font-size: 12px;
    white-space: nowrap;
}

/* DASHBOARD */

.dashboard-content {
    padding: 40px;
}

.emergency-banner {
    background: #fff3f3;
    border: 1px solid #fca5a5;
    border-radius: 16px;
    padding: 26px;
    display: flex;
    align-items: center;
    gap: 26px;
}

.emergency-icon {
    width: 54px;
    height: 54px;
    background: #e32227;
    color: white;
    border-radius: 50%;
    display: grid;
    place-items: center;
    font-size: 28px;
    flex-shrink: 0;
}

.emergency-description {
    flex: 1;
}

.emergency-description h2 {
    color: #dc2626;
    font-size: 20px;
    margin-bottom: 8px;
}

.emergency-description p {
    color: #475569;
    font-size: 14px;
    line-height: 1.5;
}

.emergency-button {
    background: #dc2626;
    color: white;
    border: none;
    padding: 15px 20px;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
}

.emergency-button:hover {
    background: #b91c1c;
}

.demo-notice {
    margin: 14px 0 0;
    color: #64748b;
    font-size: 12px;
}

/* STATISTICS */

.stats-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 22px;
    margin-top: 26px;
}

.stat-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 14px;
    padding: 22px;
}

.stat-card h3 {
    font-size: 12px;
    color: #64748b;
    margin-bottom: 20px;
}

.stat-card strong {
    font-size: 30px;
    display: block;
    margin-bottom: 16px;
}

.stat-card p {
    font-size: 14px;
    color: #475569;
}

.stat-red {
    color: #dc2626;
}

.stat-orange {
    color: #ea580c;
}

.stat-blue {
    color: #2563eb;
}

/* LOWER SECTION */

.dashboard-bottom {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 26px;
    margin-top: 26px;
}

.feed-column h2,
.dispatch-card h2 {
    font-size: 18px;
    margin-bottom: 18px;
}

.feed-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 14px;
    padding: 18px;
    margin-bottom: 14px;
}

.feed-meta {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 12px;
}

.feed-meta small {
    color: #64748b;
    font-size: 12px;
}

.tag-critical,
.tag-warning {
    font-size: 11px;
    font-weight: bold;
    border-radius: 5px;
    padding: 5px 8px;
}

.tag-critical {
    color: #dc2626;
    background: #fff1f2;
    border: 1px solid #fca5a5;
}

.tag-warning {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.feed-card h3 {
    font-size: 15px;
    margin-bottom: 12px;
}

.feed-card p {
    color: #475569;
    font-size: 14px;
    line-height: 1.5;
}

.dispatch-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    padding: 24px;
    align-self: start;
}

.dispatch-card h2 {
    padding-bottom: 18px;
    border-bottom: 1px solid #e2e8f0;
}

.dispatch-links {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.dispatch-links a,
.dispatch-links button {
    display: block;
    width: 100%;
    padding: 16px;
    border: none;
    border-radius: 9px;
    background: #f7f9fc;
    color: #0f172a;
    font-size: 14px;
    font-weight: bold;
    text-decoration: none;
    text-align: left;
    cursor: pointer;
    font-family: inherit;
}

.dispatch-links a:hover,
.dispatch-links button:hover {
    background: #e2e8f0;
}

/* RESPONSIVE */

@media (max-width: 1200px) {
    .stats-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .dashboard-bottom {
        grid-template-columns: 1fr;
    }

    .topbar {
        flex-wrap: wrap;
    }
}

@media (max-width: 800px) {
    .faculty-layout {
        flex-direction: column;
    }

    .sidebar {
        width: 100%;
    }
    
    .sidebar-nav {
        flex-direction: row;
        overflow-x: auto;
    }

    .nav-link {
        white-space: nowrap;
    }

    .dashboard-content {
        padding: 20px;
    }

    .topbar {
        padding: 20px;
    }

    .topbar h1 {
        font-size: 22px;
    }

    .emergency-banner {
        flex-wrap: wrap;
    }

    .stats-grid {
        grid-template-columns: 1fr;
    }
}



/* =====================================
   FACULTY EMERGENCY ALERTS PAGE
===================================== */

.faculty-alerts-content {
    padding: 40px;
}

/* SEARCH TOOLBAR */

.alerts-toolbar {
    display: flex;
    align-items: center;
    gap: 15px;
    padding: 10px 12px;
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 13px;
    margin-bottom: 24px;
}

.alerts-search {
    display: flex;
    align-items: center;
    gap: 14px;
    flex: 1;
    min-width: 0;
}

.search-symbol {
    font-size: 29px;
    color: #64748b;
    padding-left: 3px;
}

.alerts-search input {
    width: 100%;
    padding: 10px 0;
    border: none;
    outline: none;
    font-size: 14px;
    color: #0f172a;
    background: transparent;
}

.alerts-search input::placeholder {
    color: #64748b;
}

.alerts-toolbar select {
    padding: 11px 14px;
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 8px;
    color: #475569;
    font-weight: 600;
    cursor: pointer;
}

/* ALERT CARDS */

.faculty-alert-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 17px;
    padding: 24px;
    margin-bottom: 16px;
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    gap: 25px;
}

.faculty-alert-card.critical-alert {
    border-color: #ff9292;
}

.faculty-alert-body {
    flex: 1;
    min-width: 0;
}

.alert-meta {
    display: flex;
    align-items: center;
    gap: 12px;
    flex-wrap: wrap;
    margin-bottom: 14px;
}

.alert-label {
    font-size: 12px;
    font-weight: bold;
    padding: 5px 11px;
    border-radius: 5px;
    white-space: nowrap;
}

.critical-label {
    color: #dc2626;
    background: #fff1f2;
    border: 1px solid #fca5a5;
}

.warning-label {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.info-label {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.alert-issued {
    font-size: 13px;
    color: #64748b;
}

.faculty-alert-body h2 {
    font-size: 19px;
    line-height: 1.4;
    margin-bottom: 12px;
    color: #0f172a;
}

.faculty-alert-body p {
    color: #475569;
    font-size: 14px;
    line-height: 1.45;
    margin-bottom: 14px;
}

.alert-location {
    display: flex;
    align-items: center;
    gap: 9px;
    color: #475569;
    font-size: 13px;
}

.alert-location span {
    color: #64748b;
}

/* ACTION BUTTONS */

.alert-action {
    min-width: 140px;
    padding: 13px 18px;
    background: white;
    border: 1px solid #dce4ef;
    color: #475569;
    font-size: 13px;
    font-weight: bold;
    border-radius: 8px;
    cursor: pointer;
}

.alert-action:hover {
    background: #f1f5f9;
}

.alert-action.critical-action {
    background: #dc2626;
    border-color: #dc2626;
    color: white;
}

.alert-action.critical-action:hover {
    background: #b91c1c;
}

.faculty-alert-card.is-read {
    opacity: 0.72;
}

.faculty-alert-card.is-read .alert-action {
    background: #ecfdf5;
    border-color: #bbf7d0;
    color: #15803d;
}

.alert-action:disabled {
    cursor: default;
}

.no-alerts-message {
    text-align: center;
    padding: 40px;
    color: #64748b;
}

.no-alerts-message[hidden] {
    display: none;
}

.alerts-demo-note {
    font-size: 12px;
    color: #64748b;
    margin-top: 20px;
}

/* RESPONSIVE */

@media (max-width: 900px) {
    .faculty-alerts-content {
        padding: 22px;
    }

    .faculty-alert-card {
        flex-direction: column;
    }

    .alert-action {
        align-self: flex-start;
    }
}

@media (max-width: 600px) {
    .alerts-toolbar {
        flex-direction: column;
        align-items: stretch;
    }

    .alerts-toolbar select {
        width: 100%;
    }

    .faculty-alert-body h2 {
        font-size: 17px;
    }
}



/* ====================================
   FACULTY REPORT INCIDENT PAGE
==================================== */

.faculty-report-content {
    padding: 40px;
}

.faculty-report-card {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 17px;
    padding: 32px;
}

.faculty-report-card h2 {
    font-size: 19px;
    color: #0f172a;
    margin: 0 0 26px;
    font-weight: 750;
}

/* FORM */

.faculty-report-card .form-group {
    margin-bottom: 25px;
}

.faculty-report-card .form-group > label {
    display: block;
    font-size: 14px;
    font-weight: 600;
    color: #475569;
    margin-bottom: 9px;
}

.faculty-report-card input[type="text"],
.faculty-report-card input[type="number"],
.faculty-report-card textarea {
    width: 100%;
    border: 1px solid #dce4ef;
    border-radius: 8px;
    background: #ffffff;
    padding: 13px 14px;
    font-size: 14px;
    font-family: inherit;
    color: #0f172a;
    outline: none;
    box-sizing: border-box;
}

.faculty-report-card textarea {
    resize: vertical;
    min-height: 105px;
    line-height: 1.5;
}

.faculty-report-card input:focus,
.faculty-report-card textarea:focus {
    border-color: #2563eb;
}

/* INCIDENT TYPE */

.incident-type-grid {
    display: grid;
    grid-template-columns: repeat(4, minmax(0, 1fr));
    gap: 12px;
}

.incident-type-option {
    position: relative;
    cursor: pointer;
}

.incident-type-option input {
    position: absolute;
    opacity: 0;
    width: 1px;
    height: 1px;
}

.incident-type-option span {
    display: flex;
    align-items: center;
    justify-content: center;
    min-height: 44px;
    padding: 10px;
    border: 1px solid #dce4ef;
    border-radius: 8px;
    color: #475569;
    font-size: 13px;
    font-weight: 600;
    text-align: center;
    box-sizing: border-box;
}

.incident-type-option input:checked + span {
    background: #fff1f2;
    border-color: #ff9292;
    color: #dc2626;
}

.incident-type-option input:focus-visible + span {
    outline: 3px solid #93c5fd;
    outline-offset: 2px;
}

/* TWO COLUMN LAYOUT */

.report-two-columns {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 25px;
}

.location-input {
    position: relative;
}

.location-input input {
    padding-right: 42px !important;
}

.location-input span {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #64748b;
}

/* TOGGLE CARDS */

.report-options {
    margin: 8px 0 25px;
}

.report-toggle-card {
    display: flex;
    align-items: center;
    gap: 12px;
    border: 1px solid #dce4ef;
    border-radius: 9px;
    padding: 16px;
    cursor: pointer;
    min-height: 68px;
    box-sizing: border-box;
}

.report-toggle-card input {
    position: absolute;
    opacity: 0;
    width: 1px;
    height: 1px;
}

.toggle-switch {
    position: relative;
    flex-shrink: 0;
    width: 39px;
    height: 22px;
    background: #cbd5e1;
    border-radius: 30px;
    transition: background 0.2s;
}

.toggle-switch::after {
    content: "";
    position: absolute;
    width: 18px;
    height: 18px;
    top: 2px;
    left: 2px;
    border-radius: 50%;
    background: white;
    transition: transform 0.2s;
}

.report-toggle-card input:checked + .toggle-switch {
    background: #dc2626;
}

.report-toggle-card input:checked +
.toggle-switch::after {
    transform: translateX(17px);
}

.report-toggle-card input:focus-visible +
.toggle-switch {
    outline: 3px solid #93c5fd;
    outline-offset: 3px;
}

.toggle-description {
    display: flex;
    flex-direction: column;
    gap: 4px;
}

.toggle-description strong {
    font-size: 13px;
    color: #0f172a;
}

.toggle-description small {
    font-size: 11px;
    color: #64748b;
    line-height: 1.4;
}

/* BUTTONS */

.report-form-actions {
    display: flex;
    justify-content: flex-end;
    gap: 16px;
    margin-top: 22px;
}

.discard-report-btn,
.submit-faculty-report-btn {
    padding: 13px 24px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    font-family: inherit;
}

.discard-report-btn {
    background: white;
    border: 1px solid #dce4ef;
    color: #475569;
}

.submit-faculty-report-btn {
    background: #dc2626;
    border: 1px solid #dc2626;
    color: white;
}

.submit-faculty-report-btn:hover {
    background: #b91c1c;
}

.discard-report-btn:hover {
    background: #f1f5f9;
}

.faculty-report-message {
    margin-top: 15px;
    font-size: 14px;
    font-weight: 600;
}

.faculty-report-message.success {
    color: #15803d;
}

.faculty-report-message.error {
    color: #dc2626;
}

.report-demo-disclaimer {
    font-size: 12px;
    color: #64748b;
    margin-top: 14px;
}

/* RESPONSIVE */

@media (max-width: 1050px) {
    .incident-type-grid {
        grid-template-columns: repeat(2, 1fr);
    }
}

@media (max-width: 700px) {
    .faculty-report-content {
        padding: 20px;
    }

    .faculty-report-card {
        padding: 20px;
    }

    .report-two-columns {
        grid-template-columns: 1fr;
        gap: 0;
    }

    .report-options {
        gap: 12px;
    }

    .report-form-actions {
        flex-direction: column;
    }

    .report-form-actions button {
        width: 100%;
    }
}



/* ======================================
   FACULTY REPORTS PAGE
====================================== */

.faculty-reports-content {
    padding: 40px;
}

.incident-database-card {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 17px;
    overflow: hidden;
}

/* TOOLBAR */

.database-toolbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    padding: 20px 22px;
    border-bottom: 1px solid #e2e8f0;
}

.database-title {
    display: flex;
    align-items: center;
    gap: 16px;
    flex-wrap: wrap;
}

.database-title h2 {
    font-size: 18px;
    font-weight: 700;
    color: #0f172a;
    margin: 0;
}

.faculty-access-badge {
    padding: 3px 8px;
    border: 1px solid #bfdbfe;
    background: #eff6ff;
    color: #2563eb;
    border-radius: 4px;
    font-size: 11px;
    font-weight: 700;
}

.database-actions {
    display: flex;
    align-items: center;
    gap: 12px;
}

.database-actions select,
.database-actions button {
    padding: 10px 15px;
    border: 1px solid #dce4ef;
    border-radius: 7px;
    background: #ffffff;
    color: #475569;
    font-size: 13px;
    font-family: inherit;
    cursor: pointer;
}

.database-actions button:hover {
    background: #f1f5f9;
}

/* TABLE */

.incident-table-wrapper {
    width: 100%;
    overflow-x: auto;
}

.incident-records-table {
    width: 100%;
    border-collapse: collapse;
    text-align: left;
    font-size: 13px;
    min-width: 900px;
}

.incident-records-table thead {
    background: #f8fafc;
}

.incident-records-table th {
    padding: 15px 22px;
    color: #64748b;
    font-size: 12px;
    font-weight: 700;
    white-space: nowrap;
}

.incident-records-table td {
    padding: 17px 22px;
    border-top: 1px solid #e2e8f0;
    color: #475569;
    vertical-align: middle;
}

.incident-records-table td:first-child {
    font-weight: 700;
    color: #0f172a;
}

.incident-records-table td:nth-child(3) {
    color: #0f172a;
}

.incident-records-table tbody tr:hover {
    background: #f8fafc;
}

/* BADGES */

.incident-status,
.incident-severity {
    display: inline-block;
    min-width: 105px;
    padding: 3px 9px;
    text-align: center;
    border-radius: 4px;
    font-size: 11px;
    font-weight: 700;
    white-space: nowrap;
    box-sizing: border-box;
}

.incident-status.dispatching {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.incident-status.investigating,
.incident-status.submitted {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.incident-status.resolved {
    color: #16a34a;
    background: #f0fdf4;
    border: 1px solid #bbf7d0;
}

.incident-severity.high {
    color: #dc2626;
    background: #fff1f2;
    border: 1px solid #fca5a5;
}

.incident-severity.medium {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.incident-severity.low {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.faculty-reports-empty {
    padding: 25px;
    text-align: center;
    color: #64748b;
}

.faculty-reports-demo-note {
    padding: 10px 22px 16px;
    font-size: 11px;
    color: #64748b;
}

/* RESPONSIVE */

@media (max-width: 900px) {
    .faculty-reports-content {
        padding: 24px;
    }

    .database-toolbar {
        flex-direction: column;
        align-items: flex-start;
    }

    .database-actions {
        width: 100%;
    }
}

@media (max-width: 600px) {
    .faculty-reports-content {
        padding: 15px;
    }

    .database-actions {
        flex-wrap: wrap;
    }
}



/* ==========================================
   FACULTY SAFETY RESOURCE DIRECTORY
========================================== */

.faculty-resource-content {
    padding: 40px;
}

.faculty-resource-layout {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 26px;
    align-items: start;
}

.faculty-resource-left,
.faculty-resource-right {
    min-width: 0;
}

/* SECTION HEADINGS */

.resource-section-heading {
    font-size: 18px;
    font-weight: 700;
    color: #0f172a;
    margin: 0 0 22px;
}

/* CONTACT CARDS */

.resource-contact-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
}

.resource-contact-card {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 14px;
    padding: 21px;
}

.resource-contact-heading {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 14px;
}

.resource-icon {
    width: 36px;
    height: 36px;
    border-radius: 9px;
    background: #eff6ff;
    color: #2563eb;
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 23px;
    font-weight: 700;
    flex-shrink: 0;
}

.resource-contact-heading h3 {
    margin: 0;
    font-size: 16px;
    color: #0f172a;
}

.resource-contact-card p {
    font-size: 14px;
    line-height: 1.5;
    color: #475569;
    margin: 0 0 12px;
}

.resource-phone {
    display: inline-block;
    color: #2563eb;
    font-size: 14px;
    font-weight: 600;
    text-decoration: none;
}

.resource-phone:hover {
    text-decoration: underline;
}

/* PROTOCOL ACCORDION */

.resource-protocol-heading {
    margin-top: 26px;
}

.resource-protocol-list {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.resource-protocol {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 13px;
    overflow: hidden;
}

.resource-protocol summary {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 18px 17px;
    cursor: pointer;
    color: #0f172a;
    font-size: 14px;
    font-weight: 700;
    list-style: none;
}

.resource-protocol summary::-webkit-details-marker {
    display: none;
}

.resource-protocol summary:hover {
    background: #f8fafc;
}

.protocol-symbol {
    color: #64748b;
    margin-left: 12px;
}

.protocol-body {
    padding: 0 17px 17px;
    color: #475569;
    font-size: 14px;
    line-height: 1.6;
}

/* MAP CARD */

.evacuation-map-card {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 17px;
    padding: 24px;
}

.evacuation-map-card h2 {
    font-size: 18px;
    font-weight: 700;
    color: #0f172a;
    margin: 0;
}

.resource-map-divider {
    height: 1px;
    background: #e2e8f0;
    margin: 18px 0;
}

.resource-map-placeholder {
    width: 100%;
    min-height: 205px;
    border-radius: 11px;
    background: #f1f5f9;
    overflow: hidden;
    display: flex;
    justify-content: center;
    align-items: center;
}

.resource-map-placeholder img {
    width: 100%;
    height: 205px;
    object-fit: cover;
    display: block;
}

.resource-map-placeholder p {
    text-align: center;
    color: #64748b;
    padding: 20px;
    font-size: 13px;
}

.evacuation-map-card h3 {
    margin: 18px 0 6px;
    font-size: 15px;
    color: #0f172a;
}

.resource-map-description {
    font-size: 13px;
    color: #64748b;
    line-height: 1.5;
    margin-bottom: 17px;
}

.resource-download-button {
    width: 100%;
    padding: 13px 16px;
    border: none;
    border-radius: 7px;
    background: #0f172a;
    color: white;
    font-weight: 600;
    font-size: 14px;
    cursor: pointer;
}

.resource-download-button:hover {
    background: #1e293b;
}

.resource-download-button:disabled {
    opacity: 0.6;
    cursor: not-allowed;
}

.resource-map-notice {
    font-size: 11px;
    color: #64748b;
    margin-top: 12px;
}

/* RESPONSIVE */

@media (max-width: 1100px) {
    .faculty-resource-layout {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 700px) {
    .faculty-resource-content {
        padding: 20px;
    }

    .resource-contact-grid {
        grid-template-columns: 1fr;
    }

    .evacuation-map-card {
        padding: 18px;
    }
}



/* ==========================================
   FACULTY PROFILE & PREFERENCES
========================================== */

.faculty-profile-content {
    padding: 40px;
    background: #f7f9fc;
    min-height: calc(100vh - 110px);
}

.faculty-profile-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 26px;
    align-items: start;
}

/* PROFILE CARD */

.faculty-profile-card {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 17px;
    padding: 32px;
}

.faculty-profile-identity {
    display: flex;
    align-items: center;
    gap: 24px;
}

.faculty-profile-avatar {
    color: #3b82f6;
    font-size: 38px;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 28px;
    flex-shrink: 0;
}

.faculty-profile-person h2 {
    margin: 0 0 7px;
    font-size: 22px;
    font-weight: 700;
    color: #0f172a;
}

.faculty-profile-person p {
    font-size: 14px;
    color: #64748b;
    margin: 0 0 8px;
}

.faculty-certified {
    display: inline-block;
    background: #ecfdf3;
    border: 1px solid #bbf7d0;
    color: #16a34a;
    border-radius: 4px;
    padding: 3px 8px;
    font-size: 11px;
    font-weight: 700;
}

/* DIVIDER */

.faculty-profile-divider {
    height: 1px;
    background: #e2e8f0;
    margin: 25px 0;
}

/* PROFILE INFORMATION */

.faculty-profile-fields {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 24px;
}

.faculty-profile-field label {
    display: block;
    color: #475569;
    font-size: 13px;
    font-weight: 600;
    margin-bottom: 8px;
}

.faculty-profile-value {
    background: #f7f9fc;
    border-radius: 9px;
    padding: 14px;
    color: #0f172a;
    font-size: 14px;
    overflow-wrap: anywhere;
}

/* NOTIFICATIONS */

.faculty-notification-section {
    margin-top: 26px;
}

.faculty-notification-section h3 {
    color: #475569;
    font-size: 13px;
    margin: 0 0 9px;
    font-weight: 600;
}

.faculty-notification-options {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 20px;
}

.faculty-notification-item {
    display: inline-flex;
    align-items: center;
    gap: 7px;
    font-size: 13px;
    color: #0f172a;
    cursor: pointer;
}

.faculty-notification-item input {
    position: absolute;
    opacity: 0;
    width: 1px;
    height: 1px;
}

.faculty-switch {
    position: relative;
    display: inline-block;
    width: 30px;
    height: 17px;
    border-radius: 20px;
    background: #cbd5e1;
    transition: background 0.2s;
}

.faculty-switch::after {
    content: "";
    position: absolute;
    width: 13px;
    height: 13px;
    top: 2px;
    left: 2px;
    border-radius: 50%;
    background: white;
    transition: transform 0.2s;
}

.faculty-notification-item input:checked + .faculty-switch {
    background: #16a34a;
}

.faculty-notification-item input:checked + .faculty-switch::after {
    transform: translateX(13px);
}

.faculty-notification-item input:focus-visible + .faculty-switch {
    outline: 2px solid #2563eb;
    outline-offset: 3px;
}

.faculty-preference-message {
    font-size: 12px;
    color: #16a34a;
    margin: 10px 0 0;
    min-height: 16px;
}

/* EMERGENCY DUTIES */

.faculty-duties-card {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 17px;
    padding: 24px;
}

.faculty-duties-card h2 {
    color: #0f172a;
    font-size: 17px;
    font-weight: 700;
    margin: 0;
}

.faculty-duties-divider {
    height: 1px;
    background: #e2e8f0;
    margin: 18px 0;
}

.faculty-duty-item {
    background: #f7f9fc;
    border-radius: 11px;
    padding: 15px;
    margin-bottom: 14px;
}

.faculty-duty-item:last-child {
    margin-bottom: 0;
}

.faculty-duty-item h3 {
    font-size: 14px;
    color: #0f172a;
    margin: 0 0 6px;
    font-weight: 700;
}

.faculty-duty-item p {
    font-size: 13px;
    color: #475569;
    line-height: 1.45;
    margin: 0;
}

/* LOGOUT */

.faculty-logout-button {
    width: 100%;
    border: none;
    border-radius: 8px;
    background: #1e293b;
    color: #ef2424;
    text-align: left;
    padding: 14px 17px;
    font-size: 14px;
    font-weight: 700;
    cursor: pointer;
}

.faculty-logout-button:hover {
    background: #334155;
}

/* RESPONSIVE */

@media (max-width: 1100px) {
    .faculty-profile-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 700px) {
    .faculty-profile-content {
        padding: 20px;
    }

    .faculty-profile-card {
        padding: 22px;
    }

    .faculty-profile-fields {
        grid-template-columns: 1fr;
    }

    .faculty-profile-identity {
        gap: 15px;
    }
}

</style>
</head>
<body>
<form id="facultyForm" runat="server">

<div class="faculty-layout">

    <!-- SIDEBAR -->
    <aside class="sidebar">

        <div class="brand">
            <div class="brand-logo">♙</div>
            <div>
                <h2>CampusAid</h2>
                <small>FACULTY PORTAL</small>
            </div>
        </div>

        <nav class="sidebar-nav">

            <a href="dashboard.aspx" class="nav-link">
                <span>⌂</span> Dashboard
            </a>

            <a href="emergency-alerts.aspx" class="nav-link">
                <span>♧</span> Emergency Alerts
                <b class="nav-count" id="alertCount">3</b>
            </a>

            <a href="report-incident.aspx"
               class="nav-link active">
                <span>⚠</span> Report Incident
            </a>

            <a href="reports.aspx" class="nav-link">
                <span>▱</span> Reports
            </a>

            <a href="resources.aspx" class="nav-link">
                <span>▣</span> Resources
            </a>

            <a href="profile.aspx" class="nav-link">
                <span>♙</span> Profile
            </a>

        </nav>

        <div class="sidebar-user">
            <span class="user-avatar">◎</span>
            <div>
                <strong>Manab Roy</strong>
                <small>Faculty ID: F-2840</small>
            </div>
        </div>

    </aside>

    <!-- MAIN -->
    <div class="main-area">

        <!-- HEADER -->
        <header class="topbar">

            <div>
                <h1>Submit Incident Report</h1>
                <p>
                    Report safety anomalies, classroom medical
                    crises, or hazard breaches immediately.
                </p>
            </div>

            <div class="header-actions">
                <span class="campus-status">
                    ● CAMPUS STATUS: NORMAL
                </span>

                <span class="faculty-hotline">
                    ☎ FACULTY HOTLINE: EXT. 9111
                </span>
            </div>

        </header>

        <!-- PAGE CONTENT -->
        <main class="faculty-report-content">

            <section class="faculty-report-card">

                <h2>FACULTY RISK INTAKE FORM</h2>

                <div id="facultyIncidentForm">

                    <!-- INCIDENT TYPE -->
                    <div class="form-group">
                        <label>Incident Type</label>

                        <div class="incident-type-grid">

                            <label class="incident-type-option">
                                <input type="radio"
                                       name="incidentType"
                                       value="Medical Emergency"
                                       checked>
                                <span>☎ &nbsp; Medical Emergency</span>
                            </label>

                            <label class="incident-type-option">
                                <input type="radio"
                                       name="incidentType"
                                       value="Fire/Hazard">
                                <span>♨ &nbsp; Fire/Hazard</span>
                            </label>

                            <label class="incident-type-option">
                                <input type="radio"
                                       name="incidentType"
                                       value="Security Threat">
                                <span>⬡ &nbsp; Security Threat</span>
                            </label>

                            <label class="incident-type-option">
                                <input type="radio"
                                       name="incidentType"
                                       value="Natural Disaster">
                                <span>⚠ &nbsp; Natural Disaster</span>
                            </label>

                        </div>
                    </div>

                    <!-- LOCATION AND COUNT -->
                    <div class="report-two-columns">

                        <div class="form-group">
                            <label for="incidentBuilding">
                                Building &amp; Room Selector
                            </label>

                            <div class="location-input">
                                <input
                                    type="text"
                                    id="incidentBuilding"
                                    name="incidentBuilding"
                                    runat="server"
                                    placeholder="Sector B, Science Block 3 - Lab 402"
                                    required
                                >
                                <span>♧</span>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="affectedCount">
                                Affected Students/Personnel Count
                            </label>

                            <input
                                type="number"
                                id="affectedCount"
                                name="affectedCount"
                                runat="server"
                                placeholder="Number of affected individuals"
                                min="0"
                                step="1"
                                required
                            >
                        </div>

                    </div>

                    <!-- DESCRIPTION -->
                    <div class="form-group">
                        <label for="incidentDescription">
                            Detailed Description of the Situation
                        </label>

                        <textarea
                            id="incidentDescription"
                            name="incidentDescription"
                            runat="server"
                            rows="4"
                            minlength="15"
                            placeholder="Describe what happened, any hazards, injuries, evacuations, or assistance needed..."
                            required
                        ></textarea>
                    </div>

                    <!-- OPTIONS -->
                    <div class="report-two-columns report-options">

                        <label class="report-toggle-card">
                            <input
                                type="checkbox"
                                id="emergencyOverride"
                                name="emergencyOverride"
                                runat="server"
                                checked
                            >

                            <span class="toggle-switch"></span>

                            <span class="toggle-description">
                                <strong>
                                    Emergency Priority Override
                                </strong>
                                <small>
                                    Request priority handling for
                                    this incident.
                                </small>
                            </span>
                        </label>

                        <label class="report-toggle-card">
                            <input
                                type="checkbox"
                                id="notifyAdministration"
                                name="notifyAdministration"
                                runat="server"
                                checked
                            >

                            <span class="toggle-switch"></span>

                            <span class="toggle-description">
                                <strong>
                                    Notify Department Administration
                                </strong>
                                <small>
                                    Request notification to the Dean
                                    and department safety marshal.
                                </small>
                            </span>
                        </label>

                    </div>

                    <!-- ACTION BUTTONS -->
                    <div class="report-form-actions">

                        <button
                            type="submit"
                            name="incidentAction"
                            value="discard"
                            class="discard-report-btn">
                            Discard Draft
                        </button>

                        <button type="submit"
                            name="incidentAction"
                            value="saveDraft"
                            class="discard-report-btn">
                            Save Draft
                        </button>

                        <button
                            type="submit"
                            name="incidentAction"
                            value="submit"
                            class="submit-faculty-report-btn">
                            Submit Report &amp; Alert Teams
                        </button>

                    </div>

                    <p id="facultyReportMessage" runat="server"
                       class="faculty-report-message"
                       role="status"
                       aria-live="polite"></p>

                    <p class="report-demo-disclaimer">
                        Frontend demonstration only. Reports are
                        saved in this browser and are not sent
                        to emergency teams or university officials.
                    </p>

                </div>

            </section>

        </main>

    </div>
</div>

</form>
</body>
</html>
