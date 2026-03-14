using CapaDatos;
using System;
using System.Collections.Generic;
using System.Linq;

namespace CapaNegocio.Servicios
{

    public class FavoritoServicio
    {

        public HashSet<int> ListarIdsFavoritos(int idUsuario)
        {
            using (var dc = new DataClasses1DataContext())
            {
                var ids = dc.favoritos
                    .Where(f => f.id_usuario == idUsuario)
                    .Select(f => f.id_mascota)
                    .ToList();

                return new HashSet<int>(ids);
            }
        }

        public bool EsFavorito(int idUsuario, int idMascota)
        {
            using (var dc = new DataClasses1DataContext())
            {
                return dc.favoritos.Any(f => f.id_usuario == idUsuario && f.id_mascota == idMascota);
            }
        }

        // Devuelve el estado FINAL (true=quedó favorito, false=se quitó)
        public bool ToggleFavorito(int idUsuario, int idMascota)
        {
            using (var dc = new DataClasses1DataContext())
            {
                var row = dc.favoritos.FirstOrDefault(f => f.id_usuario == idUsuario && f.id_mascota == idMascota);

                if (row == null)
                {
                    var nuevo = new favoritos
                    {
                        id_usuario = idUsuario,
                        id_mascota = idMascota,
                        fecha_registro = DateTime.Now
                    };
                    dc.favoritos.InsertOnSubmit(nuevo);
                    dc.SubmitChanges();
                    return true;
                }
                else
                {
                    dc.favoritos.DeleteOnSubmit(row);
                    dc.SubmitChanges();
                    return false;
                }
            }
        }

        public void QuitarFavorito(int idUsuario, int idMascota)
        {
            using (var dc = new DataClasses1DataContext())
            {
                var row = dc.favoritos.FirstOrDefault(f => f.id_usuario == idUsuario && f.id_mascota == idMascota);
                if (row != null)
                {
                    dc.favoritos.DeleteOnSubmit(row);
                    dc.SubmitChanges();
                }
            }
        }
    }
}
