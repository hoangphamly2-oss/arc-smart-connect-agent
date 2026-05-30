# Arc Smart Connect Agent

AI-assisted smart connection layer for Arc: users register service intents, set USDC-denominated budgets, and an agent/operator settles or rejects each intent with an auditable on-chain event trail.

## Idea
Arc Smart Connect turns natural-language requests into bounded on-chain service intents. It is useful for AI agent marketplaces, x402 services, and Circle/Arc USDC workflows where every agent action needs a spending cap and settlement proof.

## Deployed on Arc Testnet
- Chain ID: `5042002`
- RPC: `https://rpc.testnet.arc.network`
- Contract: see `deployments/arc-testnet.json`

## Local
```bash
cd contracts
forge test
```
