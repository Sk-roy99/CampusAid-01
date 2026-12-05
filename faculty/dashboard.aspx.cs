using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;

namespace CampusAid.Web
{
    public partial class Page_faculty_dashboard : Page
    {
        protected HtmlGenericControl dashboardActionMessage;

        protected void Page_Load(object sender, EventArgs e)
        {
            string action = Request.Form["dashboardAction"];
            if (action == "emergency")
            {
                dashboardActionMessage.InnerText =
                    "Demonstration completed. No emergency services were contacted.";
                dashboardActionMessage.Visible = true;
            }
            else if (action == "security")
            {
                dashboardActionMessage.InnerText =
                    "Campus Security phone number is not configured. Use your university's officially published emergency number.";
                dashboardActionMessage.Visible = true;
            }
        }
    }
}
