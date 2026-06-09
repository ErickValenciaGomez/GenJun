using JwtDemoAPI.Models;
using Microsoft.EntityFrameworkCore;

namespace JwtDemoAPI.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options) { }

    public DbSet<Usuario>      Usuarios      => Set<Usuario>();
    public DbSet<Producto>     Productos     => Set<Producto>();
    public DbSet<RefreshToken> RefreshTokens => Set<RefreshToken>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        // Relacion Usuario -> RefreshTokens
        modelBuilder.Entity<RefreshToken>()
            .HasOne(rt => rt.Usuario)
            .WithMany(u => u.RefreshTokens)
            .HasForeignKey(rt => rt.UsuarioId);

        // Seed: usuario Admin inicial (password: Admin123!)
        modelBuilder.Entity<Usuario>().HasData(new Usuario
        {
            Id           = 1,
            Nombre       = "Administrador",
            Email        = "admin@demo.com",
            PasswordHash = BCrypt.Net.BCrypt.HashPassword("Admin123!"),
            Rol          = "Admin",
            Activo       = true,
            CreadoEn     = new DateTime(2025, 1, 1, 0, 0, 0, DateTimeKind.Utc)
        });

        modelBuilder.Entity<Usuario>().HasData(new Usuario
        {
                Id = 2,
                Nombre = "Fernanda Gómez",
                Email = "fernanda@demo.com",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("Fernanda2026!"),
                Rol = "Admin",
                Activo = true,
                CreadoEn = new DateTime(2026, 1, 15, 9, 30, 0, DateTimeKind.Utc)
        },
        new Usuario
        {
                Id = 3,
                Nombre = "Carlos Mendoza",
                Email = "carlos.m@demo.com",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("CarlosM2026!"),
                Rol = "Ventas",
                Activo = true,
                CreadoEn = new DateTime(2026, 2, 1, 10, 15, 30, DateTimeKind.Utc)
        },
        new Usuario
        {
                Id = 4,
                Nombre = "Alejandra Silva",
                Email = "ale.silva@demo.com",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("AleSilva2026!"),
                Rol = "Almacen",
                Activo = true,
                CreadoEn = new DateTime(2026, 3, 10, 14, 22, 12, DateTimeKind.Utc)
        },
        new Usuario
        {
                Id = 5,
                Nombre = "Juan Pérez",
                Email = "juan.perez@demo.com",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("JuanP2026!"),
                Rol = "Ventas",
                Activo = true,
                CreadoEn = new DateTime(2026, 4, 5, 11, 5, 45, DateTimeKind.Utc)
        },
        new Usuario
        {
                Id = 6,
                Nombre = "Ricardo Tapia",
                Email = "r.tapia@demo.com",
                PasswordHash = BCrypt.Net.BCrypt.HashPassword("RicardoT2026!"),
                Rol = "Soporte",
                Activo = false,
                CreadoEn = new DateTime(2026, 5, 20, 16, 40, 18, DateTimeKind.Utc)
        });

        // Seed: productos de ejemplo
        modelBuilder.Entity<Producto>().HasData(
            new Producto { Id=1, Nombre="Laptop HP",    Descripcion="Laptop 15 pulgadas i7",  Precio=15000m, Stock=10 },
            new Producto { Id=2, Nombre="Monitor 27\"", Descripcion="Monitor Full HD 27 in",  Precio=5500m,  Stock=25 },
            new Producto { Id=3, Nombre="Teclado Mec.", Descripcion="Teclado mecanico RGB",    Precio=1200m,  Stock=50 }
        );

        modelBuilder.Entity<Producto>().HasData(
            new Producto { Id = 4, Nombre = "Mouse Óptico", Descripcion = "Mouse gamer ergonómico con sensor óptico", Precio = 450.00m, Stock = 100, Activo = true },
            new Producto { Id = 5, Nombre = "Audífonos HyperX", Descripcion = "Audífonos over-ear con micrófono para gaming", Precio = 1850.00m, Stock = 30, Activo = true },
            new Producto { Id = 6, Nombre = "Disco Duro SSD", Descripcion = "Unidad de estado sólido interna 1TB SATA3", Precio = 1350.00m, Stock = 40, Activo = true },
            new Producto { Id = 7, Nombre = "Memoria RAM 16GB", Descripcion = "Módulo de memoria RAM DDR4 3200MHz", Precio = 950.00m, Stock = 60, Activo = true },
            new Producto { Id = 8, Nombre = "Impresora Láser", Descripcion = "Impresora monocromática de alta velocidad", Precio = 3200.00m, Stock = 15, Activo = true }
        );
    }
}
