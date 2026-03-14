using System.Collections.Generic;

namespace CapaNegocio.DTOs
{
    public class MascotaDTO
    {
        public int id_mascota { get; set; }
        public string nombre { get; set; }
        public string especie { get; set; }
        public string raza { get; set; }
        public string sexo { get; set; }
        public int? edad_aproximada { get; set; }
        public string tamano { get; set; }
        public string estado_adopcion { get; set; }
        public string descripcion { get; set; }

        public List<string> Fotos { get; set; } = new List<string>();
    }
}
