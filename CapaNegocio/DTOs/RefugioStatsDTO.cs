namespace CapaNegocio.DTOs
{
    public class RefugioStatsDTO
    {
        public int TotalMascotas { get; set; }
        public int AdopcionesUltimoMes { get; set; }
        public int SolicitudesPendientes { get; set; }
        public int CapacidadRefugio { get; set; }
        public int CapacidadOcupadaPorcentaje { get; set; }
        public string NombreRefugio { get; set; }
    }
}
