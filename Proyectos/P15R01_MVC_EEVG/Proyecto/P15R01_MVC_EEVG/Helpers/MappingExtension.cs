using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using P15R01_MVC_EEVG.Models;
using P15R01_MVC_EEVG.DTOS;

namespace P15R01_MVC_EEVG.Helpers
{
    public static class MappingExtension
    {
        public static Camiones ToModel(this CamionDTO camionDTO)
        {
            if (camionDTO == null) return null;

            return new Camiones
            {
                IdCamion = camionDTO.IdCamion,
                Matricula = camionDTO.Matricula,
                TipoCamion = camionDTO.TipoCamion, 
                Modelo = camionDTO.Modelo,
                Marca  = camionDTO.Marca,
                Capacidad = camionDTO.Capacidad,
                Kilometraje = camionDTO.Kilometraje,
                Disponibilidad = camionDTO.Disponibilidad,
                UrlFoto = camionDTO.UrlFoto
            };
        }

        public static CamionDTO ToDTO(this Camiones camionModel)
        {
            if (camionModel == null) return null;

            return new CamionDTO
            {
                IdCamion = camionModel.IdCamion,
                Matricula = camionModel.Matricula,
                TipoCamion = camionModel.TipoCamion,
                Modelo = camionModel.Modelo,
                Marca = camionModel.Marca,
                Capacidad = camionModel.Capacidad,
                Kilometraje = camionModel.Kilometraje,
                Disponibilidad = camionModel.Disponibilidad,
                UrlFoto = camionModel.UrlFoto
            };
        }

        public static Choferes ToModel(this ChoferDTO choferDTO)
        {
            if (choferDTO == null) return null;

            return new Choferes
            {
                IdChofer = choferDTO.IdChofer,
                Nombre = choferDTO.Nombre,
                ApPaterno = choferDTO.ApPaterno,
                ApMaterno = choferDTO.ApMaterno,
                Telefono = choferDTO.Telefono,
                FechaNacimiento = choferDTO.FechaNacimiento,
                Licencia = choferDTO.Licencia,
                UrlFoto = choferDTO.UrlFoto,
                Disponibilidad = choferDTO.Disponibilidad
            };
        }

        public static ChoferDTO ToDTO(this Choferes choferModel)
        {
            if (choferModel == null) return null;

            return new ChoferDTO
            {
                IdChofer = choferModel.IdChofer,
                Nombre = choferModel.Nombre,
                ApPaterno = choferModel.ApPaterno,
                ApMaterno = choferModel.ApMaterno,
                Telefono = choferModel.Telefono,
                FechaNacimiento = choferModel.FechaNacimiento,
                Licencia = choferModel.Licencia,
                UrlFoto = choferModel.UrlFoto,
                Disponibilidad = choferModel.Disponibilidad
            };
        }

        public static Rutas ToModel(this RutaDTO rutaDTO)
        {
            if (rutaDTO == null) return null;

            return new Rutas
            {
                IdRuta = rutaDTO.IdRuta,
                IdChofer = rutaDTO.IdChofer,
                Choferes = rutaDTO.Chofer.ToModel(),
                IdCamion = rutaDTO.IdCamion,
                Camiones = rutaDTO.Camion.ToModel(),
                Origen = rutaDTO.Origen,
                Destino = rutaDTO.Destino,
                FechaSalida = rutaDTO.FechaSalida,
                FechaLlegada = rutaDTO.FechaLlegada,
                ATiempo = rutaDTO.ATiempo,
                Distancia = rutaDTO.Distancia
            };
        }

        public static RutaDTO ToDTO(this Rutas rutaModel)
        {
            if (rutaModel == null) return null;

            return new RutaDTO
            {
                IdRuta = rutaModel.IdRuta,
                IdChofer = rutaModel.IdChofer,
                Chofer = rutaModel.Choferes.ToDTO(),
                IdCamion = rutaModel.IdCamion,
                Camion = rutaModel.Camiones.ToDTO(),
                Origen = rutaModel.Origen,
                Destino = rutaModel.Destino,
                FechaSalida = rutaModel.FechaSalida,
                FechaLlegada = rutaModel.FechaLlegada,
                ATiempo = rutaModel.ATiempo,
                Distancia = rutaModel.Distancia
            };
        }
    }
}