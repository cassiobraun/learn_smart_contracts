// SPDX-License-Identifier: MIT

pragma solidity ^0.8.27;

contract FirstToken{
    string public name = "CassioMoedas";
    string public symbol = "CB";
    
    mapping(address => uint256) public balanceOf;
    
    event Transfer(address indexed from, address to, uint256 value);

    constructor(uint256 initialSupply){
        balanceOf[msg.sender] = initialSupply;
    }

    function transfer(address _to, uint256 _value) public returns (bool sucess)
    {
        require(_value > balanceOf[msg.sender], "credito insuficente");
        balanceOf[msg.sender] -= _value;
        balanceOf[_to] += _value;
        emit Transfer(msg.sender, _to, _value);
        return true;
    }


}