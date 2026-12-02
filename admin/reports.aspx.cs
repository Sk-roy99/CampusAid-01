using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Serialization;

namespace CampusAid.Admin
{
    [Serializable]
    public class AdminIncident
    {
        public string Id { get; set; }
        public string Reporter { get; set; }
        public string Role { get; set; }
        public string Type { get; set; }
        public string Location { get; set; }
        public DateTime Date { get; set; }
        public string Status { get; set; }
        public string Severity { get; set; }
        public string Assigned { get; set; }
    }

    [Serializable]
    public class AdminUser
    {
        public string Id { get; set; }
        public string Name { get; set; }
        public string Email { get; set; }
        public string Role { get; set; }
        public string Department { get; set; }
        public string Status { get; set; }
        public string LastLogin { get; set; }
    }

    [Serializable]
    public class AdminAlert
    {
        public string Id { get; set; }
        public string Title { get; set; }
        public string Severity { get; set; }
        public string Audience { get; set; }
        public string CreatedBy { get; set; }
        public string Date { get; set; }
        public string Message { get; set; }
        public string Status { get; set; }
    }

    [Serializable]
    public class AdminAnnouncement
    {
        public string Id { get; set; }
        public string Title { get; set; }
        public string Category { get; set; }
        public string Audience { get; set; }
        public string Date { get; set; }
        public string Status { get; set; }
        public string Content { get; set; }
        public string AttachmentName { get; set; }
    }

    [Serializable]
    public class AdminConfiguration
    {
        public string AppName { get; set; }
        public string University { get; set; }
        public string Contact { get; set; }
        public bool Sms { get; set; }
        public bool Push { get; set; }
        public bool Siren { get; set; }
    }

    [Serializable]
    public class AdminAuditEntry
    {
        public string Title { get; set; }
        public string Description { get; set; }
        public string Time { get; set; }
    }

    public static class AdminDataStore
    {
        private static readonly object SyncRoot = new object();

        public static List<T> Load<T>(string fileName, Func<List<T>> createDefaults)
        {
            lock (SyncRoot)
            {
                string path = GetPath(fileName);
                if (!File.Exists(path))
                {
                    List<T> defaults = createDefaults();
                    Save(path, defaults);
                    return defaults;
                }

                using (var stream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read))
                {
                    return (List<T>)new XmlSerializer(typeof(List<T>)).Deserialize(stream);
                }
            }
        }

        public static void Save<T>(string fileName, List<T> values)
        {
            if (values == null) throw new ArgumentNullException("values");
            lock (SyncRoot)
            {
                Save(GetPath(fileName), values);
            }
        }

        private static string GetPath(string fileName)
        {
            return Path.Combine(HttpRuntime.AppDomainAppPath, "App_Data", fileName);
        }

        private static void Save<T>(string path, T value)
        {
            Directory.CreateDirectory(Path.GetDirectoryName(path));
            string temporaryPath = path + "." + Guid.NewGuid().ToString("N") + ".tmp";
            try
            {
                using (var stream = new FileStream(temporaryPath, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                {
                    new XmlSerializer(typeof(T)).Serialize(stream, value);
                }
                if (File.Exists(path))
                    File.Replace(temporaryPath, path, null);
                else
                    File.Move(temporaryPath, path);
            }
            finally
            {
                if (File.Exists(temporaryPath)) File.Delete(temporaryPath);
            }
        }

        public static Control FindControlDeep(Control root, string id)
        {
            if (root == null) return null;
            if (String.Equals(root.ID, id, StringComparison.Ordinal)) return root;
            foreach (Control child in root.Controls)
            {
                Control found = FindControlDeep(child, id);
                if (found != null) return found;
            }
            return null;
        }

        public static string Encode(object value)
        {
            return HttpUtility.HtmlEncode(Convert.ToString(value, CultureInfo.InvariantCulture) ?? String.Empty);
        }
    }
}

namespace CampusAid.Web
{
    public partial class Page_admin_reports : Page
    {
        private const int PageSize = 5;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindReports();
            }
        }

        private List<CampusAid.Admin.AdminIncident> GetReports()
        {
            return CampusAid.Admin.AdminDataStore.Load("admin-reports.xml", delegate
            {
                return new List<CampusAid.Admin.AdminIncident>
                {
                    new CampusAid.Admin.AdminIncident { Id="#1024", Reporter="Bokul Bormon", Role="Student", Type="Medical", Location="Science Lab B, Rm 302", Date=DateTime.Parse("2026-10-24T09:40:00", CultureInfo.InvariantCulture), Status="Dispatched", Severity="Critical", Assigned="Sgt. Miller (EMT-2)" },
                    new CampusAid.Admin.AdminIncident { Id="#1023", Reporter="Manab Roy", Role="Faculty", Type="Facility", Location="Library Basement", Date=DateTime.Parse("2026-10-24T08:15:00", CultureInfo.InvariantCulture), Status="Investigating", Severity="Warning", Assigned="Officer Davis" },
                    new CampusAid.Admin.AdminIncident { Id="#1022", Reporter="Nandan Kumar", Role="Student", Type="Security", Location="West Parking Lot", Date=DateTime.Parse("2026-10-23T23:10:00", CultureInfo.InvariantCulture), Status="Resolved", Severity="Routine", Assigned="Officer Martinez" }
                };
            });
        }

        private void BindReports()
        {
            var reports = GetReports();
            int pageIndex = Math.Max(0, Int32.TryParse(Request.Form["reportPage"], out int parsedPage) ? parsedPage : 0);
            string type = Request.Form["adminReportTypeFilter"];
            string status = Request.Form["adminReportStatusFilter"];
            string severity = Request.Form["adminReportSeverityFilter"];
            string role = Request.Form["adminReportRoleFilter"];
            int days;
            bool hasDays = Int32.TryParse(Request.Form["adminReportDateFilter"], out days);
            DateTime cutoff = DateTime.Today.AddDays(-Math.Max(0, days));
            var filtered = reports.Where(item =>
                (String.IsNullOrEmpty(type) || type == "all" || item.Type == type) &&
                (String.IsNullOrEmpty(status) || status == "all" || item.Status == status) &&
                (String.IsNullOrEmpty(severity) || severity == "all" || item.Severity == severity) &&
                (String.IsNullOrEmpty(role) || role == "all" || item.Role == role) &&
                (!hasDays || item.Date >= cutoff)).ToList();
            int pageCount = Math.Max(1, (int)Math.Ceiling(filtered.Count / (double)PageSize));
            pageIndex = Math.Min(pageIndex, pageCount - 1);
            var repeater = (Repeater)CampusAid.Admin.AdminDataStore.FindControlDeep(this, "AdminReportsRepeater");
            if (repeater != null)
            {
                repeater.DataSource = filtered.Skip(pageIndex * PageSize).Take(PageSize).ToList();
                repeater.DataBind();
            }
            SetLabel("AdminReportsShowing", filtered.Count == 0 ? "Showing 0 Reports" :
                "Showing " + (pageIndex * PageSize + 1) + "-" + Math.Min((pageIndex + 1) * PageSize, filtered.Count) + " of " + filtered.Count + " Reports");
            SetLabel("AdminReportsSelected", "Selected: " + Request.Form.GetValues("reportSelect").Length + " of " + filtered.Count + " Reports");
            SetValue("reportPage", pageIndex.ToString(CultureInfo.InvariantCulture));
        }

        private void SetLabel(string id, string text)
        {
            var label = CampusAid.Admin.AdminDataStore.FindControlDeep(this, id) as Literal;
            if (label != null) label.Text = CampusAid.Admin.AdminDataStore.Encode(text);
        }

        private void SetValue(string id, string value)
        {
            var field = CampusAid.Admin.AdminDataStore.FindControlDeep(this, id) as HiddenField;
            if (field != null) field.Value = value;
        }

        protected void ReportAction_Click(object sender, EventArgs e)
        {
            var reports = GetReports();
            string action = Request.Form["reportAction"];
            string[] selected = Request.Form.GetValues("reportSelect") ?? new string[0];
            var chosen = reports.Where(item => selected.Contains(item.Id)).ToList();

            if (action == "assign" || action == "status")
            {
                if (chosen.Count == 0)
                {
                    SetLabel("AdminReportsMessage", "Select at least one report first.");
                }
                else if (action == "assign")
                {
                    string officer = (Request.Form["reportOfficer"] ?? String.Empty).Trim();
                    if (officer.Length == 0 || officer.Length > 100)
                        SetLabel("AdminReportsMessage", "Enter an officer name (up to 100 characters).");
                    else
                    {
                        foreach (var item in chosen) item.Assigned = officer;
                        CampusAid.Admin.AdminDataStore.Save("admin-reports.xml", reports);
                        SetLabel("AdminReportsMessage", "Assignment saved.");
                    }
                }
                else
                {
                    string nextStatus = Request.Form["reportNewStatus"];
                    if (!new[] { "Pending", "Investigating", "Dispatched", "Resolved" }.Contains(nextStatus))
                        SetLabel("AdminReportsMessage", "Choose a valid report status.");
                    else
                    {
                        foreach (var item in chosen) item.Status = nextStatus;
                        CampusAid.Admin.AdminDataStore.Save("admin-reports.xml", reports);
                        SetLabel("AdminReportsMessage", "Status updated.");
                    }
                }
            }
            else if (action == "export")
            {
                var data = chosen.Count == 0 ? reports : chosen;
                Response.Clear();
                Response.ContentType = "text/csv";
                Response.AddHeader("Content-Disposition", "attachment; filename=campusaid_reports.csv");
                Response.Write("id,reporter,role,type,location,date,status,severity,assigned\r\n");
                foreach (var item in data)
                {
                    var values = new[] { item.Id, item.Reporter, item.Role, item.Type, item.Location,
                        item.Date.ToString("s", CultureInfo.InvariantCulture), item.Status, item.Severity, item.Assigned };
                    Response.Write(String.Join(",", values.Select(CsvValue)) + "\r\n");
                }
                Response.End();
            }
            BindReports();
        }

        protected void ReportPage_Click(object sender, EventArgs e)
        {
            int page;
            Int32.TryParse(Request.Form["reportPage"], out page);
            string direction = Request.Form["pageDirection"];
            SetValue("reportPage", Math.Max(0, page + (direction == "next" ? 1 : -1)).ToString(CultureInfo.InvariantCulture));
            BindReports();
        }

        private static string CsvValue(string value)
        {
            string safe = value ?? String.Empty;
            if (safe.Length > 0 && "=+-@\t\r".IndexOf(safe[0]) >= 0) safe = "'" + safe;
            return "\"" + safe.Replace("\"", "\"\"") + "\"";
        }
    }
}
