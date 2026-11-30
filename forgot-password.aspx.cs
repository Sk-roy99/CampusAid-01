using System;
using System.Security.Cryptography;
using System.Web.UI;
using System.Web.UI.HtmlControls;

namespace CampusAid.Web
{
    public partial class Page_CampusAid_forgot_password : Page
    {
        protected HtmlGenericControl forgotMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack || Request.Form["forgotSubmit"] == null) return;

            string email = PortalData.NormalizeEmail(Request.Form["email"]);
            if (!PortalData.IsValidEmail(email))
            {
                ShowMessage("Please enter a valid university email address.", false);
                return;
            }

            Session["CampusAidRecoveryEmail"] = email;
            IssueCode();
            Response.Redirect("verify-otp.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void IssueCode()
        {
            byte[] bytes = new byte[4];
            using (RandomNumberGenerator generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(bytes);
            }

            uint value = BitConverter.ToUInt32(bytes, 0);
            string code = (100000 + (value % 900000)).ToString("D6");
            Session["CampusAidRecoveryCode"] = code;
            Session["CampusAidRecoveryExpiry"] = DateTime.UtcNow.AddMinutes(5);
        }

        private void ShowMessage(string message, bool success)
        {
            forgotMessage.InnerText = message;
            forgotMessage.Attributes["class"] = success
                ? "form-message success"
                : "form-message error";
        }
    }
}
