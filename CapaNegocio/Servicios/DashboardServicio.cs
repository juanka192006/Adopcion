using System.Linq;
using CapaDatos;

namespace CapaNegocio.Servicios
{
    public class DashboardServicio
    {
        // DTO interno simple
        public class MetricasAdmin
        {
            public int Usuarios { get; set; }
            public int Representantes { get; set; }
            public int Administradores { get; set; }
            public int Mascotas { get; set; }
            public int Aprobadas { get; set; }
            public int Rechazadas { get; set; }
            public int Refugios { get; set; }
        }

        public MetricasAdmin ObtenerMetricasAdmin()
        {
            using (var dc = new DataClasses1DataContext())
            {
                // Usuarios activos
                int usuarios = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM usuarios WHERE estado='ACTIVO'"
                ).FirstOrDefault();

                // Administradores activos
                int admins = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM usuarios WHERE estado='ACTIVO' AND rol='ADMIN'"
                ).FirstOrDefault();

                // Representantes activos (antes RESCATADOR)
                int representantes = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM usuarios WHERE estado='ACTIVO' AND rol='REPRESENTANTESREFUGIOS'"
                ).FirstOrDefault();

                // Mascotas activas
                int mascotas = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM mascotas WHERE estado='ACTIVO'"
                ).FirstOrDefault();

                // Solicitudes
                int aprobadas = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM solicitudes_adopcion WHERE estado='APROBADA'"
                ).FirstOrDefault();

                int rechazadas = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM solicitudes_adopcion WHERE estado='RECHAZADA'"
                ).FirstOrDefault();

                // Refugios activos
                int refugios = dc.ExecuteQuery<int>(
                    "SELECT COUNT(*) FROM refugios WHERE estado='ACTIVO'"
                ).FirstOrDefault();

                return new MetricasAdmin
                {
                    Usuarios = usuarios,
                    Representantes = representantes,
                    Administradores = admins,
                    Mascotas = mascotas,
                    Aprobadas = aprobadas,
                    Rechazadas = rechazadas,
                    Refugios = refugios
                };
            }
        }
    }
}
