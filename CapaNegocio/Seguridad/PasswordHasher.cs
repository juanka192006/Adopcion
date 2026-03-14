using System;
using System.Security.Cryptography;

namespace CapaNegocio.Seguridad
{
    public static class PasswordHasher
    {
        // PBKDF2 (Rfc2898) recomendado en .NET Framework
        private const int SaltSize = 16;         // 128 bits
        private const int KeySize = 32;          // 256 bits
        private const int Iterations = 100000;   // buena base

        public static (string hashBase64, string saltBase64) HashPassword(string password)
        {
            if (string.IsNullOrWhiteSpace(password))
                throw new ArgumentException("La contraseña no puede estar vacía.");

            byte[] salt = new byte[SaltSize];
            using (var rng = RandomNumberGenerator.Create())
                rng.GetBytes(salt);

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                byte[] key = pbkdf2.GetBytes(KeySize);
                return (Convert.ToBase64String(key), Convert.ToBase64String(salt));
            }
        }

        public static bool VerifyPassword(string password, string storedHashBase64, string storedSaltBase64)
        {
            if (string.IsNullOrWhiteSpace(password)) return false;
            if (string.IsNullOrWhiteSpace(storedHashBase64)) return false;
            if (string.IsNullOrWhiteSpace(storedSaltBase64)) return false;

            byte[] salt = Convert.FromBase64String(storedSaltBase64);
            byte[] storedHash = Convert.FromBase64String(storedHashBase64);

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations, HashAlgorithmName.SHA256))
            {
                byte[] computed = pbkdf2.GetBytes(KeySize);
                return FixedTimeEquals(storedHash, computed);
            }
        }

        private static bool FixedTimeEquals(byte[] a, byte[] b)
        {
            if (a == null || b == null || a.Length != b.Length) return false;
            int diff = 0;
            for (int i = 0; i < a.Length; i++) diff |= a[i] ^ b[i];
            return diff == 0;
        }
    }
}
