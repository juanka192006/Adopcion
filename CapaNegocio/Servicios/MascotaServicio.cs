using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using CapaDatos;

namespace CapaNegocio.Servicios
{
    public class MascotaServicio
    {
        private string ConnStr =>
            System.Configuration.ConfigurationManager.ConnectionStrings["bd_adopcion_mascotasConnectionString"].ConnectionString;

        public object ListarMascotasActivas()
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var query =
                    from m in db.mascotas
                    where m.estado == "ACTIVO"
                    select new
                    {
                        m.id_mascota,
                        m.nombre,
                        m.especie,
                        m.raza,
                        m.sexo,
                        m.edad_aproximada,
                        m.tamano,
                        m.color,
                        m.estado_salud,
                        m.estado_adopcion,
                        m.fecha_rescate,
                        m.id_refugio,
                        m.id_rescatador
                    };

                return query.ToList();
            }
        }
        public bool ExisteRefugio(int idRefugio)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.refugios.Any(r => r.id_refugio == idRefugio);
            }
        }

        public bool ExisteUsuario(int idUsuario)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.usuarios.Any(u => u.id_usuario == idUsuario);
            }
        }

        public (bool ok, string msg) EliminarLogico(int idMascota)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var m = db.mascotas.FirstOrDefault(x => x.id_mascota == idMascota);
                if (m == null) return (false, "Mascota no existe.");

                m.estado = "INACTIVO";
                db.SubmitChanges();
                return (true, "Mascota eliminada (lógico).");
            }
        }
        public List<dynamic> ListarMascotasParaFeed(string busqueda = "", string especie = "", string edad = "", string ciudad = "", int? idRefugio = null)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var query = db.mascotas.Where(m => m.estado == "ACTIVO");

                if (idRefugio.HasValue)
                {
                    query = query.Where(m => m.id_refugio == idRefugio.Value);
                }


                if (!string.IsNullOrWhiteSpace(busqueda))
                {
                    query = query.Where(m => m.nombre.Contains(busqueda) || m.raza.Contains(busqueda));
                }

                if (!string.IsNullOrWhiteSpace(especie) && especie != "Especie: Todas" && especie != "Todas")
                {
                    string espObj = especie.Trim().ToUpper();
                    if (espObj == "PERROS") espObj = "PERRO";
                    if (espObj == "GATOS") espObj = "GATO";
                    query = query.Where(m => m.especie.ToUpper() == espObj);
                }

                if (!string.IsNullOrWhiteSpace(edad) && edad != "Edad: Todas" && edad != "Todas")
                {
                    if (edad == "Cachorro")
                        query = query.Where(m => m.edad_aproximada < 1);
                    else if (edad == "Adulto")
                        query = query.Where(m => m.edad_aproximada >= 1);
                }

                if (!string.IsNullOrWhiteSpace(ciudad) && ciudad != "Ciudad: Todas" && ciudad != "Todas")
                {
                    query = query.Where(m => (m.usuarios != null && m.usuarios.ciudad == ciudad) || (m.refugios != null && m.refugios.direccion.Contains(ciudad)));
                }

                var mascotas = query
                    .OrderByDescending(m => m.id_mascota)
                    .Select(m => new
                    {
                        m.id_mascota,
                        m.nombre,
                        m.especie,
                        m.raza,
                        m.sexo,
                        m.edad_aproximada,
                        m.tamano,
                        m.estado_adopcion,   // se muestra en la tarjeta
                        m.descripcion,
                        Fotos = db.fotos_mascota
                            .Where(f => f.id_mascota == m.id_mascota)
                            .OrderBy(f => f.id_foto)
                            .Select(f => f.url_foto)
                            .Take(4)
                            .ToList()
                    })
                    .ToList();

                return mascotas.Cast<dynamic>().ToList();
            }
        }



        public mascotas ObtenerPorId(int idMascota)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.mascotas.FirstOrDefault(x => x.id_mascota == idMascota);
            }
        }
        public int? ObtenerIdRepresentantePorRefugio(int idRefugio)
        {
            using (var dc = new DataClasses1DataContext())
            {
                return dc.usuarios
                    .Where(u => u.estado == "ACTIVO"
                             && u.rol == "REPRESENTANTESREFUGIOS"
                             && u.id_refugio == idRefugio)
                    .Select(u => (int?)u.id_usuario)
                    .FirstOrDefault();
            }
        }


        public List<fotos_mascota> ObtenerFotos(int idMascota)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.fotos_mascota.Where(f => f.id_mascota == idMascota).ToList();
            }
        }

        public (bool ok, string msg, int idMascota) CrearMascota(
    mascotas nueva,
    List<string> urlsFotos,
    List<string> temperamentos
)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                nueva.estado = "ACTIVO";
                db.mascotas.InsertOnSubmit(nueva);
                db.SubmitChanges();

                // Fotos
                if (urlsFotos != null)
                {
                    foreach (var url in urlsFotos.Where(x => !string.IsNullOrWhiteSpace(x)))
                    {
                        db.fotos_mascota.InsertOnSubmit(new fotos_mascota
                        {
                            id_mascota = nueva.id_mascota,
                            url_foto = url
                        });
                    }
                    db.SubmitChanges();
                }

                // 🔥 TEMPERAMENTOS (este es el paso 2)
                if (temperamentos != null && temperamentos.Any())
                {
                    var tagsDb = db.temperamento
                                   .Where(t => temperamentos.Contains(t.tag))
                                   .ToList();

                    foreach (var tag in tagsDb)
                    {
                        db.mascota_temperamento.InsertOnSubmit(new mascota_temperamento
                        {
                            id_mascota = nueva.id_mascota,
                            id_temperamento = tag.id_temperamento
                        });
                    }

                    db.SubmitChanges();
                }

                return (true, "Mascota creada.", nueva.id_mascota);
            }
        }

        public List<string> ObtenerTemperamentosPorMascota(int idMascota)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var query =
                    from mt in db.mascota_temperamento
                    join t in db.temperamento
                        on mt.id_temperamento equals t.id_temperamento
                    where mt.id_mascota == idMascota
                    select t.tag;

                return query.ToList();
            }
        }

        public (bool ok, string msg) ActualizarMascota(
            mascotas cambios,
            List<string> nuevasUrlsFotos, // si viene null -> no tocar fotos
            bool reemplazarFotos,
            List<string> temperamentos

        )
        {
            if (cambios == null) return (false, "Datos inválidos.");

            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var m = db.mascotas.FirstOrDefault(x => x.id_mascota == cambios.id_mascota);
                if (m == null) return (false, "Mascota no existe.");

                // Campos editables
                m.nombre = cambios.nombre;
                m.especie = cambios.especie;
                m.raza = cambios.raza;
                m.sexo = cambios.sexo;
                m.edad_aproximada = cambios.edad_aproximada;
                m.tamano = cambios.tamano;
                m.color = cambios.color;
                m.estado_salud = cambios.estado_salud;
                m.estado_adopcion = cambios.estado_adopcion;
                m.descripcion = cambios.descripcion;
                m.fecha_rescate = cambios.fecha_rescate;
                m.id_refugio = cambios.id_refugio;
                m.id_rescatador = cambios.id_rescatador;

                // Fotos
                if (reemplazarFotos && nuevasUrlsFotos != null)
                {
                    if (nuevasUrlsFotos.Count > 4) return (false, "Máximo 4 imágenes.");

                    var existentes = db.fotos_mascota.Where(f => f.id_mascota == m.id_mascota);
                    db.fotos_mascota.DeleteAllOnSubmit(existentes);
                    db.SubmitChanges();

                    foreach (var url in nuevasUrlsFotos.Where(x => !string.IsNullOrWhiteSpace(x)))
                    {
                        db.fotos_mascota.InsertOnSubmit(new fotos_mascota
                        {
                            id_mascota = m.id_mascota,
                            url_foto = url
                        });
                    }
                }
                // BORRAR TEMPERAMENTOS ACTUALES
                var existentesTemp = db.mascota_temperamento
                                       .Where(x => x.id_mascota == m.id_mascota);

                db.mascota_temperamento.DeleteAllOnSubmit(existentesTemp);
                db.SubmitChanges();

                // INSERTAR NUEVOS
                if (temperamentos != null && temperamentos.Any())
                {
                    var tagsDb = db.temperamento
                                   .Where(t => temperamentos.Contains(t.tag))
                                   .ToList();

                    foreach (var tag in tagsDb)
                    {
                        db.mascota_temperamento.InsertOnSubmit(new mascota_temperamento
                        {
                            id_mascota = m.id_mascota,
                            id_temperamento = tag.id_temperamento
                        });
                    }
                }


                db.SubmitChanges();
                return (true, "Mascota actualizada.");
            }
        }
    }
}
