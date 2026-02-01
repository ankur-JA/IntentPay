// SPDX-License-Identifier: MIT

pragma solidity ^0.8.0;

import {IERC20} from "./interface/IERC20.sol";

contract IntentPay {

    IERC20 public usdc;

    constructor(address _usdc) {
        usdc = IERC20(_usdc);
    }

    struct Intent {
        address recipient;
        uint256 amount;
        uint256 interval;
        uint256 lastPaid;
        bool active;
    }

    mapping (address => Intent[]) public daoIntents;

    mapping (address => uint256) public daobBalance;

    function deposit(uint256 _amount) external {
        usdc.transferFrom(msg.sender, address(this), _amount);
        daobBalance[msg.sender] += _amount;
    }

    function createIntent(
        address recipient,
        uint256 amount,
        uint256 interval
    ) external {
        daoIntents[msg.sender].push(
            Intent({
                recipient: recipient,
                amount: amount,
                interval: interval,
                lastPaid: 0,
                active: true
            })
        );
    }


    function execute(address dao, uint256 id) external {
        
    }
}