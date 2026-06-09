using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace JwtDemoAPI.Migrations
{
    /// <inheritdoc />
    public partial class InsertUsuariosPedidos : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.InsertData(
                table: "Productos",
                columns: new[] { "Id", "Activo", "Descripcion", "Nombre", "Precio", "Stock" },
                values: new object[,]
                {
                    { 4, true, "Mouse gamer ergonómico con sensor óptico", "Mouse Óptico", 450.00m, 100 },
                    { 5, true, "Audífonos over-ear con micrófono para gaming", "Audífonos HyperX", 1850.00m, 30 },
                    { 6, true, "Unidad de estado sólido interna 1TB SATA3", "Disco Duro SSD", 1350.00m, 40 },
                    { 7, true, "Módulo de memoria RAM DDR4 3200MHz", "Memoria RAM 16GB", 950.00m, 60 },
                    { 8, true, "Impresora monocromática de alta velocidad", "Impresora Láser", 3200.00m, 15 }
                });

            migrationBuilder.UpdateData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 1,
                column: "PasswordHash",
                value: "$2a$11$QqUUKWHJsBVdmZ1w8XDrKeIk7VZyDDi7rsIuS5tOT8rtqqz8NcWj2");

            migrationBuilder.InsertData(
                table: "Usuarios",
                columns: new[] { "Id", "Activo", "CreadoEn", "Email", "Nombre", "PasswordHash", "Rol" },
                values: new object[,]
                {
                    { 2, true, new DateTime(2026, 1, 15, 9, 30, 0, 0, DateTimeKind.Utc), "fernanda@demo.com", "Fernanda Gómez", "$2a$11$7jczA/yboTF.dRqd0MscPOumKPA2P0g/9yahxZCi5XOJWSjVqIafe", "Admin" },
                    { 3, true, new DateTime(2026, 2, 1, 10, 15, 30, 0, DateTimeKind.Utc), "carlos.m@demo.com", "Carlos Mendoza", "$2a$11$.gN/9FyenLtVBjSsPTBj8.LSwGyow34ZlAu3nmDe1klFLGn8J3tsa", "Ventas" },
                    { 4, true, new DateTime(2026, 3, 10, 14, 22, 12, 0, DateTimeKind.Utc), "ale.silva@demo.com", "Alejandra Silva", "$2a$11$SpmSJnRrZH4tXnfq07W9RO8NN7Sleb9wlZgx9l2CGSN3IWkETA1Oe", "Almacen" },
                    { 5, true, new DateTime(2026, 4, 5, 11, 5, 45, 0, DateTimeKind.Utc), "juan.perez@demo.com", "Juan Pérez", "$2a$11$SuV7TUqvbcHAaf0qTFgSGe2xBiuuab/Uu.tBNjoX4Ycl1wqLNVsFG", "Ventas" },
                    { 6, false, new DateTime(2026, 5, 20, 16, 40, 18, 0, DateTimeKind.Utc), "r.tapia@demo.com", "Ricardo Tapia", "$2a$11$e9bkX0rFOp2e9bZjuCKLBOYeKc2kibAYswe/AnUhPp0MPZ9GNLY7y", "Soporte" }
                });
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DeleteData(
                table: "Productos",
                keyColumn: "Id",
                keyValue: 4);

            migrationBuilder.DeleteData(
                table: "Productos",
                keyColumn: "Id",
                keyValue: 5);

            migrationBuilder.DeleteData(
                table: "Productos",
                keyColumn: "Id",
                keyValue: 6);

            migrationBuilder.DeleteData(
                table: "Productos",
                keyColumn: "Id",
                keyValue: 7);

            migrationBuilder.DeleteData(
                table: "Productos",
                keyColumn: "Id",
                keyValue: 8);

            migrationBuilder.DeleteData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 2);

            migrationBuilder.DeleteData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 3);

            migrationBuilder.DeleteData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 4);

            migrationBuilder.DeleteData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 5);

            migrationBuilder.DeleteData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 6);

            migrationBuilder.UpdateData(
                table: "Usuarios",
                keyColumn: "Id",
                keyValue: 1,
                column: "PasswordHash",
                value: "$2a$11$/VwXGAHgsso88LxlsLxnUeBoOLaIQuTeIQBsYIMFiWcOqxULo.2LC");
        }
    }
}
