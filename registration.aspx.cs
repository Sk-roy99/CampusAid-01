using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Xml;

namespace CampusAid.Web
{
    public partial class Page_CampusAid_registration : Page
    {
        protected TextBox fullName;
        protected TextBox registerEmail;
        protected TextBox registerPassword;
        protected TextBox confirmPassword;
        protected Button roleStudent;
        protected Button roleFaculty;
        protected Button roleAdmin;
        protected HtmlGenericControl registerMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            SetSelectedRole(Convert.ToString(Session["CampusAidSelectedRole"]) ?? "Student");
            if (!IsPostBack) return;

            string toggle = Request.Form["passwordToggle"];
            if (toggle == "register")
            {
                registerPassword.Text = Request.Form[registerPassword.UniqueID] ?? String.Empty;
                registerPassword.TextMode = TextBoxMode.SingleLine;
            }
            else if (toggle == "confirm")
            {
                confirmPassword.Text = Request.Form[confirmPassword.UniqueID] ?? String.Empty;
                confirmPassword.TextMode = TextBoxMode.SingleLine;
            }

            if (Request.Form["registerSubmit"] != null)
            {
                ProcessRegistration();
            }
        }

        protected void RoleChoice_Click(object sender, EventArgs e)
        {
            Button button = sender as Button;
            if (button == null) return;
            Session["CampusAidSelectedRole"] = button.CommandArgument;
            SetSelectedRole(button.CommandArgument);
        }

        private void ProcessRegistration()
        {
            string name = PortalData.SafeText(Request.Form[fullName.UniqueID], 100);
            string email = PortalData.NormalizeEmail(Request.Form[registerEmail.UniqueID]);
            string password = Request.Form[registerPassword.UniqueID] ?? String.Empty;
            string confirmation = Request.Form[confirmPassword.UniqueID] ?? String.Empty;
            string role = Convert.ToString(Session["CampusAidSelectedRole"]) ?? "Student";

            if (name.Length < 3 || name.Length > 100)
            {
                ShowMessage("Full name must contain between 3 and 100 characters.", false);
                return;
            }
            if (!PortalData.IsValidEmail(email))
            {
                ShowMessage("Please enter a valid university email.", false);
                return;
            }
            if (password.Length < 8 || password.Length > 256)
            {
                ShowMessage("Password must contain between 8 and 256 characters.", false);
                return;
            }
            if (!String.Equals(password, confirmation, StringComparison.Ordinal))
            {
                ShowMessage("Passwords do not match.", false);
                return;
            }
            if (role != "Student" && role != "Faculty" && role != "Admin")
            {
                ShowMessage("Please select a valid access role.", false);
                return;
            }

            try
            {
                XmlDocument users = PortalData.Load(this, "accounts.xml", "accounts");
                if (PortalData.FindUser(users, email) != null)
                {
                    ShowMessage("An account already exists for that email address.", false);
                    return;
                }

                string salt;
                string hash = PortalData.HashPassword(password, out salt);
                XmlElement user = users.CreateElement("user");
                user.SetAttribute("email", email);
                user.SetAttribute("name", name);
                user.SetAttribute("role", role);
                user.SetAttribute("salt", salt);
                user.SetAttribute("hash", hash);
                users.DocumentElement.AppendChild(user);
                PortalData.Save(this, "accounts.xml", users);
                Session["CampusAidSelectedRole"] = role;
                ShowMessage("Account created. You can now sign in with your selected role.", true);
            }
            catch (Exception)
            {
                ShowMessage("Registration could not be saved. Please try again.", false);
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
            registerMessage.InnerText = message;
            registerMessage.Attributes["class"] = success
                ? "form-message success"
                : "form-message error";
        }
    }
}
