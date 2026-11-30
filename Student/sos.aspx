<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sos.aspx.cs" Inherits="CampusAid.Web.Page_Student_sos" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>SOS Emergency Assistance | CampusAid</title>
<style>

:root {
    --navy: #10182b;
    --navy-light: #202c42;
    --background: #f7f9fc;
    --white: #ffffff;
    --red: #e32125;
    --text: #111a2e;
    --muted: #657793;
    --border: #dce4ef;
    --green: #0ca74e;
}

* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, Helvetica, sans-serif;
    background: var(--background);
    color: var(--text);
    line-height: 1.5;
}

button, input, textarea, select {
    font: inherit;
}

button {
    cursor: pointer;
}

a {
    color: inherit;
}

[hidden] {
    display: none !important;
}

.dashboard-layout {
    min-height: 100vh;
    display: flex;
}

#sidebar-root {
    flex: 0 0 280px;
}

.sidebar {
    width: 280px;
    min-height: 100vh;
    background: var(--navy);
    color: white;
    padding: 32px 16px;
    display: flex;
    flex-direction: column;
}

.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 0 8px;
    margin-bottom: 35px;
    text-decoration: none;
}

.brand-icon {
    display: grid;
    place-items: center;
    width: 37px;
    height: 37px;
    border-radius: 8px;
    background: var(--red);
    font-size: 23px;
}

.brand strong {
    display: block;
    font-size: 19px;
}

.brand small {
    display: block;
    margin-top: 4px;
    font-size: 10px;
    color: #a1aec3;
}

.sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.nav-item {
    display: flex;
    align-items: center;
    gap: 14px;
    min-height: 44px;
    padding: 11px 15px;
    border-radius: 8px;
    text-decoration: none;
    color: #a0aec3;
    font-size: 14px;
}

.nav-item:hover,
.nav-item.active {
    background: var(--navy-light);
    color: white;
}

.nav-item.active {
    font-weight: bold;
}

.nav-icon {
    width: 19px;
    font-size: 21px;
    text-align: center;
}

.notification-count {
    margin-left: auto;
    background: var(--red);
    color: white;
    padding: 3px 7px;
    border-radius: 20px;
    font-size: 11px;
}

.sidebar-footer {
    display: flex;
    align-items: center;
    gap: 12px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    margin-top: 30px;
}

.avatar {
    font-size: 27px;
    color: #3785ff;
}

.sidebar-footer strong,
.sidebar-footer small {
    display: block;
}

.sidebar-footer strong {
    font-size: 14px;
}

.sidebar-footer small {
    color: #9daac0;
    font-size: 11px;
    margin-top: 4px;
}

.main-area {
    flex: 1;
    min-width: 0;
}

.topbar {
    min-height: 100px;
    background: white;
    border-bottom: 1px solid var(--border);
    padding: 25px 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
}

.header-left {
    display: flex;
    align-items: center;
    gap: 15px;
}

.header-left h1 {
    margin: 0;
    font-size: 26px;
}

.header-left p {
    color: var(--muted);
    font-size: 14px;
    margin: 7px 0 0;
}

.header-right {
    display: flex;
    align-items: center;
    gap: 16px;
}

.campus-status {
    display: flex;
    align-items: center;
    gap: 9px;
    padding: 9px 14px;
    border: 1px solid #b9f1cd;
    border-radius: 25px;
    background: #effcf3;
    color: #079b45;
    font-size: 12px;
    font-weight: bold;
    white-space: nowrap;
}

.status-dot {
    width: 8px;
    height: 8px;
    border-radius: 50%;
    background: var(--green);
}

.emergency-number {
    padding: 9px 14px;
    border: 1px solid #ff9a9a;
    border-radius: 8px;
    background: #fff5f5;
    color: var(--red);
    font-size: 12px;
    font-weight: bold;
    white-space: nowrap;
}

.menu-toggle {
    display: none;
    border: 0;
    background: transparent;
    font-size: 25px;
}

.dashboard-content {
    padding: 40px;
}

.content-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 24px;
    align-items: start;
}

.left-column {
    min-width: 0;
}

.card {
    background: white;
    border: 1px solid var(--border);
    border-radius: 13px;
    padding: 24px;
}

.card h2,
.card h3 {
    margin-top: 0;
}

.card p,
.muted {
    color: var(--muted);
    line-height: 1.5;
}

.sos-card {
    display: flex;
    align-items: center;
    gap: 24px;
    min-height: 150px;
    padding: 28px 30px;
    border: 1px solid #ff9898;
    border-radius: 15px;
    background: #fff3f3;
}

.sos-icon {
    width: 64px;
    height: 64px;
    min-width: 64px;
    border-radius: 50%;
    background: var(--red);
    color: white;
    display: grid;
    place-items: center;
    font-size: 34px;
}

.sos-details {
    flex: 1;
}

.sos-details h2 {
    color: var(--red);
    font-size: 20px;
    margin: 0 0 9px;
}

.sos-details p {
    color: #445570;
    font-size: 14px;
    line-height: 1.4;
    margin: 0;
}

.primary-button,
.danger-button {
    background: var(--navy);
    color: white;
    border: none;
    border-radius: 8px;
    padding: 12px 19px;
    font-weight: bold;
    text-decoration: none;
    display: inline-block;
    text-align: center;
}

.danger-button {
    background: var(--red);
}

.primary-button:hover {
    background: #283a58;
}

.danger-button:hover {
    background: #bd171b;
}

.outline-button {
    background: white;
    border: 1px solid var(--border);
    color: #445570;
    border-radius: 7px;
    padding: 12px 18px;
    font-weight: bold;
    text-decoration: none;
    display: inline-block;
}

.outline-button:hover {
    background: #f1f5fa;
}

.quick-actions,
.two-column,
.stats-grid {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
}

.quick-actions {
    margin-top: 20px;
}

.action-card {
    min-height: 200px;
}

.action-icon {
    font-size: 26px;
    margin-bottom: 16px;
}

.action-card h3 {
    margin: 0 0 6px;
    font-size: 16px;
}

.action-card p {
    font-size: 13px;
    min-height: 38px;
}

.alerts-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 16px;
    border-bottom: 1px solid var(--border);
    margin-bottom: 16px;
}

.alerts-header h3 {
    margin: 0;
    font-size: 16px;
}

.alerts-header span {
    color: var(--red);
    font-size: 12px;
    font-weight: bold;
}

.alert-item {
    padding: 14px;
    border-radius: 9px;
    margin-bottom: 12px;
}

.alert-item.critical {
    background: #fff2f2;
}

.alert-item.warning {
    background: #fff8ef;
}

.alert-item.info {
    background: #eff6ff;
}

.alert-meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 9px;
}

.alert-meta small {
    color: var(--muted);
}

.alert-badge {
    padding: 5px 9px;
    border-radius: 5px;
    font-size: 11px;
    font-weight: bold;
    border: 1px solid currentColor;
}

.critical-badge {
    color: #e32125;
}

.warning-badge {
    color: #e86b00;
}

.info-badge {
    color: #2563eb;
}

.alert-item h4 {
    margin: 8px 0;
    font-size: 13px;
}

.alert-item p {
    margin: 0;
    font-size: 12px;
    color: #445570;
}

.page-heading {
    margin-bottom: 25px;
}

.page-heading h2 {
    margin: 0 0 8px;
    font-size: 23px;
}

.page-heading p {
    margin: 0;
    color: var(--muted);
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    font-weight: bold;
    font-size: 14px;
    margin-bottom: 8px;
}

.form-control {
    width: 100%;
    min-height: 45px;
    padding: 12px;
    border: 1px solid var(--border);
    border-radius: 7px;
    background: white;
}

textarea.form-control {
    min-height: 125px;
    resize: vertical;
}

.form-control:focus {
    outline: 2px solid #8bb6ff;
}

.data-table {
    width: 100%;
    border-collapse: collapse;
}

.data-table th,
.data-table td {
    padding: 14px;
    border-bottom: 1px solid var(--border);
    text-align: left;
    font-size: 13px;
}

.data-table th {
    background: #f7f9fc;
}

.table-wrapper {
    overflow-x: auto;
}

.status-pill {
    display: inline-block;
    padding: 6px 10px;
    border-radius: 20px;
    font-size: 12px;
    background: #eff6ff;
    color: #2563eb;
}

.status-pill.resolved {
    background: #effcf3;
    color: #079b45;
}

.resource-list {
    display: grid;
    gap: 14px;
}

.resource-item {
    border: 1px solid var(--border);
    border-radius: 9px;
    padding: 18px;
}

.resource-item h3 {
    margin: 0 0 8px;
    font-size: 16px;
}

.resource-item p {
    margin: 0 0 12px;
    font-size: 13px;
}

.profile-avatar {
    width: 75px;
    height: 75px;
    border-radius: 50%;
    display: grid;
    place-items: center;
    background: #e9f1ff;
    color: #2563eb;
    font-size: 32px;
    margin-bottom: 20px;
}

.modal-overlay {
    position: fixed;
    inset: 0;
    z-index: 1000;
    background: rgba(0,0,0,.55);
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 20px;
}

.modal-box {
    width: 100%;
    max-width: 430px;
    padding: 30px;
    background: white;
    border-radius: 15px;
    text-align: center;
}

.modal-actions {
    display: flex;
    gap: 12px;
    justify-content: center;
    margin-top: 24px;
}

.toast {
    position: fixed;
    right: 25px;
    bottom: 25px;
    z-index: 1100;
    background: var(--navy);
    color: white;
    padding: 14px 20px;
    border-radius: 9px;
    display: none;
    max-width: 360px;
}

.toast.show {
    display: block;
}

@media (max-width: 1200px) {
    .content-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 850px) {
    #sidebar-root {
        flex: 0 0 0;
    }

    .sidebar {
        position: fixed;
        top: 0;
        left: -280px;
        z-index: 900;
        height: 100vh;
        transition: left .3s;
    }

    .sidebar.open {
        left: 0;
    }

    .menu-toggle {
        display: block;
    }

    .topbar {
        padding: 20px;
    }

    .dashboard-content {
        padding: 20px;
    }
}

@media (max-width: 600px) {
    .topbar {
        flex-direction: column;
        align-items: flex-start;
    }

    .header-right {
        flex-wrap: wrap;
    }

    .header-left h1 {
        font-size: 22px;
    }

    .dashboard-content {
        padding: 15px;
    }

    .sos-card {
        flex-direction: column;
        text-align: center;
    }

    .quick-actions,
    .two-column,
    .stats-grid {
        grid-template-columns: 1fr;
    }

    .modal-actions {
        flex-direction: column;
    }
}






/* =========================================
   SOS EMERGENCY ASSISTANCE PAGE
========================================= */

.sos-page {
    padding: 40px;
}

.sos-page-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 32px;
    align-items: start;
}

/* Main SOS Panel */

.sos-main-panel {
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    min-height: 378px;
    padding: 46px 25px 30px;
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
}

.sos-circle {
    width: 182px;
    height: 182px;
    flex-shrink: 0;
    border: none;
    border-radius: 50%;
    background: #e32125;
    color: #ffffff;
    box-shadow: 0 9px 18px rgba(227, 33, 37, 0.25);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    user-select: none;
    touch-action: none;
    transition: transform 0.15s, box-shadow 0.15s;
}

.sos-circle strong {
    font-size: 43px;
    font-weight: 800;
    line-height: 1.1;
}

.sos-circle span {
    font-size: 12px;
    margin-top: 6px;
    font-weight: bold;
}

.sos-circle:hover {
    box-shadow: 0 12px 24px rgba(227, 33, 37, 0.35);
}

.sos-circle:active,
.sos-circle.holding {
    transform: scale(0.95);
    background: #c8181d;
}

.sos-circle:focus-visible {
    outline: 3px solid #111827;
    outline-offset: 5px;
}

.sos-main-panel h2 {
    font-size: 19px;
    font-weight: 750;
    margin: 32px 0 12px;
    color: #111a2e;
}

.gps-location {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    background: #f0f3f7;
    border-radius: 8px;
    padding: 10px 15px;
    color: #445570;
    font-size: 14px;
    font-weight: bold;
}

.gps-pin {
    font-size: 15px;
}

.sos-demo-note {
    font-size: 12px;
    color: #7b879a;
    margin: 18px 0 0;
}

/* Quick Dial */

.quick-dial h2 {
    font-size: 17px;
    margin: 2px 0 17px;
    color: #111a2e;
}

.dial-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 13px;
    padding: 17px 16px;
    margin-bottom: 16px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
}

.dial-details {
    min-width: 0;
}

.dial-details h3 {
    font-size: 14px;
    margin: 0 0 6px;
    color: #111a2e;
}

.dial-details p {
    color: #657793;
    font-size: 12px;
    margin: 0 0 7px;
}

.dial-number {
    color: #e32125;
    font-weight: bold;
    font-size: 13px;
}

.dial-button {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 8px;
    padding: 12px 17px;
    color: #445570;
    font-weight: bold;
    white-space: nowrap;
}

.dial-button:hover {
    background: #f3f6fb;
}

@media (max-width: 1100px) {
    .sos-page-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 600px) {
    .sos-page {
        padding: 18px;
    }

    .sos-main-panel {
        padding: 35px 15px;
    }

    .sos-circle {
        width: 155px;
        height: 155px;
    }

    .sos-circle strong {
        font-size: 36px;
    }

    .sos-main-panel h2 {
        font-size: 16px;
    }
}







/* =====================================
   RESOURCES PAGE - COMPLETE STYLING
===================================== */

.resources-layout {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f7f9fc;
    color: #111827;
}

.resources-layout * {
    box-sizing: border-box;
}

.resources-layout .dashboard-layout {
    display: flex;
    min-height: 100vh;
    width: 100%;
}

.resources-layout .sidebar {
    width: 280px;
    min-width: 280px;
    background: #0f172a;
    color: white;
    padding: 30px 18px;
    display: flex;
    flex-direction: column;
}

.resources-layout .brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 8px 30px;
    color: white;
    text-decoration: none;
}

.resources-layout .brand-icon {
    background: #e32227;
    border-radius: 9px;
    padding: 10px;
    font-size: 22px;
}

.resources-layout .brand strong {
    display: block;
    font-size: 19px;
}

.resources-layout .brand small {
    color: #94a3b8;
    font-size: 10px;
}

.resources-layout .sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 6px;
    margin-top: 5px;
}

.resources-layout .nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #94a3b8;
    text-decoration: none;
    padding: 14px 16px;
    border-radius: 8px;
    font-size: 14px;
}

.resources-layout .nav-item:hover,
.resources-layout .nav-item.active {
    color: white;
    background: #1e293b;
}

.resources-layout .nav-icon {
    width: 20px;
    font-size: 18px;
}

.resources-layout .alert-count {
    margin-left: auto;
    background: #e32227;
    color: white;
    border-radius: 50%;
    padding: 3px 7px;
    font-size: 11px;
}

.resources-layout .sidebar-footer {
    margin-top: 35px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    display: flex;
    gap: 12px;
    align-items: center;
}

.resources-layout .avatar {
    color: #3b82f6;
    font-size: 26px;
}

.resources-layout .sidebar-footer strong {
    display: block;
    font-size: 13px;
}

.resources-layout .sidebar-footer small {
    color: #94a3b8;
    font-size: 11px;
}

.resources-layout .main-area {
    flex: 1;
    min-width: 0;
}

.resources-layout .topbar {
    min-height: 108px;
    background: white;
    border-bottom: 1px solid #dce4ef;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    gap: 20px;
}

.resources-layout .topbar h1 {
    margin: 0 0 7px;
    font-size: 26px;
    font-weight: 750;
}

.resources-layout .topbar p {
    margin: 0;
    color: #64748b;
    font-size: 14px;
}

.resources-layout .header-right {
    display: flex;
    gap: 16px;
    align-items: center;
}

.resources-layout .status-pill {
    background: #ecfdf3;
    color: #16a34a;
    border: 1px solid #bbf7d0;
    border-radius: 25px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

.resources-layout .ext-pill {
    color: #dc2626;
    background: #fff5f5;
    border: 1px solid #fca5a5;
    border-radius: 8px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

/* DIRECTORY CONTENT */

.resources-layout .resources-page {
    padding: 40px;
}

.resources-layout .directory-search {
    display: flex;
    align-items: center;
    gap: 12px;
    height: 48px;
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 12px;
    padding: 0 15px;
    margin-bottom: 25px;
}

.resources-layout .search-icon {
    font-size: 25px;
    color: #64748b;
}

.resources-layout .directory-search input {
    width: 100%;
    height: 100%;
    border: none;
    outline: none;
    background: transparent;
    color: #111827;
    font-size: 14px;
}

.resources-layout .directory-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: 24px;
}

.resources-layout .directory-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    padding: 24px;
    min-width: 0;
}

.resources-layout .directory-title {
    display: flex;
    align-items: center;
    gap: 12px;
    margin-bottom: 20px;
}

.resources-layout .directory-icon {
    display: grid;
    place-items: center;
    flex-shrink: 0;
    width: 42px;
    height: 42px;
    background: #eff5ff;
    color: #2563eb;
    border-radius: 10px;
    font-size: 25px;
}

.resources-layout .directory-title h3 {
    margin: 0;
    font-size: 16px;
}

.resources-layout .directory-info {
    display: flex;
    flex-direction: column;
    gap: 10px;
    margin-bottom: 20px;
}

.resources-layout .directory-info p {
    display: flex;
    gap: 10px;
    align-items: flex-start;
    margin: 0;
    font-size: 13px;
    color: #536681;
    line-height: 1.4;
}

.resources-layout .directory-info .phone-text {
    color: #2563eb;
    font-weight: 600;
}

.resources-layout .directory-actions {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}

.resources-layout .directory-actions button {
    min-height: 44px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: bold;
    cursor: pointer;
}

.resources-layout .resource-call {
    background: #10182b;
    color: white;
    border: 1px solid #10182b;
}

.resources-layout .resource-call:hover {
    background: #263653;
}

.resources-layout .resource-locate {
    background: white;
    color: #445570;
    border: 1px solid #dce4ef;
}

.resources-layout .resource-locate:hover {
    background: #f1f5fa;
}

.resources-layout .resource-empty {
    text-align: center;
    margin: 30px 0;
    color: #64748b;
}

.resources-layout .directory-disclaimer {
    color: #64748b;
    font-size: 12px;
    margin-top: 24px;
}

/* IMPORTANT: HIDDEN SEARCH RESULTS */

.resources-layout .directory-card[hidden],
.resources-layout .resource-empty[hidden] {
    display: none !important;
}

/* RESPONSIVE */

@media (max-width: 1250px) {
    .resources-layout .directory-grid {
        grid-template-columns: repeat(2, minmax(0, 1fr));
    }
}

@media (max-width: 850px) {
    .resources-layout .dashboard-layout {
        flex-direction: column;
    }

    .resources-layout .sidebar {
        width: 100%;
        min-width: 0;
    }

    .resources-layout .topbar {
        flex-wrap: wrap;
        padding: 20px;
    }

    .resources-layout .header-right {
        flex-wrap: wrap;
    }

    .resources-layout .resources-page {
        padding: 20px;
    }
}

@media (max-width: 600px) {
    .resources-layout .directory-grid {
        grid-template-columns: 1fr;
    }
}






/* ======================================
   REPORT INCIDENT PAGE
====================================== */

.incident-layout {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f7f9fc;
    color: #111827;
}

.incident-layout * {
    box-sizing: border-box;
}

/* MAIN LAYOUT */

.incident-layout .dashboard-layout {
    display: flex;
    min-height: 100vh;
}

.incident-layout .sidebar {
    width: 280px;
    min-width: 280px;
    background: #0f172a;
    color: white;
    padding: 30px 18px;
    display: flex;
    flex-direction: column;
}

.incident-layout .brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 8px 30px;
    color: white;
    text-decoration: none;
}

.incident-layout .brand-icon {
    background: #e32227;
    border-radius: 9px;
    padding: 10px;
    font-size: 22px;
}

.incident-layout .brand strong {
    display: block;
    font-size: 19px;
}

.incident-layout .brand small {
    color: #94a3b8;
    font-size: 10px;
}

.incident-layout .sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 6px;
    margin-top: 5px;
}

.incident-layout .nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #94a3b8;
    text-decoration: none;
    padding: 14px 16px;
    border-radius: 8px;
    font-size: 14px;
}

.incident-layout .nav-item:hover,
.incident-layout .nav-item.active {
    color: white;
    background: #1e293b;
}

.incident-layout .nav-icon {
    width: 20px;
    font-size: 18px;
}

.incident-layout .alert-count {
    margin-left: auto;
    background: #e32227;
    color: white;
    border-radius: 50%;
    padding: 3px 7px;
    font-size: 11px;
}

.incident-layout .sidebar-footer {
    margin-top: 35px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    display: flex;
    gap: 12px;
    align-items: center;
}

.incident-layout .avatar {
    color: #3b82f6;
    font-size: 26px;
}

.incident-layout .sidebar-footer strong {
    display: block;
    font-size: 13px;
}

.incident-layout .sidebar-footer small {
    color: #94a3b8;
    font-size: 11px;
}

/* HEADER */

.incident-layout .main-area {
    flex: 1;
    min-width: 0;
}

.incident-layout .topbar {
    min-height: 105px;
    background: white;
    border-bottom: 1px solid #dce4ef;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    gap: 20px;
}

.incident-layout .topbar h1 {
    margin: 0 0 7px;
    font-size: 26px;
    font-weight: 750;
}

.incident-layout .topbar p {
    margin: 0;
    color: #64748b;
    font-size: 14px;
}

.incident-layout .header-right {
    display: flex;
    align-items: center;
    gap: 16px;
}

.incident-layout .status-pill {
    background: #ecfdf3;
    color: #16a34a;
    border: 1px solid #bbf7d0;
    border-radius: 25px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

.incident-layout .ext-pill {
    color: #dc2626;
    background: #fff5f5;
    border: 1px solid #fca5a5;
    border-radius: 8px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

/* FORM CONTENT */

.incident-layout .incident-page {
    padding: 40px;
}

.incident-layout .incident-form {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    padding: 32px;
}

.incident-layout .incident-first-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 24px;
}

.incident-layout .incident-field {
    margin-bottom: 26px;
}

.incident-layout .incident-field > label:first-child {
    display: block;
    font-size: 14px;
    font-weight: bold;
    margin-bottom: 10px;
}

.incident-layout .incident-field select,
.incident-layout .incident-field input[type="text"],
.incident-layout .incident-field textarea {
    width: 100%;
    background: #f0f4f9;
    border: 1px solid transparent;
    border-radius: 9px;
    padding: 14px;
    font-family: inherit;
    font-size: 14px;
    color: #111827;
    outline: none;
}

.incident-layout .incident-field select:focus,
.incident-layout .incident-field input:focus,
.incident-layout .incident-field textarea:focus {
    border-color: #2563eb;
}

.incident-layout .incident-field textarea {
    min-height: 125px;
    resize: vertical;
}

/* SEVERITY BUTTONS */

.incident-layout .severity-options {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 8px;
}

.incident-layout .severity-option {
    cursor: pointer;
}

.incident-layout .severity-option input {
    position: absolute;
    opacity: 0;
}

.incident-layout .severity-option span {
    display: block;
    text-align: center;
    border-radius: 8px;
    padding: 12px 6px;
    font-size: 13px;
    font-weight: bold;
}

.incident-layout .critical span {
    color: #dc2626;
    background: #fff1f2;
    border: 1px solid #fca5a5;
}

.incident-layout .medium span {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.incident-layout .minor span {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.incident-layout .severity-option input:checked + span {
    box-shadow: inset 0 0 0 2px currentColor;
}

.incident-layout .severity-option input:focus-visible + span {
    outline: 3px solid #94a3b8;
    outline-offset: 3px;
}

/* LOCATION */

.incident-layout .incident-location-wrapper {
    position: relative;
}

.incident-layout .incident-location-wrapper input {
    padding-right: 45px !important;
}

.incident-layout .location-symbol {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #64748b;
    font-size: 23px;
}

/* UPLOAD */

.incident-layout .incident-upload {
    display: flex !important;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 10px;
    min-height: 120px;
    background: #f0f4f9;
    border: 1px dashed #dce4ef;
    border-radius: 9px;
    cursor: pointer;
    text-align: center;
    color: #536681;
    font-size: 13px;
}

.incident-layout .upload-camera {
    font-size: 28px;
}

.incident-layout .incident-upload small {
    color: #64748b;
    font-size: 11px;
}

.incident-layout #selectedFileName {
    color: #2563eb;
    font-size: 12px;
    overflow-wrap: anywhere;
}

/* FORM FOOTER */

.incident-layout .incident-form-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
}

.incident-layout .anonymous-container {
    display: flex;
    align-items: center;
    gap: 12px;
    cursor: pointer;
}

.incident-layout .anonymous-container input {
    position: absolute;
    opacity: 0;
}

.incident-layout .anonymous-switch {
    width: 42px;
    height: 24px;
    background: #94a3b8;
    border-radius: 20px;
    position: relative;
    flex-shrink: 0;
}

.incident-layout .anonymous-switch::after {
    content: "";
    position: absolute;
    width: 18px;
    height: 18px;
    background: white;
    border-radius: 50%;
    top: 3px;
    left: 3px;
    transition: 0.2s;
}

.incident-layout .anonymous-container input:checked + .anonymous-switch {
    background: #16a34a;
}

.incident-layout .anonymous-container input:checked + .anonymous-switch::after {
    transform: translateX(18px);
}

.incident-layout .anonymous-container input:focus-visible + .anonymous-switch {
    outline: 3px solid #94a3b8;
    outline-offset: 3px;
}

.incident-layout .anonymous-text strong {
    display: block;
    font-size: 13px;
}

.incident-layout .anonymous-text small {
    display: block;
    color: #64748b;
    font-size: 11px;
    margin-top: 4px;
}

.incident-layout .submit-report-btn {
    background: #e32125;
    color: white;
    border: none;
    padding: 15px 22px;
    border-radius: 8px;
    font-size: 13px;
    font-weight: bold;
    cursor: pointer;
}

.incident-layout .submit-report-btn:hover {
    background: #bf171b;
}

.incident-layout .incident-message {
    font-size: 13px;
    font-weight: bold;
    margin: 15px 0 0;
}

.incident-layout .incident-demo-note {
    font-size: 12px;
    color: #64748b;
    margin: 15px 0 0;
}

/* RESPONSIVE */

@media (max-width: 1100px) {
    .incident-layout .incident-first-row {
        grid-template-columns: 1fr;
    }

    .incident-layout .topbar {
        flex-wrap: wrap;
    }
}

@media (max-width: 850px) {
    .incident-layout .dashboard-layout {
        flex-direction: column;
    }

    .incident-layout .sidebar {
        width: 100%;
        min-width: 0;
    }

    .incident-layout .incident-page {
        padding: 20px;
    }

    .incident-layout .incident-form {
        padding: 20px;
    }

    .incident-layout .topbar {
        padding: 20px;
    }

    .incident-layout .header-right {
        flex-wrap: wrap;
    }

    .incident-layout .incident-form-footer {
        flex-direction: column;
        align-items: stretch;
    }
}




/* ==========================================
   MY REPORTS PAGE
========================================== */

.reports-layout {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f7f9fc;
    color: #111827;
}

.reports-layout * {
    box-sizing: border-box;
}

/* LAYOUT */

.reports-layout .dashboard-layout {
    display: flex;
    min-height: 100vh;
}

.reports-layout .sidebar {
    width: 280px;
    min-width: 280px;
    background: #0f172a;
    color: white;
    padding: 30px 18px;
    display: flex;
    flex-direction: column;
}

.reports-layout .brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 8px 30px;
    color: white;
    text-decoration: none;
}

.reports-layout .brand-icon {
    background: #e32227;
    border-radius: 9px;
    padding: 10px;
    font-size: 22px;
}

.reports-layout .brand strong {
    display: block;
    font-size: 19px;
}

.reports-layout .brand small {
    color: #94a3b8;
    font-size: 10px;
}

.reports-layout .sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 6px;
    margin-top: 5px;
}

.reports-layout .nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #94a3b8;
    text-decoration: none;
    padding: 14px 16px;
    border-radius: 8px;
    font-size: 14px;
}

.reports-layout .nav-item:hover,
.reports-layout .nav-item.active {
    color: white;
    background: #1e293b;
}

.reports-layout .nav-icon {
    width: 20px;
    font-size: 18px;
}

.reports-layout .alert-count {
    margin-left: auto;
    background: #e32227;
    color: white;
    border-radius: 50%;
    padding: 3px 7px;
    font-size: 11px;
}

.reports-layout .sidebar-footer {
    margin-top: 35px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    display: flex;
    gap: 12px;
    align-items: center;
}

.reports-layout .avatar {
    color: #3b82f6;
    font-size: 26px;
}

.reports-layout .sidebar-footer strong {
    display: block;
    font-size: 13px;
}

.reports-layout .sidebar-footer small {
    color: #94a3b8;
    font-size: 11px;
}

/* HEADER */

.reports-layout .main-area {
    flex: 1;
    min-width: 0;
}

.reports-layout .topbar {
    min-height: 105px;
    background: white;
    border-bottom: 1px solid #dce4ef;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    gap: 20px;
}

.reports-layout .topbar h1 {
    margin: 0 0 7px;
    font-size: 26px;
    font-weight: 750;
}

.reports-layout .topbar p {
    margin: 0;
    color: #64748b;
    font-size: 14px;
}

.reports-layout .header-right {
    display: flex;
    align-items: center;
    gap: 16px;
}

.reports-layout .status-pill {
    background: #ecfdf3;
    color: #16a34a;
    border: 1px solid #bbf7d0;
    border-radius: 25px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

.reports-layout .ext-pill {
    color: #dc2626;
    background: #fff5f5;
    border: 1px solid #fca5a5;
    border-radius: 8px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

/* CONTENT */

.reports-layout .reports-page {
    padding: 40px;
}

.reports-layout .reports-toolbar {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    margin-bottom: 28px;
}

.reports-layout .reports-search {
    width: 295px;
    max-width: 100%;
    display: flex;
    align-items: center;
    gap: 10px;
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 9px;
    padding: 0 12px;
    height: 43px;
}

.reports-layout .reports-search-icon {
    color: #64748b;
    font-size: 22px;
}

.reports-layout .reports-search input {
    width: 100%;
    border: none;
    outline: none;
    background: transparent;
    font-size: 13px;
    color: #111827;
}

.reports-layout .reports-filters {
    display: flex;
    align-items: center;
    gap: 10px;
}

.reports-layout .reports-filter {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 8px;
    padding: 12px 20px;
    font-size: 13px;
    font-weight: bold;
    color: #445570;
    cursor: pointer;
}

.reports-layout .reports-filter.active {
    background: #0f172a;
    color: white;
    border-color: #0f172a;
}

/* TABLE */

.reports-layout .reports-table-wrapper {
    width: 100%;
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    overflow-x: auto;
}

.reports-layout .reports-table {
    width: 100%;
    border-collapse: collapse;
    min-width: 730px;
    text-align: left;
}

.reports-layout .reports-table th {
    background: #f8fafc;
    padding: 18px 24px;
    color: #475569;
    font-size: 12px;
    font-weight: bold;
}

.reports-layout .reports-table td {
    padding: 22px 24px;
    border-top: 1px solid #e2e8f0;
    font-size: 14px;
    color: #475569;
}

.reports-layout .reports-table td:first-child,
.reports-layout .reports-table td:nth-child(2) {
    color: #111827;
    font-weight: bold;
}

.reports-layout .reports-table tr:hover td {
    background: #fafcff;
}

/* BADGES */

.reports-layout .report-badge {
    display: inline-block;
    border-radius: 6px;
    padding: 5px 10px;
    font-size: 12px;
    font-weight: bold;
    white-space: nowrap;
}

.reports-layout .severity-critical {
    color: #dc2626;
    background: #fff1f2;
    border: 1px solid #fca5a5;
}

.reports-layout .severity-medium {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.reports-layout .severity-minor {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.reports-layout .status-resolved {
    color: #16a34a;
    background: #ecfdf3;
    border: 1px solid #bbf7d0;
}

.reports-layout .status-active {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.reports-layout .status-submitted {
    color: #92400e;
    background: #fffbeb;
    border: 1px solid #fde68a;
}

/* EMPTY STATE */

.reports-layout .reports-empty {
    padding: 50px 20px;
    text-align: center;
}

.reports-layout .reports-empty[hidden] {
    display: none;
}

.reports-layout .reports-empty h3 {
    margin: 0 0 10px;
}

.reports-layout .reports-empty p {
    color: #64748b;
    font-size: 13px;
}

.reports-layout .reports-empty a {
    display: inline-block;
    margin-top: 10px;
    background: #0f172a;
    color: white;
    text-decoration: none;
    padding: 12px 18px;
    border-radius: 8px;
}

.reports-layout .reports-demo-note {
    color: #64748b;
    font-size: 12px;
    margin-top: 20px;
}

/* RESPONSIVE */

@media (max-width: 850px) {
    .reports-layout .dashboard-layout {
        flex-direction: column;
    }

    .reports-layout .sidebar {
        width: 100%;
        min-width: 0;
    }

    .reports-layout .topbar {
        padding: 20px;
        flex-wrap: wrap;
    }

    .reports-layout .header-right {
        flex-wrap: wrap;
    }

    .reports-layout .reports-page {
        padding: 20px;
    }

    .reports-layout .reports-toolbar {
        flex-wrap: wrap;
    }
}




/* ==========================================
   CAMPUSAID ALERTS PAGE
========================================== */

.alerts-layout {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f7f9fc;
    color: #111827;
}

.alerts-layout * {
    box-sizing: border-box;
}

/* MAIN LAYOUT */

.alerts-layout .dashboard-layout {
    display: flex;
    min-height: 100vh;
}

.alerts-layout .sidebar {
    width: 280px;
    min-width: 280px;
    background: #0f172a;
    color: white;
    padding: 30px 18px;
    display: flex;
    flex-direction: column;
}

.alerts-layout .brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 8px 30px;
    color: white;
    text-decoration: none;
}

.alerts-layout .brand-icon {
    background: #e32227;
    border-radius: 9px;
    padding: 10px;
    font-size: 22px;
}

.alerts-layout .brand strong {
    display: block;
    font-size: 19px;
}

.alerts-layout .brand small {
    color: #94a3b8;
    font-size: 10px;
}

.alerts-layout .sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 6px;
    margin-top: 5px;
}

.alerts-layout .nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #94a3b8;
    text-decoration: none;
    padding: 14px 16px;
    border-radius: 8px;
    font-size: 14px;
}

.alerts-layout .nav-item:hover,
.alerts-layout .nav-item.active {
    color: white;
    background: #1e293b;
}

.alerts-layout .nav-icon {
    width: 20px;
    font-size: 18px;
}

.alerts-layout .alert-count {
    margin-left: auto;
    background: #e32227;
    color: white;
    border-radius: 50%;
    padding: 3px 7px;
    font-size: 11px;
}

.alerts-layout .alert-count[hidden] {
    display: none;
}

.alerts-layout .sidebar-footer {
    margin-top: 35px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    display: flex;
    gap: 12px;
    align-items: center;
}

.alerts-layout .avatar {
    color: #3b82f6;
    font-size: 26px;
}

.alerts-layout .sidebar-footer strong {
    display: block;
    font-size: 13px;
}

.alerts-layout .sidebar-footer small {
    color: #94a3b8;
    font-size: 11px;
}

/* HEADER */

.alerts-layout .main-area {
    flex: 1;
    min-width: 0;
}

.alerts-layout .topbar {
    min-height: 105px;
    background: white;
    border-bottom: 1px solid #dce4ef;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    gap: 20px;
}

.alerts-layout .topbar h1 {
    margin: 0 0 7px;
    font-size: 26px;
    font-weight: 750;
}

.alerts-layout .topbar p {
    margin: 0;
    color: #64748b;
    font-size: 14px;
}

.alerts-layout .header-right {
    display: flex;
    align-items: center;
    gap: 16px;
}

.alerts-layout .status-pill {
    background: #ecfdf3;
    color: #16a34a;
    border: 1px solid #bbf7d0;
    border-radius: 25px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

.alerts-layout .ext-pill {
    color: #dc2626;
    background: #fff5f5;
    border: 1px solid #fca5a5;
    border-radius: 8px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

/* ALERTS CONTENT */

.alerts-layout .alerts-page {
    padding: 40px;
}

.alerts-layout .alerts-filters {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 12px;
    margin-bottom: 25px;
}

.alerts-layout .alerts-filter {
    padding: 12px 16px;
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 9px;
    font-size: 13px;
    font-weight: bold;
    color: #475569;
    cursor: pointer;
}

.alerts-layout .alerts-filter.active {
    background: #0f172a;
    border-color: #0f172a;
    color: white;
}

.alerts-layout .critical-filter:not(.active) {
    color: #dc2626;
}

.alerts-layout .warning-filter:not(.active) {
    color: #ea580c;
}

.alerts-layout .info-filter:not(.active) {
    color: #2563eb;
}

/* ALERT CARDS */

.alerts-layout .alerts-list {
    display: flex;
    flex-direction: column;
    gap: 16px;
}

.alerts-layout .alert-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    padding: 24px;
}

.alerts-layout .alert-card.is-read {
    background: #fbfcfe;
}

.alerts-layout .alert-card-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 15px;
}

.alerts-layout .alert-title-group {
    display: flex;
    align-items: center;
    flex-wrap: wrap;
    gap: 12px;
}

.alerts-layout .alert-card h3 {
    margin: 0;
    font-size: 18px;
    font-weight: 700;
    color: #0f172a;
}

.alerts-layout .alert-time {
    color: #64748b;
    font-size: 13px;
    white-space: nowrap;
}

.alerts-layout .alert-description {
    margin: 20px 0 24px;
    font-size: 14px;
    color: #475569;
    line-height: 1.6;
}

.alerts-layout .alert-card-footer {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 16px;
}

.alerts-layout .alert-source {
    font-size: 12px;
    color: #64748b;
    font-weight: bold;
}

.alerts-layout .acknowledge-btn {
    padding: 12px 18px;
    background: white;
    color: #475569;
    border: 1px solid #dce4ef;
    border-radius: 9px;
    font-weight: bold;
    cursor: pointer;
}

.alerts-layout .acknowledge-btn:hover {
    background: #f1f5f9;
}

.alerts-layout .acknowledge-btn:disabled {
    color: #16a34a;
    background: #f0fdf4;
    border-color: #bbf7d0;
    cursor: default;
}

/* BADGES */

.alerts-layout .alert-type {
    display: inline-block;
    padding: 5px 10px;
    border-radius: 6px;
    font-size: 12px;
    font-weight: bold;
    white-space: nowrap;
}

.alerts-layout .type-critical {
    color: #dc2626;
    background: #fff1f2;
    border: 1px solid #fca5a5;
}

.alerts-layout .type-warning {
    color: #ea580c;
    background: #fff7ed;
    border: 1px solid #fed7aa;
}

.alerts-layout .type-info {
    color: #2563eb;
    background: #eff6ff;
    border: 1px solid #bfdbfe;
}

.alerts-layout .alerts-empty {
    padding: 50px;
    text-align: center;
    color: #64748b;
}

.alerts-layout .alerts-empty[hidden] {
    display: none;
}

.alerts-layout .alerts-demo-note {
    margin-top: 22px;
    font-size: 12px;
    color: #64748b;
}

/* RESPONSIVE */

@media (max-width: 850px) {
    .alerts-layout .dashboard-layout {
        flex-direction: column;
    }

    .alerts-layout .sidebar {
        width: 100%;
        min-width: 0;
    }

    .alerts-layout .topbar {
        padding: 20px;
        flex-wrap: wrap;
    }

    .alerts-layout .header-right {
        flex-wrap: wrap;
    }

    .alerts-layout .alerts-page {
        padding: 20px;
    }

    .alerts-layout .alert-card-header,
    .alerts-layout .alert-card-footer {
        align-items: flex-start;
        flex-direction: column;
    }
}




/* ==========================================
   CAMPUSAID PROFILE PAGE
========================================== */

.profile-layout {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f7f9fc;
    color: #111827;
}

.profile-layout * {
    box-sizing: border-box;
}

/* SIDEBAR */

.profile-layout .dashboard-layout {
    display: flex;
    min-height: 100vh;
}

.profile-layout .sidebar {
    width: 280px;
    min-width: 280px;
    background: #0f172a;
    color: white;
    padding: 30px 18px;
    display: flex;
    flex-direction: column;
}

.profile-layout .brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 8px 30px;
    color: white;
    text-decoration: none;
}

.profile-layout .brand-icon {
    background: #e32227;
    border-radius: 9px;
    padding: 10px;
    font-size: 22px;
}

.profile-layout .brand strong {
    display: block;
    font-size: 19px;
}

.profile-layout .brand small {
    color: #94a3b8;
    font-size: 10px;
}

.profile-layout .sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 6px;
    margin-top: 5px;
}

.profile-layout .nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #94a3b8;
    text-decoration: none;
    padding: 14px 16px;
    border-radius: 8px;
    font-size: 14px;
}

.profile-layout .nav-item:hover,
.profile-layout .nav-item.active {
    color: white;
    background: #1e293b;
}

.profile-layout .nav-icon {
    width: 20px;
    font-size: 18px;
}

.profile-layout .alert-count {
    margin-left: auto;
    background: #e32227;
    color: white;
    border-radius: 50%;
    padding: 3px 7px;
    font-size: 11px;
}

.profile-layout .profile-logout {
    width: 100%;
    background: #1e293b;
    color: #ef2228;
    border: none;
    border-radius: 8px;
    padding: 14px 16px;
    text-align: left;
    font-weight: bold;
    cursor: pointer;
}

.profile-layout .profile-logout:hover {
    background: #334155;
}

.profile-layout .sidebar-footer {
    margin-top: 35px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    display: flex;
    gap: 12px;
    align-items: center;
}

.profile-layout .avatar {
    color: #3b82f6;
    font-size: 26px;
}

.profile-layout .sidebar-footer strong {
    display: block;
    font-size: 13px;
}

.profile-layout .sidebar-footer small {
    color: #94a3b8;
    font-size: 11px;
}

/* HEADER */

.profile-layout .main-area {
    flex: 1;
    min-width: 0;
}

.profile-layout .topbar {
    min-height: 105px;
    background: white;
    border-bottom: 1px solid #dce4ef;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    gap: 20px;
}

.profile-layout .topbar h1 {
    margin: 0 0 7px;
    font-size: 26px;
}

.profile-layout .topbar p {
    margin: 0;
    color: #64748b;
    font-size: 14px;
}

.profile-layout .header-right {
    display: flex;
    gap: 16px;
    align-items: center;
}

.profile-layout .status-pill {
    background: #ecfdf3;
    color: #16a34a;
    border: 1px solid #bbf7d0;
    border-radius: 25px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

.profile-layout .ext-pill {
    color: #dc2626;
    background: #fff5f5;
    border: 1px solid #fca5a5;
    border-radius: 8px;
    padding: 9px 14px;
    font-size: 12px;
    white-space: nowrap;
}

/* PROFILE CONTENT */

.profile-layout .profile-page {
    padding: 40px;
}

.profile-layout .profile-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 32px;
    align-items: start;
}

.profile-layout .profile-left {
    display: flex;
    flex-direction: column;
    gap: 24px;
}

.profile-layout .profile-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    padding: 24px;
}

/* STUDENT CARD */

.profile-layout .student-card {
    display: flex;
    align-items: center;
    gap: 24px;
    min-height: 150px;
}

.profile-layout .student-photo {
    width: 85px;
    height: 85px;
    flex-shrink: 0;
    border-radius: 50%;
    background: #eef2f7;
    overflow: hidden;
    display: flex;
    align-items: center;
    justify-content: center;
}

.profile-layout .student-photo img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

.profile-layout .student-photo img[hidden] {
    display: none;
}

.profile-layout #photoPlaceholder {
    font-size: 44px;
}

.profile-layout .student-information {
    flex: 1;
    min-width: 0;
}

.profile-layout .student-information h2 {
    font-size: 21px;
    margin: 0 0 10px;
}

.profile-layout .student-meta {
    font-size: 13px;
    color: #475569;
    margin: 0 0 10px;
}

.profile-layout .student-contact-info {
    font-size: 13px;
    color: #64748b;
    margin: 0;
    overflow-wrap: anywhere;
}

.profile-layout .profile-edit-btn {
    background: white;
    border: 1px solid #dce4ef;
    color: #475569;
    border-radius: 8px;
    padding: 12px 20px;
    cursor: pointer;
    font-weight: bold;
}

/* NOTIFICATION PREFERENCES */

.profile-layout .preferences-card h3,
.profile-layout .emergency-card h3 {
    margin: 0;
    font-size: 16px;
}

.profile-layout .preferences-card h3 {
    padding-bottom: 20px;
    border-bottom: 1px solid #e2e8f0;
    margin-bottom: 15px;
}

.profile-layout .preference-item {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 20px;
    margin-bottom: 20px;
}

.profile-layout .preference-item strong {
    font-size: 14px;
}

.profile-layout .preference-item p {
    font-size: 12px;
    color: #64748b;
    margin: 6px 0 0;
}

.profile-layout .profile-demo-note {
    font-size: 11px;
    color: #64748b;
    margin: 0;
}

/* TOGGLE SWITCHES */

.profile-layout .profile-switch {
    position: relative;
    display: inline-block;
    width: 42px;
    height: 24px;
    flex-shrink: 0;
}

.profile-layout .profile-switch input {
    opacity: 0;
    width: 0;
    height: 0;
}

.profile-layout .profile-slider {
    position: absolute;
    inset: 0;
    background: #cbd5e1;
    border-radius: 30px;
    cursor: pointer;
    transition: 0.2s;
}

.profile-layout .profile-slider::before {
    content: "";
    position: absolute;
    height: 18px;
    width: 18px;
    left: 3px;
    bottom: 3px;
    background: white;
    border-radius: 50%;
    transition: 0.2s;
}

.profile-layout .profile-switch input:checked + .profile-slider {
    background: #16a34a;
}

.profile-layout .profile-switch input:checked + .profile-slider::before {
    transform: translateX(18px);
}

/* EMERGENCY CONTACTS */

.profile-layout .emergency-heading {
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding-bottom: 18px;
    border-bottom: 1px solid #e2e8f0;
    margin-bottom: 16px;
}

.profile-layout .emergency-heading button {
    background: none;
    border: none;
    color: #2563eb;
    font-weight: bold;
    cursor: pointer;
    font-size: 12px;
}

.profile-layout .emergency-contact-item {
    background: #f1f5f9;
    border-radius: 12px;
    padding: 18px;
    margin-bottom: 16px;
}

.profile-layout .emergency-contact-item strong {
    font-size: 14px;
}

.profile-layout .emergency-contact-item p {
    font-size: 12px;
    color: #475569;
    margin: 10px 0 0;
}

.profile-layout .emergency-contact-item small {
    display: block;
    color: #64748b;
    margin-top: 8px;
}

.profile-layout .contact-actions {
    display: flex;
    gap: 14px;
    margin-top: 12px;
}

.profile-layout .contact-actions button {
    border: none;
    background: transparent;
    color: #2563eb;
    font-size: 12px;
    cursor: pointer;
}

.profile-layout .contact-actions .delete-contact {
    color: #dc2626;
}

/* MODALS */

.profile-modal {
    border: none;
    border-radius: 16px;
    padding: 28px;
    width: min(440px, 92vw);
    max-height: 85vh;
    overflow-y: auto;
    box-shadow: 0 20px 60px #0003;
}

.profile-modal::backdrop {
    background: #0008;
}

.profile-modal h2 {
    margin: 0 0 22px;
    font-size: 21px;
}

.profile-modal label {
    display: block;
    font-weight: bold;
    font-size: 13px;
    margin: 15px 0 7px;
}

.profile-modal input,
.profile-modal select {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 14px;
}

.profile-modal .modal-actions {
    display: flex;
    justify-content: flex-end;
    gap: 10px;
    margin-top: 24px;
}

.profile-modal .modal-actions button {
    border: none;
    border-radius: 8px;
    padding: 12px 16px;
    cursor: pointer;
    font-weight: bold;
}

.profile-modal .modal-cancel {
    background: #e2e8f0;
    color: #334155;
}

.profile-modal .modal-save {
    background: #0f172a;
    color: white;
}

/* RESPONSIVE */

@media (max-width: 1050px) {
    .profile-layout .profile-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 850px) {
    .profile-layout .dashboard-layout {
        flex-direction: column;
    }

    .profile-layout .sidebar {
        width: 100%;
        min-width: 0;
    }

    .profile-layout .topbar {
        padding: 20px;
        flex-wrap: wrap;
    }

    .profile-layout .header-right {
        flex-wrap: wrap;
    }

    .profile-layout .profile-page {
        padding: 20px;
    }

    .profile-layout .student-card {
        flex-wrap: wrap;
    }
}







/* ==========================================
   CAMPUSAID STUDENT DASHBOARD FIXES
   Match the original dashboard design
========================================== */

/* SIDEBAR LOGO */

.sidebar .brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 0 8px;
    margin-bottom: 35px;
    text-decoration: none;
}

.sidebar .brand-icon {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 37px;
    height: 37px;
    min-width: 37px;
    padding: 0;
    border-radius: 8px;
    background: #e32125;
    color: #ffffff;
}

.sidebar .brand-icon svg {
    width: 22px;
    height: 22px;
    display: block;
}

.sidebar .brand-text {
    display: flex;
    flex-direction: column;
    justify-content: center;
    min-width: 0;
}

.sidebar .brand h2 {
    margin: 0;
    font-size: 19px;
    font-weight: 700;
    line-height: 1.2;
    color: #ffffff;
}

.sidebar .brand span {
    display: block;
    margin-top: 4px;
    font-size: 10px;
    color: #a1aec3;
    letter-spacing: 0.2px;
}

/* SIDEBAR NAVIGATION */

.sidebar .sidebar-nav {
    display: flex;
    flex-direction: column;
    gap: 5px;
}

.sidebar .nav-item {
    display: flex;
    align-items: center;
    gap: 14px;
    min-height: 44px;
    padding: 11px 15px;
    border-radius: 8px;
    text-decoration: none;
    color: #a0aec3;
    font-size: 14px;
}

.sidebar .nav-item:hover,
.sidebar .nav-item.active {
    background: #202c42;
    color: #ffffff;
}

.sidebar .nav-item.active {
    font-weight: 700;
}

.sidebar .nav-icon {
    width: 19px;
    flex-shrink: 0;
    text-align: center;
    font-size: 21px;
}

.sidebar .notification-count {
    margin-left: auto;
    background: #e32125;
    color: #ffffff;
    padding: 3px 7px;
    border-radius: 20px;
    font-size: 11px;
}

/* MAIN DASHBOARD LAYOUT */

.dashboard-layout {
    display: flex;
    min-height: 100vh;
}

.sidebar {
    width: 280px;
    flex-shrink: 0;
    min-height: 100vh;
    background: #10182b;
    color: #ffffff;
    padding: 32px 16px;
    display: flex;
    flex-direction: column;
}

.main-area {
    flex: 1;
    min-width: 0;
    background: #f7f9fc;
}

/* DASHBOARD CONTENT */

.dashboard-content {
    padding: 40px;
}

.content-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(300px, 1fr);
    gap: 24px;
    align-items: start;
}

.left-column {
    min-width: 0;
}

/* EMERGENCY SOS CARD */

.sos-card {
    display: flex;
    align-items: center;
    gap: 24px;
    min-height: 150px;
    padding: 28px 30px;
    border: 1px solid #ff9898;
    border-radius: 15px;
    background: #fff3f3;
}

.sos-icon {
    width: 64px;
    height: 64px;
    min-width: 64px;
    display: grid;
    place-items: center;
    border-radius: 50%;
    background: #e32125;
    color: #ffffff;
    font-size: 34px;
}

.sos-details {
    flex: 1;
    min-width: 0;
}

.sos-details h2 {
    margin: 0 0 9px;
    color: #e32125;
    font-size: 20px;
    font-weight: 700;
}

.sos-details p {
    margin: 0;
    color: #445570;
    font-size: 14px;
    line-height: 1.4;
}

/* RED SOS BUTTON */

.sos-button {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
    min-height: 44px;
    padding: 12px 20px;
    background: #e32125;
    color: #ffffff;
    border: none;
    border-radius: 8px;
    font-size: 13px;
    font-weight: 700;
    cursor: pointer;
    white-space: nowrap;
    transition: background 0.2s ease;
}

.sos-button:hover {
    background: #bd171b;
}

.sos-button:focus-visible {
    outline: 3px solid #111827;
    outline-offset: 3px;
}

/* QUICK ACTION CARDS */

.quick-actions {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 16px;
    margin-top: 20px;
}

.action-card {
    min-height: 200px;
    padding: 24px;
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 13px;
}

.action-icon {
    font-size: 26px;
    margin-bottom: 16px;
    color: #111a2e;
}

.action-card h3 {
    margin: 0 0 6px;
    font-size: 16px;
    font-weight: 700;
    color: #111a2e;
}

.action-card p {
    min-height: 38px;
    margin: 0 0 16px;
    font-size: 13px;
    line-height: 1.5;
    color: #657793;
}

/* OUTLINE BUTTONS */

.outline-button {
    display: inline-block;
    padding: 12px 18px;
    background: #ffffff;
    color: #445570;
    border: 1px solid #dce4ef;
    border-radius: 7px;
    font-size: 14px;
    font-weight: 700;
    text-decoration: none;
    cursor: pointer;
}

.outline-button:hover {
    background: #f1f5fa;
}

/* RECENT ALERTS PANEL */

.alerts-card {
    min-width: 0;
    padding: 24px;
    background: #ffffff;
    border: 1px solid #dce4ef;
    border-radius: 15px;
}

.alerts-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding-bottom: 16px;
    margin-bottom: 16px;
    border-bottom: 1px solid #dce4ef;
}

.alerts-header h3 {
    margin: 0;
    font-size: 16px;
    color: #111a2e;
}

.alerts-header span {
    color: #e32125;
    font-size: 12px;
    font-weight: 700;
}

.alert-item {
    padding: 14px;
    margin-bottom: 12px;
    border-radius: 9px;
}

.alert-item:last-child {
    margin-bottom: 0;
}

.alert-item.critical {
    background: #fff2f2;
}

.alert-item.warning {
    background: #fff8ef;
}

.alert-meta {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 9px;
}

.alert-meta small {
    color: #657793;
}

.alert-badge {
    display: inline-block;
    padding: 5px 9px;
    border: 1px solid currentColor;
    border-radius: 5px;
    font-size: 11px;
    font-weight: 700;
}

.critical-badge {
    color: #e32125;
}

.warning-badge {
    color: #e86b00;
}

.alert-item h4 {
    margin: 8px 0;
    font-size: 13px;
}

.alert-item p {
    margin: 0;
    font-size: 12px;
    line-height: 1.5;
    color: #445570;
}

/* RESPONSIVE DASHBOARD */

@media (max-width: 1200px) {
    .content-grid {
        grid-template-columns: 1fr;
    }
}

@media (max-width: 850px) {
    .dashboard-layout > .sidebar {
        position: fixed;
        top: 0;
        left: -280px;
        z-index: 900;
        width: 280px;
        height: 100vh;
        overflow-y: auto;
        transition: left 0.3s ease;
    }

    .dashboard-layout > .sidebar.open {
        left: 0;
    }

    .dashboard-content {
        padding: 20px;
    }
}

@media (max-width: 600px) {
    .dashboard-content {
        padding: 15px;
    }

    .sos-card {
        flex-direction: column;
        text-align: center;
        padding: 24px 18px;
    }

    .quick-actions {
        grid-template-columns: 1fr;
    }

    .alerts-card {
        padding: 18px;
    }
}

@media (max-width: 850px) {
    .header-left h1,
    .resources-layout .topbar h1,
    .incident-layout .topbar h1,
    .reports-layout .topbar h1,
    .alerts-layout .topbar h1,
    .profile-layout .topbar h1 {
        font-size: 22px;
    }
}

</style>
<style>
/* SOS page self-contained layout */
body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f7f9fc;
}
.dashboard-layout {
    display: flex;
    min-height: 100vh;
}
.sidebar {
    width: 280px;
    min-width: 280px;
    background: #0f172a;
    color: white;
    padding: 30px 16px;
    box-sizing: border-box;
}
.brand {
    display: flex;
    align-items: center;
    gap: 12px;
    padding: 5px 8px 30px;
    color: white;
    text-decoration: none;
}
.brand-icon {
    background: #e32227;
    border-radius: 9px;
    padding: 10px;
    font-size: 22px;
}
.brand strong {
    display: block;
    font-size: 19px;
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
.nav-item {
    display: flex;
    align-items: center;
    gap: 15px;
    color: #94a3b8;
    text-decoration: none;
    padding: 14px 16px;
    border-radius: 8px;
    font-size: 14px;
}
.nav-item:hover, .nav-item.active {
    color: white;
    background: #1e293b;
}
.nav-icon {
    width: 20px;
    font-size: 18px;
}
.alert-count {
    margin-left: auto;
    background: #e32227;
    color: white;
    border-radius: 50%;
    padding: 3px 7px;
    font-size: 11px;
}
.sidebar-footer {
    margin-top: 35px;
    border-top: 1px solid #263247;
    padding: 20px 8px;
    display: flex;
    gap: 12px;
    align-items: center;
}
.avatar {
    color: #3b82f6;
    font-size: 26px;
}
.sidebar-footer strong {
    display: block;
    font-size: 13px;
}
.sidebar-footer small {
    color: #94a3b8;
    font-size: 11px;
}
.main-area {
    flex: 1;
    min-width: 0;
}
.topbar {
    background: white;
    min-height: 100px;
    border-bottom: 1px solid #dce4ef;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 20px 40px;
    gap: 20px;
    box-sizing: border-box;
}
.topbar h1 {
    margin: 0 0 6px;
    color: #111827;
    font-size: 25px;
}
.topbar p {
    margin: 0;
    color: #64748b;
    font-size: 14px;
}
.header-right {
    display: flex;
    gap: 15px;
    align-items: center;
}
.status-pill {
    background: #ecfdf3;
    color: #16a34a;
    border: 1px solid #bbf7d0;
    padding: 9px 14px;
    border-radius: 25px;
    font-size: 12px;
    white-space: nowrap;
}
.ext-pill {
    border: 1px solid #fca5a5;
    color: #dc2626;
    background: #fff5f5;
    padding: 9px 14px;
    border-radius: 8px;
    font-size: 12px;
    white-space: nowrap;
}
.sos-page {
    padding: 40px;
}
.sos-page-grid {
    display: grid;
    grid-template-columns: minmax(0, 1.8fr) minmax(290px, 1fr);
    gap: 32px;
    align-items: start;
}
.sos-main-panel {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 16px;
    min-height: 378px;
    box-sizing: border-box;
    padding: 46px 25px 30px;
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
}
.sos-circle {
    width: 182px;
    height: 182px;
    border: none;
    border-radius: 50%;
    background: #e32125;
    color: white;
    box-shadow: 0 9px 18px #e3212540;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    touch-action: none;
}
.sos-circle strong {
    font-size: 43px;
}
.sos-circle span {
    font-size: 12px;
    font-weight: bold;
}
.sos-circle.holding {
    background: #ba171b;
    transform: scale(.96);
}
.sos-main-panel h2 {
    margin: 32px 0 12px;
    font-size: 19px;
    color: #111827;
}
.gps-location {
    background: #f0f3f7;
    border-radius: 8px;
    padding: 10px 15px;
    color: #445570;
    font-size: 14px;
}
.demo-note {
    color: #64748b;
    font-size: 12px;
    margin-top: 20px;
}
.quick-dial h2 {
    margin: 2px 0 17px;
    font-size: 17px;
}
.dial-card {
    background: white;
    border: 1px solid #dce4ef;
    border-radius: 13px;
    padding: 17px 16px;
    margin-bottom: 16px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
}
.dial-card h3 {
    font-size: 14px;
    margin: 0 0 7px;
}
.dial-card p {
    font-size: 12px;
    color: #64748b;
    margin: 0 0 7px;
}
.dial-number {
    color: #e32125;
    font-size: 13px;
    font-weight: bold;
}
.dial-button {
    background: white;
    border: 1px solid #dce4ef;
    padding: 12px 17px;
    border-radius: 8px;
    color: #445570;
    cursor: pointer;
    font-weight: bold;
}
@media(max-width:1100px) {
    .sos-page-grid {grid-template-columns:1fr;}
    .topbar {flex-wrap:wrap;}
}
@media(max-width:750px) {
    .dashboard-layout {flex-direction:column;}
    .sidebar {width:100%;min-width:0;}
    .sos-page {padding:20px;}
    .topbar {padding:20px;}
    .header-right {flex-wrap:wrap;}
}
</style>
</head>

<body data-page="sos">
<form id="studentServerForm" runat="server" enctype="multipart/form-data">

<div class="dashboard-layout">

    <!-- LEFT SIDEBAR -->
    <aside class="sidebar">

        <a href="dashboard.aspx" class="brand">
            <span class="brand-icon">♜</span>
            <span>
                <strong>CampusAid</strong>
                <small>CAMPUS SAFETY</small>
            </span>
        </a>

        <nav class="sidebar-nav">
            <a href="dashboard.aspx" class="nav-item">
                <span class="nav-icon">⌂</span> Home
            </a>
            <a href="sos.aspx" class="nav-item active" aria-current="page">
                <span class="nav-icon">☎</span> SOS
            </a>
            <a href="resources.aspx" class="nav-item">
                <span class="nav-icon">▣</span> Resources
            </a>
            <a href="report-incident.aspx" class="nav-item">
                <span class="nav-icon">⚠</span> Report Incident
            </a>
            <a href="my-reports.aspx" class="nav-item">
                <span class="nav-icon">▱</span> My Reports
            </a>
            <a href="alerts.aspx" class="nav-item">
                <span class="nav-icon">♧</span> Alerts
                <span class="alert-count">3</span>
            </a>
            <a href="profile.aspx" class="nav-item">
                <span class="nav-icon">♙</span> Profile
            </a>
        </nav>

        <div class="sidebar-footer">
            <span class="avatar">◎</span>
            <span>
                <strong id="sidebarUserName">CampusAid User</strong>
                <small id="sidebarUserId">ID: Demo Student</small>
            </span>
        </div>

    </aside>

    <!-- MAIN AREA -->
    <div class="main-area">

        <!-- HEADER -->
        <header class="topbar">
            <div>
                <h1>SOS Emergency Assistance</h1>
                <p>
                    Hold the button below for 3 seconds to
                    test the emergency SOS interface.
                </p>
            </div>

            <div class="header-right">
                <span class="status-pill">
                    ● DEMO STATUS: NORMAL
                </span>
                <span class="ext-pill">
                    ☎ EXT. 9111 (DEMO)
                </span>
            </div>
        </header>

        <!-- SOS CONTENT -->
        <main class="sos-page">

            <div class="sos-page-grid">

                <section class="sos-main-panel">

                    <button id="holdSOS"
                            type="button"
                            class="sos-circle">
                        <strong>SOS</strong>
                        <span>PRESS 3 SEC</span>
                    </button>

                    <h2>
                        Current GPS Coordinates Broadcasting
                    </h2>

                    <div class="gps-location">
                        📍 Location not shared — demo mode
                    </div>

                    <p class="demo-note">
                        Frontend demonstration only.
                        No emergency dispatch or GPS
                        broadcasting is active.
                    </p>

                </section>

                <section class="quick-dial">

                    <h2>Emergency Quick Dial</h2>

                    <article class="dial-card">
                        <div>
                            <h3>Campus Police</h3>
                            <p>For security, threat, safety breach</p>
                            <span class="dial-number">
                                Number not configured
                            </span>
                        </div>
                        <button class="dial-button"
                                data-service="Campus Police">
                            ☎ Call
                        </button>
                    </article>

                    <article class="dial-card">
                        <div>
                            <h3>Campus Health Center</h3>
                            <p>Paramedics and on-duty doctors</p>
                            <span class="dial-number">
                                Number not configured
                            </span>
                        </div>
                        <button class="dial-button"
                                data-service="Campus Health Center">
                            ☎ Call
                        </button>
                    </article>

                    <article class="dial-card">
                        <div>
                            <h3>Fire &amp; Hazmat Dispatch</h3>
                            <p>Chemical spills, fire hazards</p>
                            <span class="dial-number">
                                Number not configured
                            </span>
                        </div>
                        <button class="dial-button"
                                data-service="Fire & Hazmat Dispatch">
                            ☎ Call
                        </button>
                    </article>

                </section>

            </div>

        </main>
    </div>
</div>

</form>
</body>
</html>
