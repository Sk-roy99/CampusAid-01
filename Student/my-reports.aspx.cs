using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    public partial class Page_Student_my_reports : Page
    {
        public sealed class ReportRow
        {
            public string Id { get; set; }
            public string Type { get; set; }
            public string Date { get; set; }
            public string Severity { get; set; }
            public string SeverityClass { get; set; }
            public string Status { get; set; }
            public string StatusClass { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack) UpdateProfile();
                BindReports();
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "reportsMessage",
                    "Reports could not be loaded. Please try again later.", false);
            }
        }

        protected void SearchReports_Click(object sender, EventArgs e) { BindReports(); }

        protected void ReportFilter_Command(object sender, CommandEventArgs e)
        {
            ViewState["ReportFilter"] = Convert.ToString(e.CommandArgument) == "active" ? "active" : "all";
            BindReports();
        }

        private void BindReports()
        {
            TextBox search = StudentDataStore.Find(this, "reportsSearch") as TextBox;
            string query = (search == null ? String.Empty : search.Text).Trim();
            bool activeOnly = Convert.ToString(ViewState["ReportFilter"]) == "active";
            List<ReportRow> rows = new List<ReportRow>();

            foreach (XElement saved in StudentDataStore.Reports())
            {
                ReportRow row = FromXml(saved);
                if (Matches(row, query, activeOnly)) rows.Add(row);
            }

            rows.AddRange(new[] {
                new ReportRow { Id = "CASE-9841", Type = "Medical Assistance", Date = "Jan 12, 2026", Severity = "CRITICAL", Status = "Resolved" },
                new ReportRow { Id = "CASE-9824", Type = "Suspicious Activity", Date = "Jan 09, 2026", Severity = "MEDIUM", Status = "In Progress" },
                new ReportRow { Id = "CASE-9799", Type = "Facility Hazard (Outage)", Date = "Jan 04, 2026", Severity = "MINOR", Status = "Resolved" },
                new ReportRow { Id = "CASE-9755", Type = "Harassment Claim", Date = "Dec 18, 2025", Severity = "CRITICAL", Status = "Resolved" }
            }.Where(row => Matches(row, query, activeOnly)));

            Repeater repeater = StudentDataStore.Find(this, "reportsRepeater") as Repeater;
            if (repeater != null) { repeater.DataSource = rows; repeater.DataBind(); }
            Panel empty = StudentDataStore.Find(this, "reportsEmpty") as Panel;
            if (empty != null) empty.Visible = rows.Count == 0;
        }

        private static ReportRow FromXml(XElement element)
        {
            string severity = Convert.ToString(element.Attribute("severity"));
            string status = Convert.ToString(element.Attribute("status"));
            DateTime date;
            string rawDate = Convert.ToString(element.Attribute("date"));
            string formatted = DateTime.TryParse(rawDate, CultureInfo.InvariantCulture,
                DateTimeStyles.RoundtripKind, out date) ? date.ToString("MMM dd, yyyy", CultureInfo.GetCultureInfo("en-US")) : "Unknown";
            return new ReportRow {
                Id = Convert.ToString(element.Attribute("id")),
                Type = Convert.ToString(element.Attribute("type")),
                Date = formatted,
                Severity = severity,
                SeverityClass = severity == "CRITICAL" ? "severity-critical" : severity == "MEDIUM" ? "severity-medium" : "severity-minor",
                Status = status,
                StatusClass = status == "Resolved" ? "status-resolved" : status == "In Progress" ? "status-active" : "status-submitted"
            };
        }

        private static bool Matches(ReportRow row, string query, bool activeOnly)
        {
            if (activeOnly && String.Equals(row.Status, "Resolved", StringComparison.OrdinalIgnoreCase)) return false;
            if (String.IsNullOrEmpty(query)) return true;
            return new[] { row.Id, row.Type, row.Status, row.Severity }
                .Any(value => (value ?? String.Empty).IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0);
        }

        private void UpdateProfile()
        {
            XElement profile = StudentDataStore.Profile();
            Literal name = StudentDataStore.Find(this, "sidebarUserName") as Literal;
            Literal id = StudentDataStore.Find(this, "sidebarUserId") as Literal;
            if (name != null) name.Text = StudentDataStore.Encode((string)profile.Attribute("name"));
            if (id != null) id.Text = "ID: " + StudentDataStore.Encode((string)profile.Attribute("studentId"));
        }
    }
}
