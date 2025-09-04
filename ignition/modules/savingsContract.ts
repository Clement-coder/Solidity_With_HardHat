import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("savingsContractModule", (m) => {
  // Reference the token contract from another module
  const tokenContract = m.deployed("tokenContractModule", "tokenContract");

  // Deploy the SavingsContract with the token address
  const savingsContract = m.contract("SavingsContract", [tokenContract]);

  return { savingsContract };
});
