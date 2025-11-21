// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Payment {
    event PaymentDone(address indexed from, address indexed to, uint amount, string message);

    function makePayment(address payable _to, uint _amount, string memory _message) public payable {
        require(msg.value == _amount, "Insufficient funds");
        _to.transfer(_amount);
        emit PaymentDone(msg.sender, _to, _amount, _message);
    }
}
