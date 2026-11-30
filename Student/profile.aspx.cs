using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    public partial class Page_Student_profile : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack)
                {
                    BindProfile();
                    BindContacts();
                    BindPreferences();
                }
                SetEditorVisibility();
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "profileMessage",
                    "Profile information could not be loaded.", false);
            }
        }

        protected void EditProfile_Click(object sender, EventArgs e)
        {
            XElement profile = StudentDataStore.Profile();
            SetText("editName", (string)profile.Attribute("name"));
            SetText("editStudentId", (string)profile.Attribute("studentId"));
            SetText("editDepartment", (string)profile.Attribute("department"));
            SetText("editEmail", (string)profile.Attribute("email"));
            SetText("editPhone", (string)profile.Attribute("phone"));
            ViewState["EditOpen"] = true;
            SetEditorVisibility();
        }

        protected void CancelEdit_Click(object sender, EventArgs e)
        {
            ViewState["EditOpen"] = false;
            SetEditorVisibility();
        }

        protected void SaveProfile_Click(object sender, EventArgs e)
        {
            string name = ReadText("editName", 100);
            string studentId = ReadText("editStudentId", 40);
            string department = ReadText("editDepartment", 100);
            string email = ReadText("editEmail", 254);
            string phone = ReadText("editPhone", 30);
            if (String.IsNullOrWhiteSpace(name) || String.IsNullOrWhiteSpace(studentId) ||
                String.IsNullOrWhiteSpace(department) || !ValidEmail(email) ||
                !Regex.IsMatch(phone, @"^[0-9+() .-]{5,30}$"))
            {
                StudentDataStore.SetMessage(this, "profileMessage",
                    "Enter a name, student ID, department, valid email address, and valid phone number.", false);
                ViewState["EditOpen"] = true;
                SetEditorVisibility();
                return;
            }

            try
            {
                XElement updated = new XElement("Profile",
                    new XAttribute("name", name), new XAttribute("studentId", studentId),
                    new XAttribute("department", department), new XAttribute("email", email),
                    new XAttribute("phone", phone));
                XElement previous = StudentDataStore.Profile();
                string photo = (string)previous.Attribute("photo");
                FileUpload upload = StudentDataStore.Find(this, "editPhoto") as FileUpload;
                if (upload != null && upload.HasFile)
                {
                    string extension = Path.GetExtension(upload.FileName).ToLowerInvariant();
                    string mime = (upload.PostedFile.ContentType ?? String.Empty).ToLowerInvariant();
                    bool allowed = (extension == ".jpg" || extension == ".jpeg") && mime == "image/jpeg" ||
                        extension == ".png" && mime == "image/png" ||
                        extension == ".webp" && mime == "image/webp";
                    if (!allowed || upload.PostedFile.ContentLength > 1024 * 1024)
                    {
                        StudentDataStore.SetMessage(this, "profileMessage",
                            "Choose a JPEG, PNG, or WebP image no larger than 1MB.", false);
                        ViewState["EditOpen"] = true;
                        SetEditorVisibility();
                        return;
                    }
                    using (MemoryStream stream = new MemoryStream())
                    {
                        upload.PostedFile.InputStream.CopyTo(stream);
                        photo = mime + ":" + Convert.ToBase64String(stream.ToArray());
                    }
                }
                if (!String.IsNullOrEmpty(photo)) updated.SetAttributeValue("photo", photo);
                StudentDataStore.SaveProfile(updated);
                ViewState["EditOpen"] = false;
                BindProfile();
                SetEditorVisibility();
                StudentDataStore.SetMessage(this, "profileMessage", "Profile saved successfully.", true);
            }
            catch (Exception)
            {
                ViewState["EditOpen"] = true;
                SetEditorVisibility();
                StudentDataStore.SetMessage(this, "profileMessage",
                    "The profile could not be saved. Please try again.", false);
            }
        }

        protected void AddContact_Click(object sender, EventArgs e)
        {
            SetText("contactEditId", String.Empty);
            SetText("contactName", String.Empty);
            SetText("contactPhone", String.Empty);
            ViewState["ContactOpen"] = true;
            SetEditorVisibility();
        }

        protected void CancelContact_Click(object sender, EventArgs e)
        {
            ViewState["ContactOpen"] = false;
            SetEditorVisibility();
        }

        protected void ContactsRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string id = Convert.ToString(e.CommandArgument);
            try
            {
                List<XElement> contacts = StudentDataStore.Contacts();
                XElement selected = contacts.FirstOrDefault(x => (string)x.Attribute("id") == id);
                if (selected == null) return;
                if (e.CommandName == "edit")
                {
                    SetText("contactEditId", id);
                    SetText("contactName", (string)selected.Attribute("name"));
                    SetText("contactPhone", (string)selected.Attribute("phone"));
                    DropDownList priority = StudentDataStore.Find(this, "contactPriority") as DropDownList;
                    if (priority != null) priority.SelectedValue = (string)selected.Attribute("priority");
                    ViewState["ContactOpen"] = true;
                }
                else if (e.CommandName == "delete")
                {
                    StudentDataStore.SaveContacts(contacts.Where(x => (string)x.Attribute("id") != id));
                    StudentDataStore.SetMessage(this, "profileMessage", "Emergency contact deleted.", true);
                }
                BindContacts();
                SetEditorVisibility();
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "profileMessage",
                    "The emergency contact change could not be saved.", false);
            }
        }

        protected void SaveContact_Click(object sender, EventArgs e)
        {
            string name = ReadText("contactName", 100);
            string phone = ReadText("contactPhone", 30);
            DropDownList priorityControl = StudentDataStore.Find(this, "contactPriority") as DropDownList;
            string priority = priorityControl == null ? String.Empty : priorityControl.SelectedValue;
            if (String.IsNullOrWhiteSpace(name) || !Regex.IsMatch(phone, @"^[0-9+() .-]{5,30}$") ||
                !new[] { "Primary Contact", "Secondary Contact", "Other Contact" }.Contains(priority))
            {
                StudentDataStore.SetMessage(this, "profileMessage",
                    "Enter a contact name, a valid phone number, and a contact priority.", false);
                ViewState["ContactOpen"] = true;
                SetEditorVisibility();
                return;
            }
            try
            {
                string id = ReadText("contactEditId", 80);
                List<XElement> contacts = StudentDataStore.Contacts();
                XElement contact = new XElement("Contact",
                    new XAttribute("id", String.IsNullOrEmpty(id) ? Guid.NewGuid().ToString("N") : id),
                    new XAttribute("name", name), new XAttribute("phone", phone),
                    new XAttribute("priority", priority));
                if (String.IsNullOrEmpty(id)) contacts.Add(contact);
                else
                {
                    int index = contacts.FindIndex(x => (string)x.Attribute("id") == id);
                    if (index < 0) throw new InvalidOperationException("The selected contact no longer exists.");
                    contacts[index] = contact;
                }
                StudentDataStore.SaveContacts(contacts);
                BindContacts();
                ViewState["ContactOpen"] = false;
                SetEditorVisibility();
                StudentDataStore.SetMessage(this, "profileMessage", "Emergency contact saved.", true);
            }
            catch (Exception)
            {
                ViewState["ContactOpen"] = true;
                SetEditorVisibility();
                StudentDataStore.SetMessage(this, "profileMessage",
                    "The emergency contact could not be saved. Please try again.", false);
            }
        }

        protected void SavePreferences_Click(object sender, EventArgs e)
        {
            try
            {
                XElement preferences = new XElement("Preferences",
                    new XAttribute("sms", IsChecked("smsToggle")),
                    new XAttribute("push", IsChecked("pushToggle")),
                    new XAttribute("voice", IsChecked("voiceToggle")));
                StudentDataStore.SavePreferences(preferences);
                StudentDataStore.SetMessage(this, "profileMessage", "Notification preferences saved.", true);
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "profileMessage",
                    "Notification preferences could not be saved.", false);
            }
        }

        protected void Logout_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void BindProfile()
        {
            XElement profile = StudentDataStore.Profile();
            SetLiteral("profileName", (string)profile.Attribute("name"));
            SetLiteral("profileId", (string)profile.Attribute("studentId"));
            SetLiteral("profileDepartment", (string)profile.Attribute("department"));
            SetLiteral("profileEmail", String.IsNullOrEmpty((string)profile.Attribute("email")) ? "Not provided" : (string)profile.Attribute("email"));
            SetLiteral("profilePhone", String.IsNullOrEmpty((string)profile.Attribute("phone")) ? "Not provided" : (string)profile.Attribute("phone"));
            SetLiteral("sidebarUserName", (string)profile.Attribute("name"));
            SetLiteral("sidebarUserId", "ID: " + (string)profile.Attribute("studentId"));
            HtmlImage image = StudentDataStore.Find(this, "profilePhoto") as HtmlImage;
            HtmlGenericControl placeholder = StudentDataStore.Find(this, "photoPlaceholder") as HtmlGenericControl;
            string photo = (string)profile.Attribute("photo") ?? String.Empty;
            if (image != null && photo.Contains(":"))
            {
                string mime = photo.Substring(0, photo.IndexOf(':'));
                if (new[] { "image/jpeg", "image/png", "image/webp" }.Contains(mime))
                {
                    image.Src = "data:" + mime + ";base64," + photo.Substring(photo.IndexOf(':') + 1);
                    image.Visible = true;
                    if (placeholder != null) placeholder.Visible = false;
                    return;
                }
            }
            if (image != null) image.Visible = false;
            if (placeholder != null) placeholder.Visible = true;
        }

        private void BindContacts()
        {
            Repeater repeater = StudentDataStore.Find(this, "contactsRepeater") as Repeater;
            if (repeater != null) { repeater.DataSource = StudentDataStore.Contacts(); repeater.DataBind(); }
        }

        private void BindPreferences()
        {
            XElement preferences = StudentDataStore.Preferences();
            foreach (string key in new[] { "sms", "push", "voice" })
            {
                CheckBox control = StudentDataStore.Find(this, key + "Toggle") as CheckBox;
                if (control != null) control.Checked = String.Equals((string)preferences.Attribute(key), "true", StringComparison.OrdinalIgnoreCase);
            }
        }

        private void SetEditorVisibility()
        {
            Panel edit = StudentDataStore.Find(this, "editProfilePanel") as Panel;
            Panel contact = StudentDataStore.Find(this, "contactPanel") as Panel;
            if (edit != null) edit.Visible = ViewState["EditOpen"] != null && (bool)ViewState["EditOpen"];
            if (contact != null) contact.Visible = ViewState["ContactOpen"] != null && (bool)ViewState["ContactOpen"];
        }

        private string ReadText(string id, int max)
        {
            TextBox control = StudentDataStore.Find(this, id) as TextBox;
            return StudentDataStore.Clean(control == null ? null : control.Text, max);
        }

        private void SetText(string id, string value)
        {
            Control control = StudentDataStore.Find(this, id);
            TextBox text = control as TextBox;
            if (text != null) text.Text = value ?? String.Empty;
            HiddenField hidden = control as HiddenField;
            if (hidden != null) hidden.Value = value ?? String.Empty;
        }

        private void SetLiteral(string id, string value)
        {
            Literal output = StudentDataStore.Find(this, id) as Literal;
            if (output != null) output.Text = StudentDataStore.Encode(value);
        }

        private bool IsChecked(string id)
        {
            CheckBox checkbox = StudentDataStore.Find(this, id) as CheckBox;
            return checkbox != null && checkbox.Checked;
        }

        private static bool ValidEmail(string value)
        {
            try { return new MailAddress(value).Address == value; }
            catch (FormatException) { return false; }
        }
    }
}
