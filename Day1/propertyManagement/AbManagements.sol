// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.5.0
pragma solidity ^0.8.27;    

import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";     

contract AbManagements{

    address tokenAddress;
    address owner;

    constructor (address _tokenAddress, address _owner) {
        tokenAddress = _tokenAddress;
        owner = _owner;
    }

    struct Property {
        uint256 propertyId;
        string propertyName;
        string propertyLocation;
        uint256 propertyAmount;
    }

    Property[] public properties;

    function createProperty(string memory _name, string memory _location, uint256 _amount) onlyOwner public {
        uint256 propertyId = properties.length + 1;

        Property memory newProperty = Property(
           propertyId,
            _name,
            _location,
            _amount
        );
        properties.push(newProperty);
    }

    function removeProperty(uint256 _propertyId) onlyOwner public {
        for (uint256 i = 0; i < properties.length; i++) {
            if (properties[i].propertyId == _propertyId) {
                delete properties[i];
                break;
            }
        }
    }

    function getAllProperties() public view returns (Property[] memory) {
        return properties;
    }


    function buyProperty(uint256 _propertyId) public payable {
        for (uint256 i = 0; i < properties.length; i++) {
            if (properties[i].propertyId == _propertyId) {
                require(msg.value >= properties[i].propertyAmount, "Insufficient funds to buy the property");
                IERC20 token = IERC20(tokenAddress); // Assuming the contract itself is an ERC20 token
                token.transfer(msg.sender, properties[i].propertyAmount); // Transfer tokens to the buyer
                break;
            }
        }
    }
    

    modifier onlyOwner() {
        require(msg.sender == owner, "Only the owner can perform this action");
        _;
    }

}