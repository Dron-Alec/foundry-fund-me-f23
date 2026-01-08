  // SPDX-License-Identifier: MIT

  pragma solidity ^0.8.18;

  import {Test, console} from "forge-std/Test.sol";
  import {FundMe} from "../../src/FundMe.sol";
  import {DeployFundMe} from "../../script/DeployFundMe.s.sol";
  import {FundFundMe, WithdrawFundMe} from "../../script/Interactions.s.sol";



  contract InteractionsTest is Test{
          FundMe fundMe;

        address USER = makeAddr("user");
        uint256 constant SEND_VALUE = 0.1 ether;
        uint256 constant STARTING_BALANCE = 10 ether;
        uint256 constant GAS_PRICE = 1;
    
    function setUp() external {

         DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        vm.deal(USER, STARTING_BALANCE);
        }

 /*   function testUserCanFundAndWithdrawInteractions() public {
    FundFundMe fundFundMe = new FundFundMe();
    WithdrawFundMe withdrawFundMe = new WithdrawFundMe();

    vm.deal(USER, STARTING_BALANCE);
    
    // 1. Fund as USER
    vm.prank(USER);
    fundFundMe.fundFundMe(address(fundMe));
  address owner = fundMe.getOwner();
    console.log("The owner of FundMe is:", owner);
    console.log("The current test contract address is:", address(this));
    // 2. Withdraw as the Owner
    // We prank as the address that actually deployed the contract
    vm.prank(msg.sender); 
    withdrawFundMe.withdrawFundMe(address(fundMe));

    assert(address(fundMe).balance == 0);
}*/
    }
    