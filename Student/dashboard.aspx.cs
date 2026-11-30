using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    internal static class StudentDataStore
    {
        private static string FilePath(string name)
        {
            return HttpContext.Current.Server.MapPath("~/App_Data/" + name);
        }

        private static XDocument Load(string name, string root)
        {
            string path = FilePath(name);
            return File.Exists(path) ? XDocument.Load(path) : new XDocument(new XElement(root));
        }

        private static void Save(string name, XDocument document)
        {
            document.Save(FilePath(name));
        }

        internal static string Clean(string value, int maximum)
        {
            value = (value ?? String.Empty).Trim();
            return value.Length > maximum ? value.Substring(0, maximum) : value;
        }

        internal static string Encode(string value)
        {
            return HttpUtility.HtmlEncode(value ?? String.Empty);
        }

        internal static List<XElement> Reports()
        {
            return Load("StudentReports.xml", "Reports").Root.Elements("Report")
                .OrderByDescending(x => (string)x.Attribute("date")).ToList();
        }

        internal static void AddReport(XElement report)
        {
            XDocument document = Load("StudentReports.xml", "Reports");
            document.Root.Add(report);
            Save("StudentReports.xml", document);
        }

        internal static XElement Profile()
        {
            XElement profile = Load("StudentProfile.xml", "Profile").Root;
            if (String.IsNullOrWhiteSpace((string)profile.Attribute("name")))
            {
                profile.SetAttributeValue("name", "Bokul Bormon");
                profile.SetAttributeValue("studentId", "2024-8941");
                profile.SetAttributeValue("department", "Computer Science");
                profile.SetAttributeValue("email", "student@university.edu");
                profile.SetAttributeValue("phone", String.Empty);
            }
            return profile;
        }

        internal static void SaveProfile(XElement profile)
        {
            Save("StudentProfile.xml", new XDocument(new XElement("Profile", profile.Attributes())));
        }

        internal static List<XElement> Contacts()
        {
            string path = FilePath("StudentContacts.xml");
            XElement root = File.Exists(path) ? XDocument.Load(path).Root : new XElement("Contacts");
            if (!File.Exists(path))
            {
                root.Add(
                    new XElement("Contact", new XAttribute("id", "demo-contact-1"),
                        new XAttribute("name", "Jiten Bormon"), new XAttribute("phone", "+8801788280137"),
                        new XAttribute("priority", "Primary Contact")),
                    new XElement("Contact", new XAttribute("id", "demo-contact-2"),
                        new XAttribute("name", "Minu Rani"), new XAttribute("phone", "+8801788280137"),
                        new XAttribute("priority", "Secondary Contact")));
            }
            return root.Elements("Contact").ToList();
        }

        internal static void SaveContacts(IEnumerable<XElement> contacts)
        {
            Save("StudentContacts.xml", new XDocument(new XElement("Contacts", contacts)));
        }

        internal static XElement Preferences()
        {
            XElement preferences = Load("StudentPreferences.xml", "Preferences").Root;
            foreach (string key in new[] { "sms", "push", "voice" })
                if (preferences.Attribute(key) == null) preferences.SetAttributeValue(key, "true");
            return preferences;
        }

        internal static void SavePreferences(XElement preferences)
        {
            Save("StudentPreferences.xml", new XDocument(new XElement("Preferences", preferences.Attributes())));
        }

        internal static HashSet<int> ReadAlerts()
        {
            return new HashSet<int>(Load("StudentReadAlerts.xml", "ReadAlerts").Root
                .Elements("Alert").Select(x => (int?)x.Attribute("id") ?? 0).Where(x => x > 0));
        }

        internal static void SaveAlerts(IEnumerable<int> ids)
        {
            Save("StudentReadAlerts.xml", new XDocument(new XElement("ReadAlerts",
                ids.Distinct().Select(id => new XElement("Alert", new XAttribute("id", id))))));
        }

        internal static Control Find(Control root, string id)
        {
            if (root == null) return null;
            if (String.Equals(root.ID, id, StringComparison.Ordinal)) return root;
            foreach (Control child in root.Controls)
            {
                Control match = Find(child, id);
                if (match != null) return match;
            }
            return null;
        }

        internal static void SetMessage(Page page, string id, string text, bool success)
        {
            Label message = Find(page, id) as Label;
            if (message == null) return;
            message.Text = Encode(text);
            message.CssClass = success ? "server-message success" : "server-message error";
            message.Visible = true;
        }
    }

    public partial class Page_Student_dashboard : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) SetProfile();
        }

        protected void TriggerSOS_Click(object sender, EventArgs e)
        {
            Panel modal = StudentDataStore.Find(this, "sosModal") as Panel;
            if (modal != null) modal.Visible = true;
        }

        protected void CancelSOS_Click(object sender, EventArgs e)
        {
            Panel modal = StudentDataStore.Find(this, "sosModal") as Panel;
            if (modal != null) modal.Visible = false;
        }

        protected void ConfirmSOS_Click(object sender, EventArgs e)
        {
            Panel modal = StudentDataStore.Find(this, "sosModal") as Panel;
            if (modal != null) modal.Visible = false;
            StudentDataStore.SetMessage(this, "toast", "SOS demo activated. No emergency alert was sent.", true);
        }

        protected void Logout_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void SetProfile()
        {
            XElement profile = StudentDataStore.Profile();
            Literal name = StudentDataStore.Find(this, "sidebarUserName") as Literal;
            Literal id = StudentDataStore.Find(this, "sidebarUserId") as Literal;
            if (name != null) name.Text = StudentDataStore.Encode((string)profile.Attribute("name"));
            if (id != null) id.Text = "ID: " + StudentDataStore.Encode((string)profile.Attribute("studentId"));
        }
    }
}
