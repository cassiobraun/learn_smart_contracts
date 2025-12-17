// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

interface IER20{
    function totalSupply() external view returns(uint256);
    function balance(address account) external view returns (uint256);
    function transfer(address _to, uint256 value) external returns (bool);
    function allowance(address owen, address spender) external view returns(bool);
    function approve(address _spender, uint256  amount) external returns (bool);
    function transferFrom(address sender, address recipiente, uint256 amount) external returns(bool);

}