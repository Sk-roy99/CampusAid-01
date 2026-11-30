using System;
using System.IO;
using System.Security.Cryptography;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Xml;

namespace CampusAid.Web
{
    public static class PortalData
    {
        private static readonly object SyncRoot = new object();

        public static XmlDocument Load(Page page, string fileName, string rootName)
        {
            string path = Path.Combine(page.Server.MapPath("~/App_Data"), fileName);
            XmlDocument document = new XmlDocument();
            document.XmlResolver = null;

            lock (SyncRoot)
            {
                if (File.Exists(path))
                {
                    document.Load(path);
                    if (document.DocumentElement == null ||
                        document.DocumentElement.Name != rootName)
                    {
                        throw new InvalidDataException("Stored application data is invalid.");
                    }
                }
                else
                {
                    document.LoadXml("<" + rootName + " />");
                }
            }

            return document;
        }

        public static void Save(Page page, string fileName, XmlDocument document)
        {
            string directory = page.Server.MapPath("~/App_Data");
            string path = Path.Combine(directory, fileName);
            Directory.CreateDirectory(directory);

            lock (SyncRoot)
            {
                XmlWriterSettings settings = new XmlWriterSettings
                {
                    Encoding = new System.Text.UTF8Encoding(false),
                    Indent = true
                };
                using (XmlWriter writer = XmlWriter.Create(path, settings))
                {
                    document.Save(writer);
                }
            }
        }

        public static string NormalizeEmail(string value)
        {
            return (value ?? String.Empty).Trim().ToLowerInvariant();
        }

        public static bool IsValidEmail(string value)
        {
            if (String.IsNullOrWhiteSpace(value) || value.Length > 254 ||
                value.IndexOfAny(new[] { '\r', '\n', '\0' }) >= 0)
            {
                return false;
            }

            try
            {
                System.Net.Mail.MailAddress parsed = new System.Net.Mail.MailAddress(value);
                return String.Equals(parsed.Address, value, StringComparison.OrdinalIgnoreCase);
            }
            catch (FormatException)
            {
                return false;
            }
        }

        public static string HashPassword(string password, out string salt)
        {
            byte[] saltBytes = new byte[16];
            using (RandomNumberGenerator generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(saltBytes);
            }

            salt = Convert.ToBase64String(saltBytes);
            using (Rfc2898DeriveBytes derive = new Rfc2898DeriveBytes(password, saltBytes, 100000))
            {
                return Convert.ToBase64String(derive.GetBytes(32));
            }
        }

        public static bool VerifyPassword(string password, string salt, string expectedHash)
        {
            try
            {
                byte[] saltBytes = Convert.FromBase64String(salt);
                byte[] expected = Convert.FromBase64String(expectedHash);
                byte[] actual;
                using (Rfc2898DeriveBytes derive = new Rfc2898DeriveBytes(password, saltBytes, 100000))
                {
                    actual = derive.GetBytes(expected.Length);
                }

                int difference = actual.Length ^ expected.Length;
                for (int i = 0; i < Math.Min(actual.Length, expected.Length); i++)
                {
                    difference |= actual[i] ^ expected[i];
                }
                return difference == 0;
            }
            catch (FormatException)
            {
                return false;
            }
        }

        public static XmlElement FindUser(XmlDocument document, string email)
        {
            foreach (XmlNode node in document.DocumentElement.SelectNodes("user"))
            {
                XmlElement user = node as XmlElement;
                if (user != null &&
                    String.Equals(user.GetAttribute("email"), NormalizeEmail(email),
                        StringComparison.OrdinalIgnoreCase))
                {
                    return user;
                }
            }
            return null;
        }

        public static string SafeText(string value, int maxLength)
        {
            string text = (value ?? String.Empty).Trim();
            if (text.Length > maxLength) text = text.Substring(0, maxLength);
            System.Text.StringBuilder safe = new System.Text.StringBuilder(text.Length);
            foreach (char character in text)
            {
                if (!Char.IsControl(character) || character == '\r' ||
                    character == '\n' || character == '\t')
                {
                    safe.Append(character);
                }
            }
            return safe.ToString();
        }
    }

    public partial class Page_CampusAid_login : Page
    {
        protected TextBox loginEmail;
        protected TextBox loginPassword;
        protected Button roleStudent;
        protected Button roleFaculty;
        protected Button roleAdmin;
        protected HtmlGenericControl loginMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            SetSelectedRole(Convert.ToString(Session["CampusAidSelectedRole"]) ?? "Student");
            if (IsPostBack && Request.Form["passwordToggle"] == "login")
            {
                loginPassword.Text = Request.Form[loginPassword.UniqueID] ?? String.Empty;
                loginPassword.TextMode = TextBoxMode.SingleLine;
            }
            if (Session["CampusAidRecoveryVerified"] != null)
            {
                ShowMessage("Email verification completed. Password reset is not configured for this demonstration.", true);
                Session.Remove("CampusAidRecoveryVerified");
            }

            if (IsPostBack && Request.Form["loginSubmit"] != null)
            {
                ProcessLogin();
            }
        }

        protected void RoleChoice_Click(object sender, EventArgs e)
        {
            Button button = sender as Button;
            if (button == null) return;
            Session["CampusAidSelectedRole"] = button.CommandArgument;
            SetSelectedRole(button.CommandArgument);
        }

        protected void TogglePassword_Click(object sender, EventArgs e)
        {
            loginPassword.TextMode = loginPassword.TextMode == TextBoxMode.Password
                ? TextBoxMode.SingleLine
                : TextBoxMode.Password;
        }

        private void ProcessLogin()
        {
            string email = PortalData.NormalizeEmail(loginEmail.Text);
            string password = Request.Form[loginPassword.UniqueID] ?? String.Empty;
            string role = Convert.ToString(Session["CampusAidSelectedRole"]) ?? "Student";

            if (!PortalData.IsValidEmail(email) || password.Length == 0)
            {
                ShowMessage("Please enter a valid email and password.", false);
                return;
            }
            if (password.Length > 256)
            {
                ShowMessage("Password is too long.", false);
                return;
            }

            try
            {
                XmlDocument users = PortalData.Load(this, "accounts.xml", "accounts");
                XmlElement user = PortalData.FindUser(users, email);
                if (user == null || user.GetAttribute("role") != role ||
                    !PortalData.VerifyPassword(password, user.GetAttribute("salt"), user.GetAttribute("hash")))
                {
                    ShowMessage("The email, password, or selected role is incorrect.", false);
                    return;
                }

                Session["CampusAidRole"] = role;
                Session["CampusAidUser"] = email;
                Session["CampusAidFacultySession"] = role == "Faculty" ? "true" : null;
                string destination = role == "Faculty"
                    ? "faculty/dashboard.aspx"
                    : role == "Admin" ? "admin/dashboard.aspx" : "Student/dashboard.aspx";
                Response.Redirect(destination, false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception)
            {
                ShowMessage("Sign-in could not be completed because account storage is unavailable.", false);
            }
        }

        private void SetSelectedRole(string role)
        {
            if (role != "Faculty" && role != "Admin") role = "Student";
            roleStudent.CssClass = role == "Student" ? "role-btn active" : "role-btn";
            roleFaculty.CssClass = role == "Faculty" ? "role-btn active" : "role-btn";
            roleAdmin.CssClass = role == "Admin" ? "role-btn active" : "role-btn";
        }

        private void ShowMessage(string message, bool success)
        {
            loginMessage.InnerText = message;
            loginMessage.Attributes["class"] = success
                ? "form-message success"
                : "form-message error";
        }
    }
}
