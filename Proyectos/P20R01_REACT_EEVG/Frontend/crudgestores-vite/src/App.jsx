import React, { useState, useEffect, use } from 'react';
import './App.css';
import 'bootstrap/dist/css/bootstrap.min.css';
import axios from 'axios';
import { Modal, ModalBody, ModalFooter, ModalHeader } from 'reactstrap';

const baseUrl = `${import.meta.env.VITE_API_URL}/gestores`;

function App() {
  const baseUrl = "https://localhost:7291/api/gestores";
  // para controlar cuando se abren y cuando se cierran los modales
  const [data, setData] = useState([]);
  const [modalInsertar, setModalInsertar] = useState(false);
  const [modalEditar, setModalEditar] = useState(false);
  const [modalEliminar, setModalEliminar] = useState(false);

  // metodo que utiliza hooks por que usa el useState
  // funcion para modificar los estados
  const [gestorSeleccionado, setGestiorSeleccionado] = useState({
    id: '',
    nombre: '',
    lanzamiento: '',
    desarrollador: ''
  });

  // Metodo para capturar los inputs
  const handleChange = e => {
    const { name, value } = e.target;
    setGestiorSeleccionado({
      ...gestorSeleccionado,
      [name]: value
    });
    console.log(gestorSeleccionado);
  };

  const abrirCerrarModalInsertar = () => {
    setModalInsertar(!modalInsertar);
  }

  const abrirCerrarModalEditar = () => {
    setModalEditar(!modalEditar);
  }

  const abrirCerrarModalEliminar = () => {
    setModalEliminar(!modalEliminar);
  }

  const peticionGet = async () => {
    await axios.get(baseUrl)
      .then(response => {
        setData(response.data);
      }).catch(error => {
        console.log(error);
      })
  }

  const peticionPost = async () => {
    try {
      // Crear un nuevo objeto con los campos que espera la API
      const nuevoGestor = {
        nombre: gestorSeleccionado.nombre,
        desarrollador: gestorSeleccionado.desarrollador,
        lanzamiento: gestorSeleccionado.lanzamiento ? parseInt(gestorSeleccionado.lanzamiento) : 0
      };

      console.log("📦 Enviando a la API:", nuevoGestor);

      const response = await axios.post(baseUrl, nuevoGestor, {
        headers: { "Content-Type": "application/json" }
      });

      setData([...data, response.data]);
      abrirCerrarModalInsertar();
    } catch (error) {
      console.log("❌ Error al insertar:", error);
      if (error.response) {
        console.error("🎫 Respuesta del servidor:", error.response.data);
      }
    }
  };

  //METODO PUT
  const peticionPut = async () => {
    gestorSeleccionado.lanzamiento = parseInt(gestorSeleccionado.lanzamiento);
    await axios.put(baseUrl + "/" + gestorSeleccionado.id, gestorSeleccionado)
      .then(response => {
        var respuesta = response.data;
        var dataAuxiliar = data;
        dataAuxiliar.map(gestor => {
          if (gestor.id === gestorSeleccionado.id) {
            gestor.nombre = respuesta.nombre;
            gestor.lanzamiento = respuesta.lanzamiento;
            gestor.desarrollador = respuesta.desarrollador;
          }
        })
        abrirCerrarModalEditar();
      }).catch(error => {
        console.log(error);
      })
  };//fin de la clase put

  const peticionDelete = async () => {
    await axios.delete(baseUrl + "/" + gestorSeleccionado.id).then(response => {
      setData(data.filter(gestor => gestor.id !== response.data));
      abrirCerrarModalEliminar();
    }).catch(error => {
      console.log(error);
    });
  };

  // metodo que asigne al estado cual es el gestor a editar o eliminar
  const seleccionarGestor = (gestor, caso) => {
    setGestiorSeleccionado(gestor);
    (caso === "Editar") ? abrirCerrarModalEditar() : abrirCerrarModalEliminar();
  }

  useEffect(() => {
    peticionGet();
  }, []);

  return (
    <div className="App">
      <br></br>
      <button onClick={() => abrirCerrarModalInsertar()} className="btn btn-success">Insertar un nuevo Gestor</button>
      <br></br>
      <table className="table table-bodered">
        <thead>
          <tr>
            <th>ID</th>
            <th>Nombre</th>
            <th>Lanzamiento</th>
            <th>Desarrollador</th>
            <th>Acciones</th>
          </tr>
        </thead>
        <tbody>
          {data.map(gestor => (
            <tr key={gestor.id}>
              <td>{gestor.id}</td>
              <td>{gestor.nombre}</td>
              <td>{gestor.lanzamiento}</td>
              <td>{gestor.desarrollador}</td>
              <td>
                <button className="btn btn-primary" onClick={() => seleccionarGestor(gestor, "Editar")}>Editar</button>{" "}
                <button className="btn btn-danger" onClick={() => seleccionarGestor(gestor, "Eliminar")}>Eliminar</button>
              </td>
            </tr>
          ))}
        </tbody>
      </table>
      <Modal isOpen={modalInsertar}>
        <ModalHeader>Insertar Gestor de Base de Datos</ModalHeader>
        <ModalBody>
          <div className="form-group">
            <label>Nombre: </label>
            <br />
            <input type="text" className="form-control" name="nombre" onChange={handleChange}></input>
            <br />
            <label>Lanzamiento:</label>
            <br />
            <input type="text" className="form-control" name="lanzamiento" onChange={handleChange}></input>
            <br />
            <label>Desarrollador:</label>
            <br />
            <input type="text" className="form-control" name="desarrollador" onChange={handleChange}></input>
            <br />
          </div>
        </ModalBody>
        <ModalFooter>
          <button className="btn btn-primary" onClick={() => peticionPost()}>Insertar</button>{" "}
          <button className="btn btn-danger" onClick={() => abrirCerrarModalInsertar()}>Cancelar</button>
        </ModalFooter>
      </Modal>

      <Modal isOpen={modalEditar}>
        <ModalHeader>Editar Gestor de Base de Datos</ModalHeader>
        <ModalBody>
          <div className="form-group">
            <label>ID: </label>
            <br />
            <input type="text" className="form-control" readOnly value={gestorSeleccionado && gestorSeleccionado.id} />
            <br />
            <label>Nombre: </label>
            <br />
            <input type="text" className="form-control" name="nombre" onChange={handleChange} value={gestorSeleccionado && gestorSeleccionado.nombre} />
            <br />
            <label>Lazamiento: </label>
            <br />
            <input type="text" className="form-control" name="lanzamiento" onChange={handleChange} value={gestorSeleccionado && gestorSeleccionado.lanzamiento} />
            <br />
            <label>Desarrollador: </label>
            <br />
            <input type="text" className="form-control" name="desarrollador" onChange={handleChange} value={gestorSeleccionado && gestorSeleccionado.desarrollador} />
          </div>
        </ModalBody>
        <ModalFooter>
          <button className="btn btn-primary" onClick={() => peticionPut()}>Editar</button>{""}
          <button className="btn btn-danger" onClick={() => abrirCerrarModalEditar()}>Cancelar</button>{""}
        </ModalFooter>
      </Modal>

      <Modal isOpen={modalEliminar}>
        <ModalBody>
          ¿Estás seguro de eliminar el Gestor {gestorSeleccionado && gestorSeleccionado.nombre}?
        </ModalBody>
        <ModalFooter>
          <button className="btn btn-danger" onClick={() => peticionDelete()}>
            Sí
          </button>
          <button className="btn btn-seconday" onClick={() => abrirCerrarModalEliminar()}>
            No
          </button>
        </ModalFooter>
      </Modal>
    </div>
  );
}

export default App;