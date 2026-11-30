using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    public partial class Page_Student_sos : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) UpdateProfile();
        }

        protected void ActivateSOS_Click(object sender, EventArgs e)
        {
            Panel modal = StudentDataStore.Find(this, "sosHoldModal") as Panel;
            if (modal != null) modal.Visible = true;
        }

        protected void CloseSOS_Click(object sender, EventArgs e)
        {
            Panel modal = StudentDataStore.Find(this, "sosHoldModal") as Panel;
            if (modal != null) modal.Visible = false;
        }

        protected void DialResource_Click(object sender, EventArgs e)
        {
            HtmlButton button = sender as HtmlButton;
            string service = button == null ? "Emergency service" : button.ID == "dialHealth" ?
                "Campus Health Center" : button.ID == "dialFire" ? "Fire & Hazmat Dispatch" : "Campus Police";
            StudentDataStore.SetMessage(this, "sosMessage",
                service + ": No verified phone number has been configured. This is a demonstration.", false);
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
