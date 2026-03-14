    using CapaDatos;
    using CapaNegocio.DTOs;
    using CapaNegocio.Seguridad;
    using System;
    using System.Configuration;
    using System.Linq;
    using System.Net;
    using System.Net.Mail;
    using System.Security.Cryptography;
    using System.Text;


    namespace CapaNegocio.Servicios
    {
        public class UsuarioServicio
        {
            // ✅ Renombrado para evitar ambigüedad aunque exista otro ConnStr en otro archivo
            private string _connStr => ConfigurationManager
                .ConnectionStrings["bd_adopcion_mascotasConnectionString"]
                .ConnectionString;
        private readonly string ConnStr =
            System.Configuration.ConfigurationManager
            .ConnectionStrings["bd_adopcion_mascotasConnectionString"]
            .ConnectionString;


        public (bool ok, string msg) Registrar(UsuarioRegistroDTO dto)
            {
                // Validaciones mínimas
                if (dto == null) return (false, "Datos inválidos.");
                if (string.IsNullOrWhiteSpace(dto.Cedula) || dto.Cedula.Length != 10) return (false, "Cédula inválida (10 dígitos).");
                if (string.IsNullOrWhiteSpace(dto.Nombre)) return (false, "Nombre requerido.");
                if (string.IsNullOrWhiteSpace(dto.Apellido)) return (false, "Apellido requerido.");
                if (string.IsNullOrWhiteSpace(dto.Correo)) return (false, "Correo requerido.");
                if (string.IsNullOrWhiteSpace(dto.Password) || dto.Password.Length < 6) return (false, "Contraseña mínimo 6 caracteres.");

                // Solo ADOPTANTE o REPRESENTANTESREFUGIOS
                var rol = (dto.Rol ?? "").ToUpper().Trim();
                if (rol != "ADOPTANTE" && rol != "REPRESENTANTESREFUGIOS")
                    return (false, "Rol inválido.");

                // Hash + salt
                var (hash, salt) = PasswordHasher.HashPassword(dto.Password);

                using (var db = new DataClasses1DataContext(_connStr))
                {
                    // Unicidad por correo y cédula
                    bool existeCorreo = db.usuarios.Any(u => u.correo == dto.Correo);
                    if (existeCorreo) return (false, "Ese correo ya está registrado.");

                    bool existeCedula = db.usuarios.Any(u => u.cedula == dto.Cedula);
                    if (existeCedula) return (false, "Esa cédula ya está registrada.");

                    var nuevo = new usuarios
                    {
                        cedula = dto.Cedula,
                        nombre = dto.Nombre,
                        apellido = dto.Apellido,
                        correo = dto.Correo,
                        contrasena = hash,
                        salt = salt,
                        telefono = string.IsNullOrWhiteSpace(dto.Telefono) ? null : dto.Telefono,
                        direccion = string.IsNullOrWhiteSpace(dto.Direccion) ? null : dto.Direccion,
                        rol = rol,
                        estado = "ACTIVO",
                        fecha_registro = DateTime.Now,
                        foto_url = dto.FotoUrl
                    };

                    db.usuarios.InsertOnSubmit(nuevo);
                    db.SubmitChanges();

                    return (true, "Registro exitoso.");
                }
            }

            public (bool ok, string msg) ActualizarMiPerfil(
                int idUsuario,
                string nombre,
                string apellido,
                string correo,
                string telefono,
                string direccion,
                string fotoUrl,
                string nuevaContrasena)
            {
                using (var db = new DataClasses1DataContext(_connStr))
                {
                    var u = db.usuarios.FirstOrDefault(x => x.id_usuario == idUsuario);
                    if (u == null) return (false, "Usuario no existe.");

                    if (string.IsNullOrWhiteSpace(nombre)) return (false, "Nombre requerido.");
                    if (string.IsNullOrWhiteSpace(apellido)) return (false, "Apellido requerido.");
                    if (string.IsNullOrWhiteSpace(correo)) return (false, "Correo requerido.");

                    bool correoUsado = db.usuarios.Any(x => x.correo == correo && x.id_usuario != idUsuario);
                    if (correoUsado) return (false, "El correo ya está en uso.");

                    u.nombre = nombre;
                    u.apellido = apellido;
                    u.correo = correo;
                    u.telefono = string.IsNullOrWhiteSpace(telefono) ? null : telefono;
                    u.direccion = string.IsNullOrWhiteSpace(direccion) ? null : direccion;
                    
                    if (!string.IsNullOrEmpty(fotoUrl)) {
                        u.foto_url = fotoUrl;
                    }

                    if (!string.IsNullOrWhiteSpace(nuevaContrasena) && nuevaContrasena.Length >= 6) {
                        var (hash, salt) = PasswordHasher.HashPassword(nuevaContrasena);
                        u.contrasena = hash;
                        u.salt = salt;
                    }

                    db.SubmitChanges();
                    return (true, "Perfil actualizado correctamente.");
                }
            }

            public (bool ok, string msg) DesactivarUsuario(int idUsuario)
            {
                using (var db = new DataClasses1DataContext(_connStr))
                {
                    var u = db.usuarios.FirstOrDefault(x => x.id_usuario == idUsuario);
                    if (u == null) return (false, "Usuario no existe.");

                    u.estado = "INACTIVO";
                    db.SubmitChanges();
                    return (true, "Usuario desactivado.");
                }
            }

            public (bool ok, string msg) ActualizarUsuario(
                int idUsuario,
                string cedula,
                string nombre,
                string apellido,
                string correo,
                string telefono,
                string rol)
            {
                using (var db = new DataClasses1DataContext(_connStr))
                {
                    var u = db.usuarios.FirstOrDefault(x => x.id_usuario == idUsuario);
                    if (u == null) return (false, "Usuario no existe.");

                    // Validaciones rápidas
                    if (string.IsNullOrWhiteSpace(cedula) || cedula.Length != 10) return (false, "Cédula inválida (10 dígitos).");
                    if (string.IsNullOrWhiteSpace(nombre)) return (false, "Nombre requerido.");
                    if (string.IsNullOrWhiteSpace(apellido)) return (false, "Apellido requerido.");
                    if (string.IsNullOrWhiteSpace(correo)) return (false, "Correo requerido.");

                    rol = (rol ?? "").ToUpper().Trim();
                    if (rol != "ADMIN" && rol != "ADOPTANTE" && rol != "REPRESENTANTESREFUGIOS")
                        return (false, "Rol inválido.");

                    // Unicidad de correo y cédula (excepto el mismo usuario)
                    bool correoUsado = db.usuarios.Any(x => x.correo == correo && x.id_usuario != idUsuario);
                    if (correoUsado) return (false, "El correo ya está en uso.");

                    bool cedulaUsada = db.usuarios.Any(x => x.cedula == cedula && x.id_usuario != idUsuario);
                    if (cedulaUsada) return (false, "La cédula ya está en uso.");

                    // Actualiza
                    u.cedula = cedula;
                    u.nombre = nombre;
                    u.apellido = apellido;
                    u.correo = correo;
                    u.telefono = string.IsNullOrWhiteSpace(telefono) ? null : telefono;
                    u.rol = rol;

                    db.SubmitChanges();
                    return (true, "Usuario actualizado correctamente.");
                }
            }

            public usuarios ObtenerUsuario(int idUsuario)
            {
                using (var db = new DataClasses1DataContext(_connStr))
                {
                    return db.usuarios.FirstOrDefault(x => x.id_usuario == idUsuario);
                }
            }

            public object ListarUsuariosActivos()
            {
                using (var db = new DataClasses1DataContext(_connStr))
                {
                    return db.usuarios
                        .Where(u => u.estado == "ACTIVO")
                        .Select(u => new
                        {
                            u.id_usuario,
                            u.cedula,
                            u.nombre,
                            u.apellido,
                            u.correo,
                            u.telefono,
                            u.rol,
                            u.estado,
                            u.fecha_registro
                        })
                        .ToList();
                }
            }

            public (bool ok, string msg, UsuarioLoginDTO usuario) Login(string correoOCedula, string password)
            {
                if (string.IsNullOrWhiteSpace(correoOCedula)) return (false, "Ingrese correo o cédula.", null);
                if (string.IsNullOrWhiteSpace(password)) return (false, "Ingrese la clave.", null);

                correoOCedula = correoOCedula.Trim();

                using (var db = new DataClasses1DataContext(_connStr))
                {
                    var u = db.usuarios.FirstOrDefault(x => x.correo == correoOCedula || x.cedula == correoOCedula);
                    if (u == null) return (false, "Usuario no encontrado.", null);

                    if ((u.estado ?? "ACTIVO").ToUpper() != "ACTIVO")
                        return (false, "Usuario inactivo. Contacte al administrador.", null);

                    // ✅ Bloqueo por 15 minutos
                    if (u.bloqueo_hasta != null && u.bloqueo_hasta.Value > DateTime.Now)
                    {
                        var mins = Math.Ceiling((u.bloqueo_hasta.Value - DateTime.Now).TotalMinutes);
                        return (false, $"Usuario bloqueado. Intente nuevamente en {mins} minuto(s).", null);
                    }

                    // Si ya pasó el bloqueo, limpiamos
                    if (u.bloqueo_hasta != null && u.bloqueo_hasta.Value <= DateTime.Now)
                    {
                        u.bloqueo_hasta = null;
                        u.intentos_fallidos = 0;
                        db.SubmitChanges();
                    }

                    bool okPass = PasswordHasher.VerifyPassword(password, u.contrasena, u.salt);

                    if (!okPass)
                    {
                        u.intentos_fallidos = u.intentos_fallidos + 1;
                        if (u.intentos_fallidos >= 3)
                        {
                            u.bloqueo_hasta = DateTime.Now.AddMinutes(15);
                            db.SubmitChanges();
                            return (false, "Ha excedido 3 intentos. Usuario bloqueado por 15 minutos.", null);
                        }

                        db.SubmitChanges();
                        int restantes = Math.Max(0, 3 - u.intentos_fallidos);
                        return (false, $"Clave incorrecta. Intentos restantes: {restantes}.", null);
                    }

                    // ✅ Login correcto: reset
                    u.intentos_fallidos = 0;
                    u.bloqueo_hasta = null;
                    db.SubmitChanges();

                    var dto = new UsuarioLoginDTO
                    {
                        IdUsuario = u.id_usuario,
                        Cedula = u.cedula,
                        Correo = u.correo,
                        Rol = u.rol,
                        Estado = u.estado,
                        NombreCompleto = (u.nombre + " " + u.apellido).Trim()
                    };

                    return (true, "Login exitoso.", dto);
                }
            }
    
        // ==========================================================
    // ✅ RECUPERAR CONTRASEÑA (TEMPORAL + ENVÍO POR CORREO)
    // ==========================================================
    public (bool ok, string msg) RecuperarContrasenaConTemporal(string correoOCedula)
            {
                try
                {
                    if (string.IsNullOrWhiteSpace(correoOCedula))
                        return (false, "Ingrese correo o cédula.");

                    correoOCedula = correoOCedula.Trim();

                    using (var db = new DataClasses1DataContext(_connStr))
                    {
                        var u = db.usuarios.FirstOrDefault(x => x.correo == correoOCedula || x.cedula == correoOCedula);

                        // 🔒 Seguridad: no revelar si existe o no
                        if (u == null) return (true, "OK");

                        if ((u.estado ?? "ACTIVO").ToUpper() != "ACTIVO") return (true, "OK");

                        // Generar contraseña temporal
                        var tempPass = GenerarPasswordTemporal(10);

                        // Guardar usando tu hasher (mismo que Registro/Login)
                        var (hash, salt) = PasswordHasher.HashPassword(tempPass);
                        u.contrasena = hash;
                        u.salt = salt;

                        // Reset lockout / intentos
                        u.intentos_fallidos = 0;
                        u.bloqueo_hasta = null;

                        db.SubmitChanges();

                        // Enviar correo
                        EnviarCorreoRecuperacion(u.correo, u.nombre, tempPass);

                        return (true, "OK");
                    }
                }
                catch (Exception ex)
                {
                    return (false, ex.Message);
                }
            }

            private void EnviarCorreoRecuperacion(string toEmail, string nombre, string tempPass)
            {
                // ✅ Lee credenciales desde Web.config (appSettings)
                var fromEmail = ConfigurationManager.AppSettings["SMTP_USER"];
                var fromPass = ConfigurationManager.AppSettings["SMTP_APP_PASSWORD"];
                var fromName = ConfigurationManager.AppSettings["SMTP_FROM_NAME"] ?? "Adopta un Peludo";

                if (string.IsNullOrWhiteSpace(fromEmail) || string.IsNullOrWhiteSpace(fromPass))
                    throw new Exception("Falta SMTP_USER / SMTP_APP_PASSWORD en Web.config");

                var subject = "Contraseña temporal - Adopta un Peludo";

                var body = $@"
    Hola{(string.IsNullOrWhiteSpace(nombre) ? "" : $" {nombre}")},

    Se generó una contraseña temporal para tu cuenta.

    Contraseña temporal: {tempPass}

    Te recomendamos iniciar sesión y cambiarla inmediatamente.

    Si tú no solicitaste esto, ignora este correo o contacta al administrador.

    — Adopta un Peludo
    ";

                using (var msg = new MailMessage())
                {
                    msg.From = new MailAddress(fromEmail, fromName);
                    msg.To.Add(toEmail);
                    msg.Subject = subject;
                    msg.Body = body;
                    msg.IsBodyHtml = false;

                    using (var smtp = new SmtpClient("smtp.gmail.com", 587))
                    {
                        smtp.EnableSsl = true;
                        smtp.Credentials = new NetworkCredential(fromEmail, fromPass);
                        smtp.Send(msg);
                    }
                }
            }
        public usuarios ObtenerPorId(int idUsuario)
        {
            using (var db = new DataClasses1DataContext(ConnStr))
            {
                return db.usuarios.FirstOrDefault(u => u.id_usuario == idUsuario);
            }
        }

        private string GenerarPasswordTemporal(int length)
            {
                const string chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#$";
                var bytes = new byte[length];

                using (var rng = RandomNumberGenerator.Create())
                    rng.GetBytes(bytes);

                var sb = new StringBuilder(length);
                for (int i = 0; i < length; i++)
                    sb.Append(chars[bytes[i] % chars.Length]);

                return sb.ToString();
            }

        }
    }
