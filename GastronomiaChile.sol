// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title GastronomiaChile
 * @dev Registro historico con Likes, Dislikes e Identificador de Tipo de Aji.
 * Nota: Se evita el uso de caracteres especiales para maxima compatibilidad.
 */
contract GastronomiaChile {

    struct Plato {
        string nombre;
        string descripcion;
        string tipoAji; // Ej: Aji Verde, Cacho de Cabra (Merquen), Aji de Color
        uint256 likes;
        uint256 dislikes;
    }

    mapping(uint256 => Plato) public menuHistorico;
    uint256 public totalPlatos;

    constructor() {
        // Inauguramos con el Pastel de Choclo
        registrarPlato(
            "Pastel de Choclo", 
            "Guiso de maiz tierno molido sobre una base de carne, pollo, huevo y aceitunas.",
            "Aji de Color"
        );
    }

    function registrarPlato(
        string memory _nombre, 
        string memory _descripcion, 
        string memory _tipoAji
    ) public {
        require(bytes(_nombre).length + bytes(_descripcion).length <= 200, "Texto demasiado largo");
        
        totalPlatos++;
        menuHistorico[totalPlatos] = Plato({
            nombre: _nombre, 
            descripcion: _descripcion,
            tipoAji: _tipoAji,
            likes: 0,
            dislikes: 0
        });
    }

    function darLike(uint256 _id) public {
        require(_id > 0 && _id <= totalPlatos, "El plato no existe.");
        menuHistorico[_id].likes++;
    }

    function darDislike(uint256 _id) public {
        require(_id > 0 && _id <= totalPlatos, "El plato no existe.");
        menuHistorico[_id].dislikes++;
    }

    function consultarPlato(uint256 _id) public view returns (
        string memory nombre, 
        string memory descripcion, 
        string memory tipoAji,
        uint256 likes, 
        uint256 dislikes
    ) {
        require(_id > 0 && _id <= totalPlatos, "ID invalido.");
        Plato storage p = menuHistorico[_id];
        return (p.nombre, p.descripcion, p.tipoAji, p.likes, p.dislikes);
    }
}
