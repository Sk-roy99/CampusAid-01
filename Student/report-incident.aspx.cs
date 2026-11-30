using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    public partial class Page_Student_report_incident : Page
    {
        private static readonly HashSet<string> IncidentTypes = new HashSet<string>(StringComparer.Ordinal) {
            "Medical Assistance", "Security Threat", "Suspicious Activity", "Fire Emergency",
            "Facility Hazard", "Harassment", "Other"
        };
        private static readonly HashSet<string> Severities = new HashSet<string>(StringComparer.Ordinal) {
            "CRITICAL", "MEDIUM", "MINOR"
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) UpdateProfile();
        }

        protected void SubmitIncident_Click(object sender, EventArgs e)
        {
            try
            {
                DropDownList type = StudentDataStore.Find(this, "incidentType") as DropDownList;
                RadioButton critical = StudentDataStore.Find(this, "severityCritical") as RadioButton;
                RadioButton medium = StudentDataStore.Find(this, "severityMedium") as RadioButton;
                RadioButton minor = StudentDataStore.Find(this, "severityMinor") as RadioButton;
                TextBox location = StudentDataStore.Find(this, "incidentLocation") as TextBox;
                TextBox description = StudentDataStore.Find(this, "incidentDescription") as TextBox;
                CheckBox anonymous = StudentDataStore.Find(this, "anonymousToggle") as CheckBox;
                FileUpload evidence = StudentDataStore.Find(this, "incidentEvidence") as FileUpload;

                string incidentType = type == null ? String.Empty : type.SelectedValue;
                string severity = critical != null && critical.Checked ? "CRITICAL" :
                    medium != null && medium.Checked ? "MEDIUM" : minor != null && minor.Checked ? "MINOR" : String.Empty;
                string reportLocation = StudentDataStore.Clean(location == null ? null : location.Text, 250);
                string reportDescription = StudentDataStore.Clean(description == null ? null : description.Text, 5000);
                if (!IncidentTypes.Contains(incidentType) || !Severities.Contains(severity) ||
                    String.IsNullOrWhiteSpace(reportLocation) || reportDescription.Length < 10)
                {
                    StudentDataStore.SetMessage(this, "incidentMessage",
                        "Enter a valid incident type, severity, location, and description of at least 10 characters.", false);
                    return;
                }

                string savedFileName = String.Empty;
                if (evidence != null && evidence.HasFile)
                {
                    string extension = Path.GetExtension(evidence.FileName).ToLowerInvariant();
                    string mime = (evidence.PostedFile.ContentType ?? String.Empty).ToLowerInvariant();
                    Dictionary<string, string> allowed = new Dictionary<string, string> {
                        { ".jpg", "image/jpeg" }, { ".jpeg", "image/jpeg" },
                        { ".png", "image/png" }, { ".mp4", "video/mp4" }
                    };
                    if (evidence.PostedFile.ContentLength > 25 * 1024 * 1024 ||
                        !allowed.ContainsKey(extension) || allowed[extension] != mime)
                    {
                        StudentDataStore.SetMessage(this, "incidentMessage",
                            "Evidence must be a JPEG, PNG, or MP4 file no larger than 25MB.", false);
                        return;
                    }
                    string directory = Server.MapPath("~/App_Data/StudentEvidence");
                    Directory.CreateDirectory(directory);
                    savedFileName = Guid.NewGuid().ToString("N") + extension;
                    evidence.SaveAs(Path.Combine(directory, savedFileName));
                }

                string caseId = "CASE-" + Guid.NewGuid().ToString("N").Substring(0, 8).ToUpperInvariant();
                StudentDataStore.AddReport(new XElement("Report",
                    new XAttribute("id", caseId),
                    new XAttribute("type", incidentType),
                    new XAttribute("severity", severity),
                    new XAttribute("location", reportLocation),
                    new XAttribute("description", reportDescription),
                    new XAttribute("anonymous", anonymous != null && anonymous.Checked),
                    new XAttribute("evidence", savedFileName),
                    new XAttribute("date", DateTime.UtcNow.ToString("o")),
                    new XAttribute("status", "Submitted")));
                StudentDataStore.SetMessage(this, "incidentMessage",
                    "Report saved successfully. Case ID: " + caseId + ". View it in My Reports.", true);
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "incidentMessage",
                    "The report could not be saved. Please try again. Any uploaded evidence may need to be selected again.", false);
            }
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
