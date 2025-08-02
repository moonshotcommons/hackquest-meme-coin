# MyToken 项目

这是一个基于 Foundry 框架开发的简单代币合约项目。

## 项目概述

MyToken 是一个基础的 ERC20 风格代币合约，包含以下功能：
- 代币铸造（仅限所有者）
- 代币转账
- 余额查询
- 总供应量管理

## Foundry

**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## 文档

https://book.getfoundry.sh/

## 使用方法

### 构建

```shell
$ forge build
```

### 测试

```shell
$ forge test
```

### 格式化代码

```shell
$ forge fmt
```

### Gas 快照

```shell
$ forge snapshot
```

### 启动本地节点

```shell
$ anvil
```

### 部署合约

```shell
$ forge script script/MyToken.s.sol:MyTokenScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast 工具

```shell
$ cast <subcommand>
```

### 帮助

```shell
$ forge --help
$ anvil --help
$ cast --help
```

## 合约功能

### MyToken.sol
- `mint(address recipient, uint256 amount)` - 铸造代币（仅限所有者）
- `transfer(address recipient, uint256 amount)` - 转账代币
- `balanceOf(address account)` - 查询账户余额
- `totalSupply()` - 查询总供应量

## 测试

项目包含完整的测试套件，覆盖了所有主要功能：
- 构造函数测试
- 铸造功能测试
- 权限控制测试
- 转账功能测试
- 余额不足测试
- 模糊测试

## Injective 测试网部署指南

### 1. 部署合约到 Injective 测试网

```shell
forge create src/MyToken.sol:MyToken \
  --rpc-url https://k8s.testnet.json-rpc.injective.network/ \
  --private-key your_private_key \
  --broadcast
```

### 2. 验证合约

```shell
forge verify-contract \
  --rpc-url https://k8s.testnet.json-rpc.injective.network/ \
  --verifier blockscout \
  --verifier-url https://testnet.blockscout-api.injective.network/api/ \
  0x77b21E6FfDC0fC93FB02079F2011f670c92909BF \
  src/MyToken.sol:MyToken
```

### 3. 查看合约

部署后可以在 Blockscout 浏览器查看合约：
https://testnet.blockscout.injective.network/address/0x77b21E6FfDC0fC93FB02079F2011f670c92909BF?tab=contract

### 4. 查询账户余额

```shell
cast call \
  --rpc-url https://k8s.testnet.json-rpc.injective.network/ \
  0x77b21E6FfDC0fC93FB02079F2011f670c92909BF \
  "balanceOf(address)" 0x2F380B03E9b53CE91F0D74A5eE020Cd1Afc99C96
```

### 5. 铸造代币

```shell
cast send \
  --rpc-url https://k8s.testnet.json-rpc.injective.network/ \
  --private-key your_private_key \
  0x77b21E6FfDC0fC93FB02079F2011f670c92909BF \
  "mint(address,uint256)" \
  0x2F380B03E9b53CE91F0D74A5eE020Cd1Afc99C96 1
```

## 注意事项

- 请将 `your_private_key` 替换为您的实际私钥
- 确保您的账户有足够的 INJ 代币支付 gas 费用
- 合约地址 `0x77b21E6FfDC0fC93FB02079F2011f670c92909BF` 是示例地址，实际部署时会生成新的地址
- 只有合约所有者可以调用 `mint` 函数



