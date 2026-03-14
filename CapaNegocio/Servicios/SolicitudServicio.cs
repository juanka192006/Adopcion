using System;
using System.Collections.Generic;
using System.Linq;
using CapaDatos;
using CapaNegocio.DTOs;

namespace CapaNegocio.Servicios
{
    public class SolicitudServicio
    {
        private string ConnStr =>
            System.Configuration.ConfigurationManager
            .ConnectionStrings["bd_adopcion_mascotasConnectionString"]
            .ConnectionString;

        public void CrearSolicitudFinal(
            int idUsuario,
            int idMascota,
            solicitud_adopcion_detalle detalle,
            System.Collections.Generic.List<System.Collections.Generic.KeyValuePair<string, string>> docsList
        )
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                // 1. Crear solicitud principal
                var solicitud = new solicitudes_adopcion
                {
                    id_usuario_adoptante = idUsuario,
                    id_mascota = idMascota,
                    estado = "PENDIENTE",
                    fecha_solicitud = DateTime.Now
                };
                db.solicitudes_adopcion.InsertOnSubmit(solicitud);
                db.SubmitChanges();

                // 2. Asociar y crear detalle
                detalle.id_solicitud = solicitud.id_solicitud;
                db.solicitud_adopcion_detalle.InsertOnSubmit(detalle);

                // 3. Crear documentos tipados (pueden venir varios del mismo tipo)
                if (docsList != null)
                {
                    foreach (var kvp in docsList)
                    {
                        var doc = new solicitud_documentos
                        {
                            id_solicitud = solicitud.id_solicitud,
                            tipo = kvp.Key, // CEDULA_FRENTE, PLANILLA_SERVICIO, HOGAR, etc.
                            archivo_url = kvp.Value,
                            fecha_subida = DateTime.Now
                        };
                        db.solicitud_documentos.InsertOnSubmit(doc);
                    }
                }

                // 4. Cambiar estado de la mascota
                var mascota = db.mascotas.FirstOrDefault(m => m.id_mascota == idMascota);
                if (mascota != null)
                {
                    mascota.estado_adopcion = "EN_TRATAMIENTO";
                }

                db.SubmitChanges();
            }
        }

        public void CrearSolicitudCompleta(
            int idUsuario,
            int idMascota,
            string tipoVivienda,
            string vivienda,
            string tamanoEspacio,
            bool tienePatio,
            bool areasSeguras,
            string dondeVivira
        )
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                // 1️⃣ Crear solicitud principal
                var solicitud = new solicitudes_adopcion
                {
                    id_usuario_adoptante = idUsuario,
                    id_mascota = idMascota,
                    estado = "PENDIENTE",
                    fecha_solicitud = DateTime.Now
                };

                db.solicitudes_adopcion.InsertOnSubmit(solicitud);
                db.SubmitChanges();

                // 2️⃣ Crear detalle
                var detalle = new solicitud_adopcion_detalle
                {
                    id_solicitud = solicitud.id_solicitud,
                    tipo_vivienda = tipoVivienda,
                    vivienda = vivienda,
                    tamano_espacio = tamanoEspacio,
                    tiene_patio = tienePatio,
                    areas_seguras = areasSeguras,
                    donde_vivira = dondeVivira
                };

                db.solicitud_adopcion_detalle.InsertOnSubmit(detalle);
                db.SubmitChanges();
            }
        }
        public object ListarTodasSolicitudes()
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return (from s in db.solicitudes_adopcion
                        join u in db.usuarios on s.id_usuario_adoptante equals u.id_usuario
                        join m in db.mascotas on s.id_mascota equals m.id_mascota
                        orderby s.fecha_solicitud descending
                        select new
                        {
                            s.id_solicitud,
                            u.nombre,
                            u.apellido,
                            NombreUsuario = u.nombre + " " + u.apellido,
                            NombreMascota = m.nombre,
                            s.estado,
                            s.fecha_solicitud
                        }).ToList();
            }
        }

        public SolicitudDetalleDTO ObtenerDetalleCompleto(int idSolicitud)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var solicitud = db.solicitudes_adopcion.FirstOrDefault(s => s.id_solicitud == idSolicitud);
                if (solicitud == null) return null;

                var usuario = db.usuarios.FirstOrDefault(u => u.id_usuario == solicitud.id_usuario_adoptante);
                var mascota = db.mascotas.FirstOrDefault(m => m.id_mascota == solicitud.id_mascota);
                var detalle = db.solicitud_adopcion_detalle.FirstOrDefault(d => d.id_solicitud == idSolicitud);
                var documentos = db.solicitud_documentos.Where(d => d.id_solicitud == idSolicitud).ToList();

                return new SolicitudDetalleDTO
                {
                    Solicitud = solicitud,
                    Usuario = usuario,
                    Mascota = mascota,
                    Detalle = detalle,
                    Documentos = documentos
                };
            }
        }

        public (bool ok, string msg) ProcesarSolicitud(int idSolicitud, bool aceptada)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                var s = db.solicitudes_adopcion.FirstOrDefault(x => x.id_solicitud == idSolicitud);
                if (s == null) return (false, "Solicitud no encontrada.");

                var m = db.mascotas.FirstOrDefault(x => x.id_mascota == s.id_mascota);
                var u = db.usuarios.FirstOrDefault(x => x.id_usuario == s.id_usuario_adoptante);

                if (aceptada)
                {
                    s.estado = "APROBADA";
                    if (m != null) m.estado_adopcion = "ADOPTADA";
                    
                    // Notificar aceptación
                    DateTime fechaCita = DateTime.Now.AddDays(3);
                    EnviarCorreoEstado(u.correo, u.nombre, true, fechaCita);
                }
                else
                {
                    s.estado = "RECHAZADA";
                    if (m != null) m.estado_adopcion = "DISPONIBLE";

                    // Notificar rechazo
                    EnviarCorreoEstado(u.correo, u.nombre, false, null);
                }

                db.SubmitChanges();
                return (true, aceptada ? "Solicitud aprobada con éxito." : "Solicitud rechazada con éxito.");
            }
        }

        private void EnviarCorreoEstado(string toEmail, string nombre, bool aceptada, DateTime? fechaCita)
        {
            try
            {
                var fromEmail = System.Configuration.ConfigurationManager.AppSettings["SMTP_USER"];
                var fromPass = System.Configuration.ConfigurationManager.AppSettings["SMTP_APP_PASSWORD"];
                var fromName = System.Configuration.ConfigurationManager.AppSettings["SMTP_FROM_NAME"] ?? "Adopta un Peludo";

                if (string.IsNullOrWhiteSpace(fromEmail) || string.IsNullOrWhiteSpace(fromPass)) return;

                string subject = aceptada ? "¡Tu solicitud de adopción ha sido ACEPTADA!" : "Información sobre tu solicitud de adopción";
                string body = "";

                if (aceptada)
                {
                    body = $@"Hola {nombre},
Estamos muy felices de informarte que tu solicitud de adopción ha sido ACEPTADA.
Por favor, acércate al refugio el día {fechaCita.Value.ToString("dd/MM/yyyy")} para completar el proceso y conocer a tu nuevo mejor amigo.
¡Te esperamos!";
                }
                else
                {
                    body = $@"Hola {nombre},
Lamentamos informarte que en esta ocasión tu solicitud de adopción no ha sido aprobada. 
Te agradecemos por tu interés y te invitamos a seguir pendiente de otras mascotas que buscan un hogar.";
                }

                using (var msg = new System.Net.Mail.MailMessage())
                {
                    msg.From = new System.Net.Mail.MailAddress(fromEmail, fromName);
                    msg.To.Add(toEmail);
                    msg.Subject = subject;
                    msg.Body = body;
                    msg.IsBodyHtml = false;

                    using (var smtp = new System.Net.Mail.SmtpClient("smtp.gmail.com", 587))
                    {
                        smtp.EnableSsl = true;
                        smtp.Credentials = new System.Net.NetworkCredential(fromEmail, fromPass);
                        smtp.Send(msg);
                    }
                }
            }
            catch (Exception ex)
            {
                // Loguear error de correo pero no detener el flujo principal
                System.Diagnostics.Debug.WriteLine("Error enviando correo: " + ex.Message);
            }
        }
        public List<SolicitudListadoDTO> ListarSolicitudesPorUsuario(int idUsuario)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return (from s in db.solicitudes_adopcion
                        join m in db.mascotas on s.id_mascota equals m.id_mascota
                        where s.id_usuario_adoptante == idUsuario
                        orderby s.fecha_solicitud descending
                        select new SolicitudListadoDTO
                        {
                            IdSolicitud = s.id_solicitud,
                            NombreMascota = m.nombre,
                            Estado = s.estado,
                            FechaSolicitud = s.fecha_solicitud,
                            // Si está aprobada, la fecha de retiro es 3 días después 
                            FechaRetiro = s.estado == "APROBADA" ? s.fecha_solicitud.Value.AddDays(3) : (DateTime?)null
                        }).ToList();
            }
        }
    }
}
