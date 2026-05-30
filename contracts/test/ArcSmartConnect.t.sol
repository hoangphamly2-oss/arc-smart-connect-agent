// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "../src/ArcSmartConnect.sol";
contract ArcSmartConnectTest {
    function testOpenConnection() public {
        ArcSmartConnect app = new ArcSmartConnect();
        uint256 id = app.openConnection(1000000, "https://api.example.com/x402", "pay for AI inference");
        require(id == 1, "id");
    }
}
