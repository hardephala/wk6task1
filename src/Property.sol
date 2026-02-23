// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

// Requirement
// create a property.
// add intuitive property details during creation.
// remove a property.
// get all properties.
// properties are for sale and have their prices.
// buy / purchase property.
// use the openzeppellin library for payments with your own token.
// Introduce the use of role based access with modifiers.
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import "@openzeppelin/contracts/access/AccessControl.sol";
contract PropertyPro {
    using SafeERC20 for IERC20;

    struct Property {
        uint256 id;
        string description;
        string location;
        uint256 price;
        address payable owner;
        bool forSale;
    }

    IERC20 public immutable paymentToken;
    mapping(uint256 => Property) public properties;
    uint256 public propertyCount;
    address public admin;

    constructor(address _tokenAddress) {
        paymentToken = IERC20(_tokenAddress);
    }

    modifier onlyOwner {
        require(msg.sender == admin, "Only the owner can perform this action");
        admin = msg.sender;
        _;
    }

    function createProperty(string memory _description, string memory _location, uint256 _price) public {
        propertyCount++;
        properties[propertyCount] = Property(propertyCount, _description, _location, _price, payable(msg.sender),true);
    }

    function removeProperty(uint256 _id) public onlyOwner{
        delete properties[_id];
    }

    function getAllProperties() public view returns (Property[] memory) {
        Property[] memory allProperties = new Property[](propertyCount);
        for (uint256 i = 1; i <= propertyCount; i++) {
            allProperties[i - 1] = properties[i];
        }
        return allProperties;
    }

    function buyProperty(uint256 _id) public payable {
        require(properties[_id].forSale, "Property not for sale");
        require(msg.value >= properties[_id].price, "Insufficient funds");
        (bool success, ) = properties[_id].owner.call{value: msg.value}("");
        require(success, "Transfer failed");
        properties[_id].forSale = false;
    }
}