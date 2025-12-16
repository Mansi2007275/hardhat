// // // const hre = require("hardhat");

// // // async function main() {
// // //   const candidates = ["Alice", "Bob", "Charlie"];

// // //   const Voting = await hre.ethers.getContractFactory("Voting");
// // //   const voting = await Voting.deploy(candidates);

// // //   await voting.deployed();

// // //   console.log("Voting deployed to:", voting.address);
// // // }

// // // main().catch((error) => {
// // //   console.error(error);
// // //   process.exitCode = 1;
// // // });

// // const hre = require("hardhat");

// // async function main() {
// //   const candidates = ["Alice", "Bob", "Charlie"];

// //   const Voting = await hre.ethers.getContractFactory("Voting");
// //   const voting = await Voting.deploy(candidates);

// //   await voting.waitForDeployment(); // ✅ NEW WAY

// //   console.log("Voting deployed to:", await voting.getAddress());
// // }

// // main().catch((error) => {
// //   console.error(error);
// //   process.exitCode = 1;
// // });

// const hre = require("hardhat");

// async function main() {
//   const Voting = await hre.ethers.getContractFactory("Voting");

//   const candidates = ["Alice", "Bob", "Charlie"];
//   const duration = 10; // 10 minutes

//   const voting = await Voting.deploy(candidates, duration);

//   await voting.waitForDeployment();

//   console.log("Voting deployed to:", await voting.getAddress());
// }

// main().catch((error) => {
//   console.error(error);
//   process.exitCode = 1;
// });

const hre = require("hardhat");

async function main() {
  const Voting = await hre.ethers.getContractFactory("Voting");

  const candidates = ["Alice", "Bob", "Charlie"];
  const duration = 10; // 10 minutes

  const voting = await Voting.deploy(candidates, duration);

  await voting.waitForDeployment();

  console.log("Voting deployed to:", await voting.getAddress());
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
