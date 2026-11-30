using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace CampusAid.Web
{
    public partial class Page_Student_resources : Page
    {
        private static readonly string[] SearchableCards = {
            "Campus Police Number not configured Sector A Admin Building 1st Floor 24/7 Dispatch",
            "Student Health Center Number not configured Sector B Wellness Wing 08:00 AM 06:00 PM",
            "Crisis Counseling Center Number not configured Sector B Wellness Wing Room 204",
            "Fire Safety Division Number not configured Sector D Operations Depot",
            "Campus IT Security Team Number not configured Sector C Tech Library Room 400",
            "Student Affairs Title IX Number not configured Sector A Admin Building Room 302"
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack) UpdateProfile();
                ApplySearch();
            }
            catch (Exception)
            {
                StudentDataStore.SetMessage(this, "resourceMessage", "Resources could not be loaded.", false);
            }
        }

        protected void SearchResources_Click(object sender, EventArgs e) { ApplySearch(); }

        protected void CallResource_Click(object sender, EventArgs e)
        {
            HtmlButton button = sender as HtmlButton;
            string service = ResourceName(button == null ? String.Empty : button.ID);
            StudentDataStore.SetMessage(this, "resourceMessage",
                service + ": No verified phone number is configured. Please contact your university for the correct number.", false);
        }

        protected void LocateResource_Click(object sender, EventArgs e)
        {
            HtmlButton button = sender as HtmlButton;
            string location = ResourceLocation(button == null ? String.Empty : button.ID);
            StudentDataStore.SetMessage(this, "resourceMessage",
                "Sample campus location: " + location + ". Map coordinates are not configured yet.", true);
        }

        private void ApplySearch()
        {
            TextBox search = StudentDataStore.Find(this, "resourceSearch") as TextBox;
            string query = (search == null ? String.Empty : search.Text).Trim();
            int visible = 0;
            for (int i = 0; i < SearchableCards.Length; i++)
            {
                HtmlGenericControl card = StudentDataStore.Find(this, "resourceCard" + (i + 1)) as HtmlGenericControl;
                bool match = String.IsNullOrEmpty(query) ||
                    SearchableCards[i].IndexOf(query, StringComparison.OrdinalIgnoreCase) >= 0;
                if (card != null) card.Visible = match;
                if (match) visible++;
            }
            Panel empty = StudentDataStore.Find(this, "resourceEmpty") as Panel;
            if (empty != null) empty.Visible = visible == 0;
        }

        private void UpdateProfile()
        {
            XElement profile = StudentDataStore.Profile();
            Literal name = StudentDataStore.Find(this, "sidebarUserName") as Literal;
            Literal id = StudentDataStore.Find(this, "sidebarUserId") as Literal;
            if (name != null) name.Text = StudentDataStore.Encode((string)profile.Attribute("name"));
            if (id != null) id.Text = "ID: " + StudentDataStore.Encode((string)profile.Attribute("studentId"));
        }

        private static string ResourceName(string id)
        {
            string[] names = { "Campus Police", "Student Health Center", "Crisis Counseling Center",
                "Fire Safety Division", "Campus IT Security Team", "Student Affairs & Title IX" };
            int index = ParseIndex(id, "callResource");
            return index < names.Length ? names[index] : "Campus service";
        }

        private static string ResourceLocation(string id)
        {
            string[] locations = { "Sector A, Admin Building 1st Floor", "Sector B, Wellness Wing",
                "Sector B, Wellness Wing Room 204", "Sector D, Operations Depot",
                "Sector C, Tech Library Room 400", "Sector A, Admin Building Room 302" };
            int index = ParseIndex(id, "locateResource");
            return index < locations.Length ? locations[index] : "Campus";
        }

        private static int ParseIndex(string id, string prefix)
        {
            int value;
            return id.StartsWith(prefix, StringComparison.Ordinal) &&
                Int32.TryParse(id.Substring(prefix.Length), out value) && value > 0 && value <= 6
                ? value - 1 : 6;
        }
    }
}
