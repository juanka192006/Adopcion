using System;
using System.Linq;
using CapaDatos;

namespace CapaNegocio.Servicios
{
    public class RefugioServicio
    {
        private string ConnStr =>
            System.Configuration.ConfigurationManager
            .ConnectionStrings["bd_adopcion_mascotasConnectionString"]
            .ConnectionString;

        public object ListarActivos()
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var q = from r in db.refugios
                        where (r.estado ?? "ACTIVO") == "ACTIVO"
                        orderby r.id_refugio descending
                        select new
                        {
                            r.id_refugio,
                            r.nombre,
                            r.direccion,
                            r.telefono,
                            r.correo,
                            r.capacidad,
                            r.estado,
                            r.fecha_registro
                        };

                return q.ToList();
            }
        }

        public refugios ObtenerPorId(int id)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.refugios.FirstOrDefault(x => x.id_refugio == id);
            }
        }

        public (bool ok, string msg) Crear(refugios r)
        {
            if (r == null) return (false, "Datos inválidos.");
            if (string.IsNullOrWhiteSpace(r.nombre)) return (false, "Nombre es obligatorio.");
            if (string.IsNullOrWhiteSpace(r.direccion)) return (false, "Dirección es obligatoria.");

            using (var db = new DataClasses1DataContext(ConnStr))
            {
                r.estado = "ACTIVO";
                r.fecha_registro = DateTime.Now;

                db.refugios.InsertOnSubmit(r);
                db.SubmitChanges();
                return (true, "Refugio creado.");
            }
        }

        public (bool ok, string msg) Editar(refugios r)
        {
            if (r == null) return (false, "Datos inválidos.");
            if (string.IsNullOrWhiteSpace(r.nombre)) return (false, "Nombre es obligatorio.");
            if (string.IsNullOrWhiteSpace(r.direccion)) return (false, "Dirección es obligatoria.");

            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var act = db.refugios.FirstOrDefault(x => x.id_refugio == r.id_refugio);
                if (act == null) return (false, "Refugio no encontrado.");

                act.nombre = r.nombre;
                act.direccion = r.direccion;
                act.telefono = r.telefono;
                act.correo = r.correo;
                act.capacidad = r.capacidad;

                db.SubmitChanges();
                return (true, "Refugio actualizado.");
            }
        }

        public (bool ok, string msg) EliminarLogico(int id)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var r = db.refugios.FirstOrDefault(x => x.id_refugio == id);
                if (r == null) return (false, "Refugio no encontrado.");

                r.estado = "INACTIVO";
                db.SubmitChanges();
                return (true, "Refugio desactivado.");
            }
        }

        public CapaNegocio.DTOs.RefugioStatsDTO ObtenerEstadisticas(int idUsuarioRescatador)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var usuario = db.usuarios.FirstOrDefault(u => u.id_usuario == idUsuarioRescatador);
                if (usuario == null || usuario.id_refugio == null) return null;

                var idRefugio = usuario.id_refugio.Value;
                var refugio = db.refugios.FirstOrDefault(r => r.id_refugio == idRefugio);
                if (refugio == null) return null;

                // Stats calculation
                var totalMascotas = db.mascotas.Count(m => m.id_refugio == idRefugio && m.estado == "ACTIVO" && (m.estado_adopcion == "DISPONIBLE" || m.estado_adopcion == "EN PROCESO"));
                
                var pendientes = db.solicitudes_adopcion.Count(s => 
                    s.estado == "PENDIENTE" && 
                    s.mascotas.id_refugio == idRefugio);
                
                var limiteFecha = DateTime.Now.AddDays(-30);
                var adopciones = db.adopciones.Count(a => 
                    a.fecha_adopcion >= limiteFecha && 
                    a.solicitudes_adopcion.mascotas.id_refugio == idRefugio);

                int capacidad = refugio.capacidad ?? 1; // avoid division by zero
                int porcentaje = totalMascotas * 100 / (capacidad > 0 ? capacidad : 1);
                if (porcentaje > 100) porcentaje = 100;

                return new CapaNegocio.DTOs.RefugioStatsDTO
                {
                    NombreRefugio = refugio.nombre,
                    TotalMascotas = totalMascotas,
                    AdopcionesUltimoMes = adopciones,
                    SolicitudesPendientes = pendientes,
                    CapacidadRefugio = refugio.capacidad ?? 0,
                    CapacidadOcupadaPorcentaje = porcentaje
                };
            }
        }
    }
}
