using System;
using System.Collections.Generic;
using CapaDatos;

namespace CapaNegocio.DTOs
{
    public class SolicitudDetalleDTO
    {
        public solicitudes_adopcion Solicitud { get; set; }
        public usuarios Usuario { get; set; }
        public mascotas Mascota { get; set; }
        public solicitud_adopcion_detalle Detalle { get; set; }
        public List<solicitud_documentos> Documentos { get; set; }
    }
}
