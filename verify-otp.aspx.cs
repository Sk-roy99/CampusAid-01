using System;
using System.Text;
using System.Web.UI;
using System.Web.UI.HtmlControls;

namespace CampusAid.Web
{
    public partial class Page_CampusAid_verify_otp : Page
    {
        protected HtmlGenericControl demoOtp;
        protected HtmlGenericControl otpMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["CampusAidRecoveryEmail"] == null)
            {
                SetMessage("Start again from Forgot Password to request a verification code.", false);
                demoOtp.InnerText = "No demo code has been generated.";
                return;
            }

            DisplayDemoCode();
            if (!IsPostBack) return;

            if (Request.Form["resendOtp"] != null)
            {
                IssueCode();
                DisplayDemoCode();
                SetMessage("A new demo verification code was generated. It is valid for five minutes.", true);
            }
            else if (Request.Form["verifyOtp"] != null)
            {
                VerifyCode();
            }
        }

        private void VerifyCode()
        {
            string submitted = String.Concat(
                Request.Form["otp1"], Request.Form["otp2"], Request.Form["otp3"],
                Request.Form["otp4"], Request.Form["otp5"], Request.Form["otp6"]);
            string expected = Convert.ToString(Session["CampusAidRecoveryCode"]);
            DateTime expiry = Session["CampusAidRecoveryExpiry"] is DateTime
                ? (DateTime)Session["CampusAidRecoveryExpiry"]
                : DateTime.MinValue;

            if (submitted.Length != 6 || !IsDigits(submitted))
            {
                SetMessage("Enter all six digits of the verification code.", false);
                return;
            }
            if (DateTime.UtcNow > expiry || String.IsNullOrEmpty(expected))
            {
                SetMessage("The verification code has expired. Request a new code.", false);
                return;
            }
            if (!FixedTimeEquals(submitted, expected))
            {
                SetMessage("That verification code is incorrect.", false);
                return;
            }

            Session.Remove("CampusAidRecoveryCode");
            Session.Remove("CampusAidRecoveryExpiry");
            Session["CampusAidRecoveryVerified"] = true;
            Response.Redirect("login.aspx", false);
            Context.ApplicationInstance.CompleteRequest();
        }

        private void IssueCode()
        {
            byte[] bytes = new byte[4];
            using (System.Security.Cryptography.RandomNumberGenerator generator =
                System.Security.Cryptography.RandomNumberGenerator.Create())
            {
                generator.GetBytes(bytes);
            }
            uint value = BitConverter.ToUInt32(bytes, 0);
            Session["CampusAidRecoveryCode"] = (100000 + (value % 900000)).ToString("D6");
            Session["CampusAidRecoveryExpiry"] = DateTime.UtcNow.AddMinutes(5);
        }

        private void DisplayDemoCode()
        {
            string code = Convert.ToString(Session["CampusAidRecoveryCode"]);
            DateTime expiry = Session["CampusAidRecoveryExpiry"] is DateTime
                ? (DateTime)Session["CampusAidRecoveryExpiry"]
                : DateTime.MinValue;
            demoOtp.InnerText = String.IsNullOrEmpty(code) || DateTime.UtcNow > expiry
                ? "Demo code unavailable or expired. Request a new code."
                : "Demo Verification Code: " + code +
                  " (for demonstration only; no email is sent)";
        }

        private static bool IsDigits(string value)
        {
            foreach (char character in value)
            {
                if (character < '0' || character > '9') return false;
            }
            return true;
        }

        private static bool FixedTimeEquals(string left, string right)
        {
            int difference = left.Length ^ right.Length;
            int count = Math.Min(left.Length, right.Length);
            for (int i = 0; i < count; i++) difference |= left[i] ^ right[i];
            return difference == 0;
        }

        private void SetMessage(string text, bool success)
        {
            otpMessage.InnerText = text;
            otpMessage.Attributes["class"] = success
                ? "form-message success"
                : "form-message error";
        }
    }
}
