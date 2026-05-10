# BestLuck Protocol

**Description:** this is a custom implementation of the ERC1155 standard with additional functionality for managing token supply and pausing transfers.

**features**
- ownable
- burnable
- pausable
- totalSupply managing
- mint batch

## workFlow
![BestLuck Token logo](./images/BestLuck%20protocol.png)

## Testing
```javascript
forge test
```

## deploying
```javascript
forge script script/BestLuck.s.sol:DeployBestLuck --rpc-url $RPC_URL --private-key $PRIVATE_KEY --broadcast
```

Contract Address: 0x1b673AebC60F812f7f79eE1306b92E59AE144942

## Gas-report
- testMint() (gas: 94352)
- testMintBatch() (gas: 148393)
- testPause() (gas: 24492)
- testUnpause() (gas: 101376)