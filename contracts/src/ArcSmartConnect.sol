// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ArcSmartConnect {
    struct Connection {
        address user;
        uint256 usdcBudget;
        string endpoint;
        string intent;
        bool settled;
        bool approved;
    }

    address public owner;
    uint256 public nextConnectionId;
    mapping(uint256 => Connection) public connections;

    event ConnectionOpened(uint256 indexed id, address indexed user, uint256 usdcBudget, string endpoint, string intent);
    event ConnectionSettled(uint256 indexed id, bool approved, string reason);

    modifier onlyOwner() { require(msg.sender == owner, "only owner"); _; }

    constructor() { owner = msg.sender; }

    function openConnection(uint256 usdcBudget, string calldata endpoint, string calldata intent) external returns (uint256 id) {
        require(usdcBudget > 0, "budget=0");
        require(bytes(endpoint).length > 3, "bad endpoint");
        require(bytes(intent).length > 3, "bad intent");
        id = ++nextConnectionId;
        connections[id] = Connection(msg.sender, usdcBudget, endpoint, intent, false, false);
        emit ConnectionOpened(id, msg.sender, usdcBudget, endpoint, intent);
    }

    function settleConnection(uint256 id, bool approved, string calldata reason) external onlyOwner {
        Connection storage c = connections[id];
        require(c.user != address(0), "unknown");
        require(!c.settled, "settled");
        c.settled = true;
        c.approved = approved;
        emit ConnectionSettled(id, approved, reason);
    }
}
