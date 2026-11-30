using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    public partial class Page_Student_alerts : Page
    {
        private static readonly string[,] AlertData = {
            { "critical", "Severe Thunderstorm & Flash Flood Watch", "Flood watches are active for subterranean campus zones including Basement levels. Class delays could occur.", "Demo alert", "Campus Emergency Operations Center" },
            { "warning", "Armed Intruder Drill Notification", "A mock defense protocol drill is scheduled for Section C Science Block. Do not be alarmed by mock sirens.", "Demo alert", "Campus Police Command Division" },
            { "info", "Scheduled Maintenance: Library Power", "Backup power supply generators will kick in during a quick 10-minute panel transition. Expect light flickering.", "Jan 12, 2026, 09:00 AM", "Campus Services Wing Office" },
            { "warning", "Campus Road Maintenance", "Maintenance work is scheduled near the main entrance. Please use alternate pathways.", "Demo alert", "Campus Maintenance Department" },
            { "warning", "Safety Equipment Inspection", "Routine safety equipment inspections will be conducted in academic buildings.", "Demo alert", "Campus Safety Department" },
            { "info", "Library Hours Update", "The library will follow revised operating hours during the examination period.", "Demo alert", "University Library" },
            { "info", "Student Health Awareness Program", "A student health awareness session is planned at the campus health center.", "Demo alert", "Student Health Center" },
            { "info", "Emergency Contact Information", "Students are encouraged to review their emergency contact information.", "Demo alert", "Student Affairs Office" },
            { "info", "Campus Security Awareness", "Please keep your identification card with you while accessing campus facilities.", "Demo alert", "Campus Security Office" },
            { "info", "Fire Safety Awareness Session", "A fire safety awareness session will demonstrate basic evacuation procedures.", "Demo alert", "Fire Safety Division" },
            { "info", "Student Support Services", "Students may contact the student support office for general assistance.", "Demo alert", "Student Affairs Office" },
            { "info", "Campus Safety Guidelines", "Review campus safety guidelines and familiarize yourself with emergency exits.", "Demo alert", "Campus Administration" }
        };

        public sealed class AlertRow
        {
            public int Id { get; set; }
            public string Type { get; set; }
            public string TypeLabel { get; set; }
            public string Title { get; set; }
            public string Description { get; set; }
            public string Time { get; set; }
            public string Source { get; set; }
            public bool IsRead { get; set; }
            public string ReadClass { get; set; }
            public string ButtonText { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack) UpdateProfile();
                BindAlerts();
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "alertsMessage",
                    "Alerts could not be loaded or saved. Please try again later.", false);
            }
        }

        protected void AlertFilter_Command(object sender, CommandEventArgs e)
        {
            string filter = Convert.ToString(e.CommandArgument);
            if (new[] { "all", "critical", "warning", "info" }.Contains(filter))
                ViewState["AlertFilter"] = filter;
            BindAlerts();
        }

        protected void AlertsRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "acknowledge") return;
            int id;
            if (!Int32.TryParse(Convert.ToString(e.CommandArgument), out id) || id < 1 || id > AlertData.GetLength(0))
                return;
            try
            {
                HashSet<int> read = StudentDataStore.ReadAlerts();
                read.Add(id);
                StudentDataStore.SaveAlerts(read);
                BindAlerts();
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "alertsMessage",
                    "Your acknowledgement could not be saved. Please try again.", false);
            }
        }

        private void BindAlerts()
        {
            string filter = Convert.ToString(ViewState["AlertFilter"] ?? "all");
            HashSet<int> read = StudentDataStore.ReadAlerts();
            List<AlertRow> alerts = new List<AlertRow>();
            for (int i = 0; i < AlertData.GetLength(0); i++)
            {
                string type = AlertData[i, 0];
                if (filter != "all" && filter != type) continue;
                bool isRead = read.Contains(i + 1);
                alerts.Add(new AlertRow {
                    Id = i + 1, Type = type, TypeLabel = type == "info" ? "INFO" : type.ToUpperInvariant(),
                    Title = AlertData[i, 1], Description = AlertData[i, 2], Time = AlertData[i, 3],
                    Source = AlertData[i, 4], IsRead = isRead, ReadClass = isRead ? " is-read" : String.Empty,
                    ButtonText = isRead ? "✓ Acknowledged" : "Acknowledge Read"
                });
            }
            Repeater repeater = StudentDataStore.Find(this, "alertsRepeater") as Repeater;
            if (repeater != null) { repeater.DataSource = alerts; repeater.DataBind(); }

            Label all = StudentDataStore.Find(this, "allCount") as Label;
            Label critical = StudentDataStore.Find(this, "criticalCount") as Label;
            Label warning = StudentDataStore.Find(this, "warningCount") as Label;
            Label info = StudentDataStore.Find(this, "infoCount") as Label;
            if (all != null) all.Text = AlertData.GetLength(0).ToString();
            if (critical != null) critical.Text = "1";
            if (warning != null) warning.Text = "3";
            if (info != null) info.Text = "8";
            Label unread = StudentDataStore.Find(this, "sidebarAlertCount") as Label;
            if (unread != null) { unread.Text = (AlertData.GetLength(0) - read.Count).ToString(); unread.Visible = read.Count < AlertData.GetLength(0); }
            Panel empty = StudentDataStore.Find(this, "alertsEmpty") as Panel;
            if (empty != null) empty.Visible = alerts.Count == 0;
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
