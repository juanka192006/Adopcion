using System.Data.Linq.Mapping;

namespace CapaDatos
{
    public partial class usuarios
    {
        [Column(Storage = "_foto_url", DbType = "VarChar(255)")]
        public string foto_url { get; set; }
    }
}
