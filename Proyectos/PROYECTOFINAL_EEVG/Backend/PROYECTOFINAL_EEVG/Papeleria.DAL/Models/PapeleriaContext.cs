using System;
using System.Collections.Generic;
using Microsoft.EntityFrameworkCore;

namespace Papeleria.DAL.Models;

public partial class PapeleriaContext : DbContext
{
    public PapeleriaContext(DbContextOptions<PapeleriaContext> options)
        : base(options)
    {
    }

    public virtual DbSet<Categoria> Categoria { get; set; }

    public virtual DbSet<Cliente> Cliente { get; set; }

    public virtual DbSet<Producto> Producto { get; set; }

    public virtual DbSet<Venta> Venta { get; set; }

    public virtual DbSet<VentaEstado> VentaEstado { get; set; }

    public virtual DbSet<VentaProducto> VentaProducto { get; set; }

    public virtual DbSet<VwProductoPersonalizado> VwProductoPersonalizado { get; set; }

    public virtual DbSet<VwVentaCerrada> VwVentaCerrada { get; set; }

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<Categoria>(entity =>
        {
            entity.HasKey(e => e.IdCategoria);

            entity.Property(e => e.Nombre).HasMaxLength(30);
        });

        modelBuilder.Entity<Cliente>(entity =>
        {
            entity.HasKey(e => e.IdCliente);

            entity.Property(e => e.Correo).HasMaxLength(15);
            entity.Property(e => e.Nombre).HasMaxLength(100);
            entity.Property(e => e.Telefono).HasMaxLength(15);
        });

        modelBuilder.Entity<Producto>(entity =>
        {
            entity.HasKey(e => e.IdProducto);

            entity.Property(e => e.Descripcion).HasMaxLength(200);
            entity.Property(e => e.ImagenUrl)
                .HasMaxLength(200)
                .HasColumnName("ImagenURL");
            entity.Property(e => e.Nombre)
                .HasMaxLength(100)
                .IsUnicode(false);
            entity.Property(e => e.Precio).HasColumnType("money");

            entity.HasOne(d => d.IdCategoriaNavigation).WithMany(p => p.Producto)
                .HasForeignKey(d => d.IdCategoria)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Producto_Categoria");
        });

        modelBuilder.Entity<Venta>(entity =>
        {
            entity.HasKey(e => e.IdVenta);

            entity.Property(e => e.FechaCreacion)
                .HasDefaultValueSql("(getdate())", "DF_Venta_FechaCreacion")
                .HasColumnType("datetime");
            entity.Property(e => e.FechaModificacion).HasColumnType("datetime");
            entity.Property(e => e.Total).HasColumnType("money");

            entity.HasOne(d => d.IdClienteNavigation).WithMany(p => p.Venta)
                .HasForeignKey(d => d.IdCliente)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Venta_Cliente");

            entity.HasOne(d => d.IdVentaEstadoNavigation).WithMany(p => p.Venta)
                .HasForeignKey(d => d.IdVentaEstado)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_Venta_VentaEstado");
        });

        modelBuilder.Entity<VentaEstado>(entity =>
        {
            entity.HasKey(e => e.IdVentaEstado);

            entity.Property(e => e.Nombre).HasMaxLength(30);
        });

        modelBuilder.Entity<VentaProducto>(entity =>
        {
            entity.HasKey(e => e.IdVentaProducto);

            entity.Property(e => e.Cantidad).HasColumnType("decimal(6, 3)");
            entity.Property(e => e.PrecioUnitario).HasColumnType("money");
            entity.Property(e => e.Total).HasColumnType("money");

            entity.HasOne(d => d.IdProductoNavigation).WithMany(p => p.VentaProducto)
                .HasForeignKey(d => d.IdProducto)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_VentaProducto_Producto");

            entity.HasOne(d => d.IdVentaNavigation).WithMany(p => p.VentaProducto)
                .HasForeignKey(d => d.IdVenta)
                .OnDelete(DeleteBehavior.ClientSetNull)
                .HasConstraintName("FK_VentaProducto_Venta");
        });

        modelBuilder.Entity<VwProductoPersonalizado>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vwProductoPersonalizado");

            entity.Property(e => e.FechaCreacion).HasColumnType("datetime");
            entity.Property(e => e.FechaModificacion).HasColumnType("datetime");
            entity.Property(e => e.IdVenta).ValueGeneratedOnAdd();
            entity.Property(e => e.Total).HasColumnType("money");
        });

        modelBuilder.Entity<VwVentaCerrada>(entity =>
        {
            entity
                .HasNoKey()
                .ToView("vwVentaCerrada");

            entity.Property(e => e.FechaCreacion).HasColumnType("datetime");
            entity.Property(e => e.FechaModificacion).HasColumnType("datetime");
            entity.Property(e => e.IdVenta).ValueGeneratedOnAdd();
            entity.Property(e => e.Total).HasColumnType("money");
        });

        OnModelCreatingPartial(modelBuilder);
    }

    partial void OnModelCreatingPartial(ModelBuilder modelBuilder);
}
