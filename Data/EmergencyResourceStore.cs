using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Web;
using System.Xml.Serialization;

namespace CampusAid.Admin
{
    [Serializable]
    public class EmergencyResource
    {
        public string Id { get; set; }
        public string Category { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public string Extension { get; set; }
    }

    [Serializable]
    public class EmergencyProtocol
    {
        public string Id { get; set; }
        public string Title { get; set; }
        public string Category { get; set; }
        public string Updated { get; set; }
        public string Format { get; set; }
        public string StoredFileName { get; set; }
        public string OriginalFileName { get; set; }
    }

    public static class EmergencyResourceStore
    {
        private static readonly object SyncRoot = new object();
        private static readonly XmlSerializer ResourceSerializer = new XmlSerializer(typeof(List<EmergencyResource>));
        private static readonly XmlSerializer ProtocolSerializer = new XmlSerializer(typeof(List<EmergencyProtocol>));

        public static List<EmergencyResource> LoadResources()
        {
            lock (SyncRoot)
            {
                string path = GetDataPath("emergency-resources.xml");
                if (!File.Exists(path))
                {
                    var defaults = CreateDefaultResources();
                    Save(path, ResourceSerializer, defaults);
                    return defaults;
                }

                return Load<List<EmergencyResource>>(path, ResourceSerializer);
            }
        }

        public static void SaveResources(List<EmergencyResource> resources)
        {
            if (resources == null) throw new ArgumentNullException("resources");
            lock (SyncRoot)
            {
                Save(GetDataPath("emergency-resources.xml"), ResourceSerializer, resources);
            }
        }

        public static List<EmergencyProtocol> LoadProtocols()
        {
            lock (SyncRoot)
            {
                string path = GetDataPath("emergency-protocols.xml");
                if (!File.Exists(path))
                {
                    var defaults = CreateDefaultProtocols();
                    Save(path, ProtocolSerializer, defaults);
                    return defaults;
                }

                return Load<List<EmergencyProtocol>>(path, ProtocolSerializer);
            }
        }

        public static void SaveProtocols(List<EmergencyProtocol> protocols)
        {
            if (protocols == null) throw new ArgumentNullException("protocols");
            lock (SyncRoot)
            {
                Save(GetDataPath("emergency-protocols.xml"), ProtocolSerializer, protocols);
            }
        }

        public static string SaveProtocolFile(Stream content)
        {
            if (content == null) throw new ArgumentNullException("content");

            string fileName = Guid.NewGuid().ToString("N", CultureInfo.InvariantCulture) + ".pdf";
            string path = GetProtocolFilePath(fileName);
            Directory.CreateDirectory(Path.GetDirectoryName(path));
            using (var output = new FileStream(path, FileMode.CreateNew, FileAccess.Write, FileShare.None))
            {
                content.CopyTo(output);
            }
            return fileName;
        }

        public static string GetProtocolFilePath(string fileName)
        {
            if (String.IsNullOrEmpty(fileName) || fileName.Length != 36 ||
                !fileName.EndsWith(".pdf", StringComparison.OrdinalIgnoreCase))
            {
                throw new ArgumentException("Invalid protocol file name.", "fileName");
            }

            string id = fileName.Substring(0, 32);
            Guid parsedId;
            if (!Guid.TryParseExact(id, "N", out parsedId))
            {
                throw new ArgumentException("Invalid protocol file name.", "fileName");
            }
            return Path.Combine(HttpRuntime.AppDomainAppPath, "App_Data", "Protocols", fileName);
        }

        public static void DeleteProtocolFile(string fileName)
        {
            string path = GetProtocolFilePath(fileName);
            if (File.Exists(path)) File.Delete(path);
        }

        private static string GetDataPath(string fileName)
        {
            string directory = Path.Combine(HttpRuntime.AppDomainAppPath, "App_Data");
            Directory.CreateDirectory(directory);
            return Path.Combine(directory, fileName);
        }

        private static T Load<T>(string path, XmlSerializer serializer)
        {
            using (var stream = new FileStream(path, FileMode.Open, FileAccess.Read, FileShare.Read))
            {
                return (T)serializer.Deserialize(stream);
            }
        }

        private static void Save<T>(string path, XmlSerializer serializer, T value)
        {
            string temporaryPath = path + "." + Guid.NewGuid().ToString("N") + ".tmp";
            try
            {
                using (var stream = new FileStream(temporaryPath, FileMode.CreateNew, FileAccess.Write, FileShare.None))
                {
                    serializer.Serialize(stream, value);
                }

                if (File.Exists(path))
                {
                    string backupPath = path + ".bak";
                    if (File.Exists(backupPath)) File.Delete(backupPath);
                    File.Replace(temporaryPath, path, backupPath);
                    if (File.Exists(backupPath)) File.Delete(backupPath);
                }
                else
                {
                    File.Move(temporaryPath, path);
                }
            }
            finally
            {
                if (File.Exists(temporaryPath)) File.Delete(temporaryPath);
            }
        }

        private static List<EmergencyResource> CreateDefaultResources()
        {
            return new List<EmergencyResource>
            {
                new EmergencyResource
                {
                    Id = "health-center",
                    Category = "Clinic",
                    Title = "Student Health Center",
                    Description = "Primary care, urgent medical attention, and on-duty dispatch.",
                    Extension = "2233"
                },
                new EmergencyResource
                {
                    Id = "campus-police",
                    Category = "Security",
                    Title = "Campus Police Dispatch",
                    Description = "24/7 patrol response, escort services, threat management.",
                    Extension = "9111"
                },
                new EmergencyResource
                {
                    Id = "counseling-wellness",
                    Category = "Support",
                    Title = "Counseling & Wellness",
                    Description = "Mental health crises, stress support, and anonymous help files.",
                    Extension = "4455"
                }
            };
        }

        private static List<EmergencyProtocol> CreateDefaultProtocols()
        {
            return new List<EmergencyProtocol>
            {
                new EmergencyProtocol
                {
                    Id = "active-shooter",
                    Title = "Active Shooter Response",
                    Category = "Critical",
                    Updated = "Sep 12, 2024",
                    Format = "PDF (1.2MB)",
                    StoredFileName = String.Empty,
                    OriginalFileName = String.Empty
                },
                new EmergencyProtocol
                {
                    Id = "chemical-hazard-spill",
                    Title = "Chemical / Hazard Spill",
                    Category = "Hazmat",
                    Updated = "Aug 30, 2024",
                    Format = "PDF (850KB)",
                    StoredFileName = String.Empty,
                    OriginalFileName = String.Empty
                }
            };
        }
    }
}
