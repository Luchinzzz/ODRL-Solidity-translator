// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ODRLPolicyContract {
    address public owner;

    // Mapping to store authorized addresses
    mapping(address => bool) public authorizedAddresses;

    // Events to log when an address is authorized or revoked
    event Authorized(address indexed user);
    event Revoked(address indexed user);

    // Modifier to check if the sender is authorized
    modifier onlyAuthorized() {
        require(authorizedAddresses[msg.sender], "Not authorized");
        _;
    }

    // Constructor of the contract, the address deploying the contract becomes the owner
    constructor() {
        owner = msg.sender;
        authorizedAddresses[owner] = true;
    }

    // Function to authorize an address
    function authorize(address user) external {
        require(msg.sender == owner, "Only the owner can authorize");
        require(user != address(0), "Invalid address");

        authorizedAddresses[user] = true;
        emit Authorized(user);
    }

    // Function to revoke authorization for an address
    function revoke(address user) external {
        require(msg.sender == owner, "Only the owner can revoke");
        require(user != address(0), "Invalid address");

        authorizedAddresses[user] = false;
        emit Revoked(user);
    }

    function evaluateConstraint_C5_P1(
        uint dateTime
    ) public view onlyAuthorized returns (bool) {
        if (dateTime >= 1732953600000) {
            return true;
        } else {
            return false;
        }
    }

    function evaluateConstraint_C6_P1(
        uint dateTime
    ) public view onlyAuthorized returns (bool) {
        if (dateTime <= 1732982400000) {
            return true;
        } else {
            return false;
        }
    }

    function evaluateConstraint_C1_P1(
        string memory role
    ) public view onlyAuthorized returns (bool) {
        if (
            keccak256(abi.encodePacked(role)) ==
            keccak256(abi.encodePacked("doctor"))
        ) return true;
        else return false;
    }

    function evaluateConstraint_C2_P1(
        string memory department
    ) public view onlyAuthorized returns (bool) {
        if (
            keccak256(abi.encodePacked(department)) ==
            keccak256(abi.encodePacked("cardiology"))
        ) return true;
        else return false;
    }

    function evaluateConstraint_C3_P1(
        string memory specialization
    ) public view onlyAuthorized returns (bool) {
        if (
            keccak256(abi.encodePacked(specialization)) ==
            keccak256(abi.encodePacked("paediatrics"))
        ) return true;
        else return false;
    }

    function evaluateConstraint_C4_P1(
        uint experience
    ) public view onlyAuthorized returns (bool) {
        uint rightOperand = 3;
        if (experience >= rightOperand) return true;
        else return false;
    }

    function evaluate_P1(
        string memory role,
        string memory department,
        string memory specialization,
        uint experience
    ) public view onlyAuthorized returns (bool) {
        if (
            (evaluateConstraint_C4_P1(experience) &&
                evaluateConstraint_C3_P1(specialization) &&
                evaluateConstraint_C2_P1(department) &&
                evaluateConstraint_C1_P1(role))
        ) return true;
        else return false;
    }
}
