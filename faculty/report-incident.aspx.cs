using System;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Xml;

namespace CampusAid.Web
{
    public partial class Page_faculty_report_incident : Page
    {
        protected HtmlInputText incidentBuilding;
        protected HtmlInputText affectedCount;
        protected HtmlTextArea incidentDescription;
        protected HtmlInputCheckBox emergencyOverride;
        protected HtmlInputCheckBox notifyAdministration;
        protected HtmlGenericControl facultyReportMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                RestoreDraft();
                return;
            }

            string action = Request.Form["incidentAction"];
            if (action == "discard")
            {
                RemoveDraft();
                ClearFields();
                ShowMessage("Draft discarded successfully.", true);
            }
            else if (action == "saveDraft")
            {
                SaveDraft();
            }
            else if (action == "submit")
            {
                SubmitReport();
            }
        }

        private void RestoreDraft()
        {
            try
            {
                XmlElement draft = PortalData.Load(this, "faculty-data.xml", "facultyData")
                    .DocumentElement["draft"];
                if (draft == null) return;

                incidentBuilding.Value = draft.GetAttribute("building");
                affectedCount.Value = draft.GetAttribute("affectedCount");
                incidentDescription.Value = draft.InnerText;
                emergencyOverride.Checked = draft.GetAttribute("priority") != "false";
                notifyAdministration.Checked = draft.GetAttribute("notify") != "false";
            }
            catch (Exception)
            {
                ShowMessage("Saved draft could not be loaded. You can still submit a new report.", false);
            }
        }

        private void SaveDraft()
        {
            string building;
            string description;
            int affected;
            string type;
            if (!ReadAndValidate(out type, out building, out affected, out description))
                return;

            try
            {
                XmlDocument data = PortalData.Load(this, "faculty-data.xml", "facultyData");
                XmlElement draft = data.DocumentElement["draft"];
                if (draft == null)
                {
                    draft = data.CreateElement("draft");
                    data.DocumentElement.AppendChild(draft);
                }
                draft.SetAttribute("type", type);
                draft.SetAttribute("building", building);
                draft.SetAttribute("affectedCount", affected.ToString(CultureInfo.InvariantCulture));
                draft.SetAttribute("priority", emergencyOverride.Checked.ToString().ToLowerInvariant());
                draft.SetAttribute("notify", notifyAdministration.Checked.ToString().ToLowerInvariant());
                draft.InnerText = description;
                PortalData.Save(this, "faculty-data.xml", data);
                ShowMessage("Draft saved on this server.", true);
            }
            catch (Exception)
            {
                ShowMessage("Could not save the draft. Please try again.", false);
            }
        }

        private void SubmitReport()
        {
            string building;
            string description;
            int affected;
            string type;
            if (!ReadAndValidate(out type, out building, out affected, out description))
                return;

            try
            {
                XmlDocument data = PortalData.Load(this, "faculty-data.xml", "facultyData");
                XmlElement reports = data.DocumentElement["reports"];
                if (reports == null)
                {
                    reports = data.CreateElement("reports");
                    data.DocumentElement.AppendChild(reports);
                }
                XmlElement report = data.CreateElement("incident");
                string id = "FAC-" + Guid.NewGuid().ToString("N").Substring(0, 12).ToUpperInvariant();
                report.SetAttribute("id", id);
                report.SetAttribute("reporter", Convert.ToString(Session["CampusAidUser"]) ?? "Manab Roy");
                report.SetAttribute("type", type);
                report.SetAttribute("building", building);
                report.SetAttribute("affectedCount", affected.ToString(CultureInfo.InvariantCulture));
                report.SetAttribute("status", "Submitted (Demo)");
                report.SetAttribute("severity", emergencyOverride.Checked ? "High" : "Medium");
                report.SetAttribute("assignedTo", "Not assigned");
                report.SetAttribute("dateFiled", DateTime.UtcNow.ToString("o", CultureInfo.InvariantCulture));
                report.SetAttribute("notifyAdministration", notifyAdministration.Checked.ToString().ToLowerInvariant());
                report.InnerText = description;
                reports.AppendChild(report);

                XmlElement draft = data.DocumentElement["draft"];
                if (draft != null) data.DocumentElement.RemoveChild(draft);
                PortalData.Save(this, "faculty-data.xml", data);
                ClearFields();
                ShowMessage("Report " + id + " saved. No emergency teams or administrators were contacted.", true);
            }
            catch (Exception)
            {
                ShowMessage("Could not save the incident report. Please try again.", false);
            }
        }

        private bool ReadAndValidate(out string type, out string building, out int affected, out string description)
        {
            type = (Request.Form["incidentType"] ?? String.Empty).Trim();
            building = PortalData.SafeText(incidentBuilding.Value, 200);
            description = PortalData.SafeText(incidentDescription.Value, 5000);
            affected = -1;

            if (type != "Medical Emergency" && type != "Fire/Hazard" &&
                type != "Security Threat" && type != "Natural Disaster")
            {
                ShowMessage("Select a valid incident type.", false);
                return false;
            }
            if (String.IsNullOrWhiteSpace(building))
            {
                ShowMessage("Enter the building and room.", false);
                return false;
            }
            if (!Int32.TryParse(affectedCount.Value, NumberStyles.None,
                CultureInfo.InvariantCulture, out affected) || affected < 0 || affected > 100000)
            {
                ShowMessage("Affected count must be a whole number from 0 to 100000.", false);
                return false;
            }
            if (description.Length < 15 || description.Length > 5000)
            {
                ShowMessage("Description must contain between 15 and 5000 characters.", false);
                return false;
            }
            return true;
        }

        private void RemoveDraft()
        {
            try
            {
                XmlDocument data = PortalData.Load(this, "faculty-data.xml", "facultyData");
                XmlElement draft = data.DocumentElement["draft"];
                if (draft != null)
                {
                    data.DocumentElement.RemoveChild(draft);
                    PortalData.Save(this, "faculty-data.xml", data);
                }
            }
            catch (Exception)
            {
                ShowMessage("Could not discard the saved draft.", false);
            }
        }

        private void ClearFields()
        {
            incidentBuilding.Value = String.Empty;
            affectedCount.Value = String.Empty;
            incidentDescription.Value = String.Empty;
            emergencyOverride.Checked = true;
            notifyAdministration.Checked = true;
        }

        private void ShowMessage(string message, bool success)
        {
            facultyReportMessage.InnerText = message;
            facultyReportMessage.Attributes["class"] = "faculty-report-message " +
                (success ? "success" : "error");
        }
    }
}
