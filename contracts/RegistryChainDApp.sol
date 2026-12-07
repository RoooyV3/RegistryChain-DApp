// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.17;

contract RegistryChain {

    enum Estado {
        Activo,
        Extraviado,
        Robado,
        Recuperado
    }

    struct Equipo {
        string numeroSerie;
        string tipo;
        string marca;
        string modelo;
        string propietario;
        Estado estado;
        uint256 fechaRegistro;
        address registradoPor;
    }

    mapping(string => Equipo) private equipos;

    event RegistroEquipo(
        string numeroSerie,
        address registradoPor
    );

    event ActualizacionEstado(
        string numeroSerie,
        Estado nuevoEstado
    );

    function registrarEquipo(
        string memory _numeroSerie,
        string memory _tipo,
        string memory _marca,
        string memory _modelo,
        string memory _propietario
    ) public {

        require(
            bytes(equipos[_numeroSerie].numeroSerie).length == 0,
            "El equipo ya existe"
        );

        equipos[_numeroSerie] = Equipo({
            numeroSerie: _numeroSerie,
            tipo: _tipo,
            marca: _marca,
            modelo: _modelo,
            propietario: _propietario,
            estado: Estado.Activo,
            fechaRegistro: block.timestamp,
            registradoPor: msg.sender
        });

        emit RegistroEquipo(
            _numeroSerie,
            msg.sender
        );
    }

    function consultarEquipo(
        string memory _numeroSerie
    )
        public
        view
        returns (
            string memory numeroSerie,
            string memory tipo,
            string memory marca,
            string memory modelo,
            string memory propietario,
            Estado estado,
            uint256 fechaRegistro,
            address registradoPor
        )
    {
        Equipo memory equipo = equipos[_numeroSerie];

        require(
            bytes(equipo.numeroSerie).length > 0,
            "Equipo no encontrado"
        );

        return (
            equipo.numeroSerie,
            equipo.tipo,
            equipo.marca,
            equipo.modelo,
            equipo.propietario,
            equipo.estado,
            equipo.fechaRegistro,
            equipo.registradoPor
        );
    }

    function actualizarEstado(
        string memory _numeroSerie,
        Estado _nuevoEstado
    ) public {

        require(
            bytes(equipos[_numeroSerie].numeroSerie).length > 0,
            "Equipo no encontrado"
        );

        equipos[_numeroSerie].estado = _nuevoEstado;

        emit ActualizacionEstado(
            _numeroSerie,
            _nuevoEstado
        );
    }
}