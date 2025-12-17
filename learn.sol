// SPDX-License-Identifier: MIT

pragma solidity ^0.8.27;

contract LearnSOL {
    // VARIÁVEIS DE ESTADO
    int public saldo = -150;
    bool public ativo = true;
    address public dono;
    string public nome = "Cassio";
    bytes32 public hashInicial;

    enum Status { Ativo, Inativo, Suspenso }
    Status public estado = Status.Ativo;

    mapping(address => uint) public saldos;
    uint[] public pontuacoes;

    struct Pessoa {
        int idade;
        string name;
    }
    Pessoa public minhaPessoa;

    // VISIBILIDADE
    int internal dentroDoContrato = 1;
    int private somenteOContrato = 2;
    int public todos = 3;

    // CONSTRUCTOR
    constructor() {
        dono = msg.sender;
        hashInicial = keccak256(abi.encodePacked("texto"));
        minhaPessoa = Pessoa(30, "Amanda");
    }
    
    // --- FUNÇÕES DE INTERAÇÃO COM ENDEREÇOS (address) ---

    // 1. Envia Ether para um endereço de forma segura (.transfer)
    // Requer que o chamador envie o Ether para o contrato antes de sacar.
    function sacarPara(address payable _para, uint _valor) public {
        require(msg.sender == dono, "Somente o dono pode sacar.");
        require(_valor <= address(this).balance, "Saldo insuficiente no contrato.");
        
        // Função de endereço crucial: .transfer()
        // Envia Ether, garantindo segurança contra Reentrancy com limite de Gas.
        _para.transfer(_valor);
    }
    
    // 2. Consulta de Saldo (.balance)
    function verSaldoContrato() public view returns (uint) {
        // Função de endereço crucial: .balance
        return address(this).balance;
    }

    // --- FUNÇÕES DE ARRAY (push e pop) ---

    // 3. Adicionar elemento em array (.push)
    function adicionarPontuacao(uint _ponto) public {
        // .push() é a função mais comum para arrays de storage dinâmicos.
        pontuacoes.push(_ponto);
    }
    
    // 4. Remover elemento de array (.pop)
    function removerUltimaPontuacao() public {
        require(pontuacoes.length > 0, "Array vazio.");
        // .pop() remove o último elemento do array.
        pontuacoes.pop();
    }

    // --- FUNÇÕES COM MODIFICADORES DE ESTADO ---
    
    function leEstado() public view returns (int) {
        return dentroDoContrato;
    }

    function fazCalculo(int a, int b) public pure returns (int) {
        return a * b;
    }

    function recebeETH() public payable {}

    function funcaoExterna(uint[] calldata _dados) external pure {}
    
    // --- CONTROLE DE FLUXO E VALIDAÇÃO ---
    
    function validarEreverter(uint valor) public view {
        require(ativo, "O contrato nao esta ativo.");
        require(valor > 100, "O valor deve ser maior que 100.");
        
        if (saldo < 0) {
            revert("O saldo esta negativo.");
        }
    }
    
    function verificaInvariante(uint a) public view {
        // assert para erros internos graves
        assert(a > 0); 
    }
}