using System;
using System.Globalization;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace CampusAid.Admin
{
    public partial class ResourcesPage : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string downloadName = Request.QueryString["download"];
            if (!String.IsNullOrEmpty(downloadName))
            {
                Visible = false;
                DownloadProtocol(downloadName);
                return;
            }

            if (!IsPostBack)
            {
                BindData();
            }
        }

        protected void AddResource_Click(object sender, EventArgs e)
        {
            EditingResourceId.Value = String.Empty;
            ResourceEditorHeading.Text = "Add Emergency Resource";
            ResourceTitle.Text = String.Empty;
            ResourceDescription.Text = String.Empty;
            ResourceExtension.Text = String.Empty;
            ResourceCategory.SelectedValue = "Support";
            ResourceEditor.Visible = true;
            ProtocolEditor.Visible = false;
            StatusMessage.Text = String.Empty;
        }

        protected void Resources_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string id = Convert.ToString(e.CommandArgument, CultureInfo.InvariantCulture);
            var resources = EmergencyResourceStore.LoadResources();
            var resource = resources.FirstOrDefault(item => item.Id == id);
            if (resource == null)
            {
                ShowError("The selected resource no longer exists.");
                BindData();
                return;
            }

            if (e.CommandName == "DeleteResource")
            {
                resources.RemoveAll(item => item.Id == id);
                EmergencyResourceStore.SaveResources(resources);
                ShowMessage("Resource deleted.");
                BindData();
                return;
            }

            if (e.CommandName == "EditResource")
            {
                EditingResourceId.Value = resource.Id;
                ResourceEditorHeading.Text = "Edit Emergency Resource";
                ResourceTitle.Text = resource.Title;
                ResourceDescription.Text = resource.Description;
                ResourceExtension.Text = resource.Extension;
                ResourceCategory.SelectedValue = resource.Category;
                ResourceEditor.Visible = true;
                ProtocolEditor.Visible = false;
            }
        }

        protected void SaveResource_Click(object sender, EventArgs e)
        {
            string title = ResourceTitle.Text.Trim();
            string description = ResourceDescription.Text.Trim();
            string extension = ResourceExtension.Text.Trim();

            if (title.Length == 0 || description.Length == 0 || extension.Length == 0)
            {
                ShowError("Enter a name, description, and contact extension.");
                ResourceEditor.Visible = true;
                BindData();
                return;
            }

            var resources = EmergencyResourceStore.LoadResources();
            string id = EditingResourceId.Value;
            var resource = resources.FirstOrDefault(item => item.Id == id);
            if (id.Length > 0 && resource == null)
            {
                ShowError("The resource being edited no longer exists.");
                ResourceEditor.Visible = false;
                BindData();
                return;
            }

            if (resource == null)
            {
                resource = new EmergencyResource { Id = Guid.NewGuid().ToString("N") };
                resources.Add(resource);
            }

            resource.Title = title;
            resource.Description = description;
            resource.Extension = extension;
            resource.Category = ResourceCategory.SelectedValue;
            EmergencyResourceStore.SaveResources(resources);
            ResourceEditor.Visible = false;
            ShowMessage("Resource saved.");
            BindData();
        }

        protected void CancelResource_Click(object sender, EventArgs e)
        {
            ResourceEditor.Visible = false;
            BindData();
        }

        protected void Protocols_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string id = Convert.ToString(e.CommandArgument, CultureInfo.InvariantCulture);
            var protocol = EmergencyResourceStore.LoadProtocols().FirstOrDefault(item => item.Id == id);
            if (protocol == null)
            {
                ShowError("The selected protocol no longer exists.");
                BindData();
                return;
            }

            ProtocolTitle.Text = protocol.Title;
            ProtocolCategory.Text = protocol.Category;
            EditingProtocolId.Value = protocol.Id;
            ProtocolEditor.Visible = true;
            ResourceEditor.Visible = false;
        }

        protected void SaveProtocol_Click(object sender, EventArgs e)
        {
            string title = ProtocolTitle.Text.Trim();
            string category = ProtocolCategory.Text.Trim();
            if (title.Length == 0 || category.Length == 0)
            {
                ShowError("Enter a protocol title and category.");
                ProtocolEditor.Visible = true;
                BindData();
                return;
            }

            var protocols = EmergencyResourceStore.LoadProtocols();
            var protocol = protocols.FirstOrDefault(item => item.Id == EditingProtocolId.Value);
            if (protocol == null)
            {
                ShowError("The selected protocol no longer exists.");
                ProtocolEditor.Visible = false;
                BindData();
                return;
            }

            protocol.Title = title;
            protocol.Category = category;
            protocol.Updated = DateTime.Now.ToString("MMM d, yyyy", CultureInfo.InvariantCulture);
            EmergencyResourceStore.SaveProtocols(protocols);
            ProtocolEditor.Visible = false;
            ShowMessage("Protocol updated.");
            BindData();
        }

        protected void CancelProtocol_Click(object sender, EventArgs e)
        {
            ProtocolEditor.Visible = false;
            BindData();
        }

        protected void UploadProtocol_Click(object sender, EventArgs e)
        {
            if (!ProtocolFile.HasFile)
            {
                ShowError("Choose a PDF protocol to upload.");
                BindData();
                return;
            }

            if (ProtocolFile.PostedFile.ContentLength > 10 * 1024 * 1024 ||
                !String.Equals(Path.GetExtension(ProtocolFile.FileName), ".pdf", StringComparison.OrdinalIgnoreCase) ||
                !HasPdfSignature(ProtocolFile.PostedFile.InputStream))
            {
                ShowError("Choose a valid PDF smaller than 10 MB.");
                BindData();
                return;
            }

            string title = Path.GetFileNameWithoutExtension(ProtocolFile.FileName).Trim();
            if (title.Length == 0)
            {
                ShowError("The PDF filename must include a title.");
                BindData();
                return;
            }

            string storedFileName = EmergencyResourceStore.SaveProtocolFile(ProtocolFile.PostedFile.InputStream);
            bool metadataSaved = false;
            try
            {
                var protocols = EmergencyResourceStore.LoadProtocols();
                protocols.Add(new EmergencyProtocol
                {
                    Id = Guid.NewGuid().ToString("N"),
                    Title = title,
                    Category = "Critical",
                    Updated = DateTime.Now.ToString("MMM d, yyyy", CultureInfo.InvariantCulture),
                    Format = String.Format(CultureInfo.InvariantCulture, "PDF ({0:0.00}MB)", ProtocolFile.PostedFile.ContentLength / (1024d * 1024d)),
                    StoredFileName = storedFileName,
                    OriginalFileName = Path.GetFileName(ProtocolFile.FileName)
                });
                EmergencyResourceStore.SaveProtocols(protocols);
                metadataSaved = true;
            }
            finally
            {
                if (!metadataSaved)
                {
                    EmergencyResourceStore.DeleteProtocolFile(storedFileName);
                }
            }

            ShowMessage("Protocol uploaded.");
            BindData();
        }

        protected string GetCategoryCss(object categoryValue)
        {
            string category = Convert.ToString(categoryValue, CultureInfo.InvariantCulture);
            if (String.Equals(category, "Clinic", StringComparison.OrdinalIgnoreCase)) return "clinic";
            if (String.Equals(category, "Security", StringComparison.OrdinalIgnoreCase)) return "security";
            if (String.Equals(category, "Support", StringComparison.OrdinalIgnoreCase)) return "support";
            if (String.Equals(category, "Hazmat", StringComparison.OrdinalIgnoreCase)) return "hazmat";
            return "critical";
        }

        protected bool HasProtocolFile(object fileNameValue)
        {
            return !String.IsNullOrEmpty(Convert.ToString(fileNameValue, CultureInfo.InvariantCulture));
        }

        protected string GetProtocolDownloadUrl(object fileNameValue)
        {
            string fileName = Convert.ToString(fileNameValue, CultureInfo.InvariantCulture);
            return ResolveUrl("~/admin/resources.aspx?download=" + HttpUtility.UrlEncode(fileName));
        }

        private void BindData()
        {
            ResourcesRepeater.DataSource = EmergencyResourceStore.LoadResources();
            ResourcesRepeater.DataBind();
            ProtocolsRepeater.DataSource = EmergencyResourceStore.LoadProtocols();
            ProtocolsRepeater.DataBind();
        }

        private void ShowMessage(string message)
        {
            StatusMessage.CssClass = "admin-resource-message";
            StatusMessage.Text = HttpUtility.HtmlEncode(message);
        }

        private void ShowError(string message)
        {
            StatusMessage.CssClass = "admin-resource-message admin-resource-error";
            StatusMessage.Text = HttpUtility.HtmlEncode(message);
        }

        private static bool HasPdfSignature(Stream stream)
        {
            if (!stream.CanSeek || stream.Length < 5) return false;
            long originalPosition = stream.Position;
            byte[] signature = new byte[5];
            stream.Position = 0;
            int read = stream.Read(signature, 0, signature.Length);
            stream.Position = originalPosition;
            return read == signature.Length &&
                signature[0] == 0x25 && signature[1] == 0x50 &&
                signature[2] == 0x44 && signature[3] == 0x46 &&
                signature[4] == 0x2D;
        }

        private void DownloadProtocol(string storedFileName)
        {
            if (storedFileName.Length != 36 ||
                !storedFileName.EndsWith(".pdf", StringComparison.OrdinalIgnoreCase) ||
                storedFileName.Substring(0, 32).Any(character => !Uri.IsHexDigit(character)))
            {
                Response.StatusCode = 404;
                Response.SuppressContent = true;
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            var protocol = EmergencyResourceStore.LoadProtocols()
                .FirstOrDefault(item => item.StoredFileName == storedFileName);
            if (protocol == null)
            {
                Response.StatusCode = 404;
                Response.SuppressContent = true;
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            string path = EmergencyResourceStore.GetProtocolFilePath(storedFileName);
            if (!File.Exists(path))
            {
                Response.StatusCode = 404;
                Response.SuppressContent = true;
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            string downloadName = Path.GetFileName(protocol.OriginalFileName);
            downloadName = downloadName.Replace("\"", String.Empty).Replace("\r", String.Empty).Replace("\n", String.Empty);
            Response.Clear();
            Response.ContentType = "application/pdf";
            Response.AddHeader("Content-Disposition", "attachment; filename=\"" + downloadName + "\"");
            Response.TransmitFile(path);
            Context.ApplicationInstance.CompleteRequest();
        }
    }
}
