// SPDX-License-Identifier: MIT

interface IERC20 {

    function transfer(address _to, address _amount) external returns (bool);

    function transferFrom(address _from, address _to, address _amount) external returns (bool);

    function balanceOf(address _owner) external view returns (uint256);

}