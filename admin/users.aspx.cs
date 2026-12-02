using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CampusAid.Web
{
    public partial class Page_admin_users : Page
    {
        private List<CampusAid.Admin.AdminUser> Users
        {
            get
            {
                return CampusAid.Admin.AdminDataStore.Load("admin-users.xml", delegate
                {
                    return new List<CampusAid.Admin.AdminUser>
                    {
                        new CampusAid.Admin.AdminUser { Id="2024-8941", Name="Bokul Bormon", Email="sjenkins@university.edu", Role="Student", Department="Bio-Engineering", Status="Active", LastLogin="Oct 24, 09:41" },
                        new CampusAid.Admin.AdminUser { Id="F-2840", Name="Manab Roy", Email="rchen@university.edu", Role="Faculty", Department="Computer Science", Status="Active", LastLogin="Oct 24, 08:04" },
                        new CampusAid.Admin.AdminUser { Id="S-1024", Name="Sopnoo Roy", Email="mvance@university.edu", Role="Staff", Department="Campus Facilities", Status="Inactive", LastLogin="Oct 19, 14:22" }
                    };
                });
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) BindUsers();
        }

        private void BindUsers()
        {
            var users = Users;
            var search = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserSearch") as TextBox;
            var role = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserRoleFilter") as DropDownList;
            var status = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserStatusFilter") as DropDownList;
            var department = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserDepartmentFilter") as DropDownList;
            string query = search == null ? String.Empty : search.Text.Trim();
            if (role != null && role.SelectedValue != "All") users = users.Where(u => u.Role == role.SelectedValue).ToList();
            if (status != null && status.SelectedValue != "All") users = users.Where(u => u.Status == status.SelectedValue).ToList();
            if (department != null && department.SelectedValue != "All") users = users.Where(u => u.Department == department.SelectedValue).ToList();
            if (query.Length > 0) users = users.Where(u => u.Name.IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0 ||
                u.Email.IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0 || u.Id.IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0).ToList();

            var repeater = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "AdminUsersRepeater") as Repeater;
            if (repeater != null)
            {
                repeater.DataSource = users;
                repeater.DataBind();
            }
            var departments = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserDepartmentFilter") as DropDownList;
            if (departments != null && departments.Items.Count <= 1)
            {
                foreach (string item in Users.Select(u => u.Department).Distinct().OrderBy(x => x))
                    departments.Items.Add(new ListItem("Dept: " + item, item));
            }
        }

        protected void UserAction_Command(object sender, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "Toggle") return;
            var users = Users;
            var user = users.FirstOrDefault(u => u.Id == Convert.ToString(e.CommandArgument));
            if (user == null) return;
            user.Status = user.Status == "Active" ? "Inactive" : "Active";
            CampusAid.Admin.AdminDataStore.Save("admin-users.xml", users);
            BindUsers();
        }

        protected void UserFilter_Changed(object sender, EventArgs e)
        {
            BindUsers();
        }

        protected void UserSearch_Changed(object sender, EventArgs e)
        {
            BindUsers();
        }

        protected void UserAddButton_Click(object sender, EventArgs e)
        {
            var editor = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserEditor") as Panel;
            if (editor != null) editor.Visible = true;
        }

        protected void UserCancelButton_Click(object sender, EventArgs e)
        {
            var editor = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserEditor") as Panel;
            if (editor != null) editor.Visible = false;
            BindUsers();
        }

        protected void UserSaveButton_Click(object sender, EventArgs e)
        {
            string name = Input("adminNewUserName", 100);
            string email = Input("adminNewUserEmail", 150);
            string department = Input("adminNewUserDepartment", 100);
            var roleControl = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminNewUserRole") as DropDownList;
            string role = roleControl == null ? String.Empty : roleControl.SelectedValue;
            var message = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "AdminUsersMessage") as Literal;
            if (name.Length == 0 || department.Length == 0 || !IsValidEmail(email) ||
                !new[] { "Student", "Faculty", "Staff", "Admin" }.Contains(role))
            {
                if (message != null) message.Text = "Enter valid name, email, role, and department.";
                return;
            }

            var users = Users;
            if (users.Any(u => String.Equals(u.Email, email, StringComparison.OrdinalIgnoreCase)))
            {
                if (message != null) message.Text = "A user with this email already exists.";
                return;
            }

            users.Add(new CampusAid.Admin.AdminUser
            {
                Id = "USR-" + Guid.NewGuid().ToString("N").Substring(0, 10),
                Name = name,
                Email = email,
                Role = role,
                Department = department,
                Status = "Active",
                LastLogin = "Never"
            });
            CampusAid.Admin.AdminDataStore.Save("admin-users.xml", users);
            var editor = CampusAid.Admin.AdminDataStore.FindControlDeep(this, "adminUserEditor") as Panel;
            if (editor != null) editor.Visible = false;
            if (message != null) message.Text = "User added to the demonstration registry.";
            BindUsers();
        }

        private string Input(string id, int maxLength)
        {
            var control = CampusAid.Admin.AdminDataStore.FindControlDeep(this, id) as TextBox;
            string value = control == null ? String.Empty : control.Text.Trim();
            return value.Length > maxLength ? String.Empty : value;
        }

        private static bool IsValidEmail(string email)
        {
            try { return email.Length <= 150 && new System.Net.Mail.MailAddress(email).Address == email; }
            catch (FormatException) { return false; }
        }
    }
}
