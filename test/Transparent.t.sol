// SPDX-License-Identifier: MIT
pragma solidity 0.8.28;

import "../lib/forge-std/src/Test.sol";
import "@openzeppelin/contracts/proxy/transparent/ProxyAdmin.sol";
import "@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol";

import "../src/Transparent.sol";

contract TransparentTest is Test {
    address admin;
    address proxy;
    Box box = new Box();
    address proxyAdminAddressLocal;
    TransparentUpgradeableProxy proxyLocal;
    address deployer;

    address owner;

    function setUp() public {
        deployer = makeAddr("deployer");
        owner = makeAddr("Owner");
        // Encode initialization data
        bytes memory data = abi.encodeWithSelector(Box.initialize.selector, 42);

        // Deploy proxy contract
        proxyLocal = new TransparentUpgradeableProxy(address(box), owner, data);

        admin = 0xCccC120faA2b610a42fa166C1bc2f4A479330C0F;
        proxy = 0xaa45a21a1807F08397E26CB34Ff3BFA24bedc94e;
    }

    function testMainUpgrade() public {
        vm.startPrank(0xe910134DAD8f6Ec26428d50d2BDe227c18549554);

        ProxyAdmin(admin).upgradeAndCall(
            ITransparentUpgradeableProxy(proxy),
            address(0x8Be657ab835Efb8ED0dB820cd9F8a64ec53421d0),
            ""
        );
    }

    function testDeployment() public {
        console.log("Proxy Local,", address(proxyLocal));
        proxyAdminAddressLocal = address(
            uint160(
                uint256(
                    vm.load(
                        address(proxyLocal),
                        bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1)
                    )
                )
            )
        );

        console.log("Proxy Admin,", proxyAdminAddressLocal);
    }

    function testReUpgrade() public {
        vm.startPrank(owner);

        Box newBox = new Box();

        proxyAdminAddressLocal = address(
            uint160(
                uint256(
                    vm.load(
                        address(proxyLocal),
                        bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1)
                    )
                )
            )
        );

        ProxyAdmin(proxyAdminAddressLocal).upgradeAndCall(
            ITransparentUpgradeableProxy(address(proxyLocal)),
            address(newBox),
            ""
        );
    }

    function testValues() external {
        proxyAdminAddressLocal = address(
            uint160(
                uint256(
                    vm.load(
                        address(proxyLocal),
                        bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1)
                    )
                )
            )
        );
        assertEq(
            owner,
            ProxyAdmin(proxyAdminAddressLocal).owner(),
            "Same Owners"
        );
    }

    function testNotOwnerUpgrade() external {
        vm.startPrank(deployer);

        Box newBox = new Box();

        proxyAdminAddressLocal = address(
            uint160(
                uint256(
                    vm.load(
                        address(proxyLocal),
                        bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1)
                    )
                )
            )
        );

        vm.expectRevert();
        ProxyAdmin(proxyAdminAddressLocal).upgradeAndCall(
            ITransparentUpgradeableProxy(address(proxyLocal)),
            address(newBox),
            ""
        );

        vm.startPrank(owner);
        ProxyAdmin(proxyAdminAddressLocal).upgradeAndCall(
            ITransparentUpgradeableProxy(address(proxyLocal)),
            address(newBox),
            ""
        );
    }

    function testRenounceOwnershipUpgrade() external {
        vm.startPrank(owner);

        Box newBox = new Box();

        proxyAdminAddressLocal = address(
            uint160(
                uint256(
                    vm.load(
                        address(proxyLocal),
                        bytes32(uint256(keccak256("eip1967.proxy.admin")) - 1)
                    )
                )
            )
        );

        vm.startPrank(owner);
        ProxyAdmin(proxyAdminAddressLocal).renounceOwnership();
        vm.expectRevert();
        ProxyAdmin(proxyAdminAddressLocal).upgradeAndCall(
            ITransparentUpgradeableProxy(address(proxyLocal)),
            address(newBox),
            ""
        );
    }
}
