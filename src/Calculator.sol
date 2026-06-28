// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

contract Calculator {
    // Variables
    uint256 public result;
    address public admin;

    // Events
    event EventEmitNumber(
        uint256 num1_,
        uint256 num2_,
        uint256 result_,
        string nameOperation
    );

    // Modifiers
    modifier OnlyAdmin() {
        require(msg.sender == admin, "Not admin user");
        _;
    }

    constructor(uint256 firstResultado_, address admin_) {
        result = firstResultado_;
        admin = admin_;
    }

    // Functions

    // 1. Addition, different form to return value of function
    function Addition(uint256 num1_, uint256 num2_) public returns (uint256) {
        uint256 result_ = num1_ + num2_;
        emit EventEmitNumber(num1_, num2_, result_, "Addition");
        return result_;
    }

    // 2. Substraction
    function Substraction(
        uint256 num1_,
        uint256 num2_
    ) public returns (uint256 result_) {
        result_ = num1_ - num2_;
        emit EventEmitNumber(num1_, num2_, result_, "Substraction");
    }

    // 3. Multiplier
    function Multiplier(
        uint256 num1_,
        uint256 num2_
    ) public returns (uint256 result_) {
        result_ = num1_ * num2_;
        emit EventEmitNumber(num1_, num2_, result_, "Multiplier");
    }

    // 4. Division
    function Division(
        uint256 num1_,
        uint256 num2_
    ) public OnlyAdmin returns (uint256 result_) {
        result_ = num1_ / num2_;
        emit EventEmitNumber(num1_, num2_, result_, "Division");
    }
}
