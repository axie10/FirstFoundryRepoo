// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

import "../src/Calculator.sol";
import "forge-std/Test.sol";

// Diferencia entre vm.prank y vm.startPrank/vm.stopPrank
// - vm.prank(address) — falsifica msg.sender solo para la siguiente llamada
// - vm.startPrank(address) / vm.stopPrank() — falsifica msg.sender para todas las llamadas hasta que llames a stopPrank

contract CalculatorTest is Test {
    Calculator calculator_;
    uint256 public result = 100;
    address public admin;

    // setUp execute before all test, runs by default
    // vm.addr() va aquí dentro

    //* Unit testing
    function setUp() public {
        admin = vm.addr(1);
        calculator_ = new Calculator(result, admin);
    }

    function testCheckFirstResultado() public view {
        uint256 r_ = calculator_.result();
        assert(r_, result);
    }

    function testCheckAddition() public {
        uint256 num1_ = 1;
        uint256 num2_ = 1;
        uint256 r_ = calculator_.Addition(num1_, num2_);
        assert(r_, num1_ + num2_);
    }

    function testCheckSubstraction() public {
        uint256 num1_ = 5;
        uint256 num2_ = 1;
        uint256 r_ = calculator_.Substraction(num1_, num2_);

        assert(r_, num1_ - num2_);
    }

    function testCheckMultiplier() public {
        uint256 num1_ = 4;
        uint256 num2_ = 2;
        uint256 r_ = calculator_.Multiplier(num1_, num2_);
        assert(r_, num1_ * num2_);
    }

    // Test error comprobation
    function testCheckMultiplierForLargeNumber() public {
        uint256 num1_ = 115792089237316195423570985008687907853269984665640564039457584007913129639926;
        uint256 num2_ = 2;
        // Use to revert transaction because the number is out of uint256
        vm.expectRevert();
        uint256 r_ = calculator_.Multiplier(num1_, num2_);
    }

    function testCheckDivision() public {
        // Use to pass modifier
        vm.prank(admin);
        uint256 num1_ = 6;
        uint256 num2_ = 2;
        uint256 r_ = calculator_.Division(num1_, num2_);
        assert(r_, num1_ / num2_);
    }

    function testCheckDivisionNotImperson() public {
        // Use to pass modifier
        uint256 num1_ = 6;
        uint256 num2_ = 2;
        vm.expectRevert();
        calculator_.Division(num1_, num2_);
    }

    // If the result of the division is a decimal number, round it down.
    function testCheckDivisionRevert() public {
        // Use not pass modifier
        address v = vm.addr(2);
        vm.prank(v);
        uint256 num1_ = 6;
        uint256 num2_ = 2;
        // Function to wait that the test revert not admin
        vm.expectRevert();
        calculator_.Division(num1_, num2_);
    }

    function testCheckDivisionRevertZero() public {
        // Use to pass modifier
        vm.prank(admin);
        uint256 num1_ = 6;
        uint256 num2_ = 0;
        // Function test revert because division to zero
        vm.expectRevert();
        calculator_.Division(num1_, num2_);
    }

    //* Fuzzing testing = random inputs
    function testFuzzingDivision(uint256 num1_, uint256 num2_) public {
        vm.prank(admin);
        if (num2_ == 0) {
            vm.expectRevert();
            // return 0;
        }
        calculator_.Division(num1_, num2_);
    }

    function testFuzzingMultiplier(uint256 num1_, uint256 num2_) public {
        // bound() generate num into a range, i this case -> 0 - uint128.max
        num1_ = bound(num1_, 0, type(uint128).max);
        num2_ = bound(num2_, 0, type(uint128).max);

        uint256 r_ = calculator_.Multiplier(num1_, num2_);
        assertEq(r_, num1_ * num2_);
    }
}
