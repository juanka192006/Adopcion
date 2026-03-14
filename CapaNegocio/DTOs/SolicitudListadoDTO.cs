using System;

namespace CapaNegocio.DTOs
{
    public class SolicitudListadoDTO
    {
        public int IdSolicitud { get; set; }
        public string NombreMascota { get; set; }
        public string Estado { get; set; }
        public DateTime? FechaSolicitud { get; set; }
        public DateTime? FechaRetiro { get; set; }
    }
}
