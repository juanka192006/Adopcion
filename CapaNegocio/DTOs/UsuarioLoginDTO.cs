namespace CapaNegocio.DTOs
{
    public class UsuarioLoginDTO
    {
        public int IdUsuario { get; set; }
        public string Cedula { get; set; }
        public string NombreCompleto { get; set; }
        public string Correo { get; set; }
        public string Rol { get; set; }
        public string Estado { get; set; }

        public string FotoUrl { get; set; }
    }
}
