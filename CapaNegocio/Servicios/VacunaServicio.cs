using System;
using System.Collections.Generic;
using System.Linq;
using CapaDatos;

namespace CapaNegocio.Servicios
{
    public class VacunaServicio
    {
        private string ConnStr =>
            System.Configuration.ConfigurationManager
            .ConnectionStrings["bd_adopcion_mascotasConnectionString"]
            .ConnectionString;

        public List<vacunas> ListarVacunas()
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.vacunas.OrderBy(v => v.nombre).ToList();
            }
        }

        public List<dynamic> ListarVacunasDeMascota(int idMascota)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var query = from mv in db.mascota_vacuna
                            join v in db.vacunas
                            on mv.id_vacuna equals v.id_vacuna
                            where mv.id_mascota == idMascota
                            select new
                            {
                                v.nombre,
                                mv.fecha_aplicacion
                            };

                return query.ToList<dynamic>();
            }
        }

        public (bool ok, string msg) AgregarVacuna(int idMascota, int idVacuna, DateTime fecha)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                bool existe = db.mascota_vacuna
                    .Any(x => x.id_mascota == idMascota && x.id_vacuna == idVacuna);

                if (existe)
                    return (false, "Esta vacuna ya fue registrada.");

                db.mascota_vacuna.InsertOnSubmit(new mascota_vacuna
                {
                    id_mascota = idMascota,
                    id_vacuna = idVacuna,
                    fecha_aplicacion = fecha
                });

                db.SubmitChanges();
                return (true, "Vacuna registrada correctamente.");
            }
        }
    }
}
