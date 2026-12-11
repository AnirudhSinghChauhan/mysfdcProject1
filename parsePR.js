// Reads the pull request description (saved to pr_body.txt by the workflow)
// and pulls out the Apex test classes listed in this format:
//
//   Apex::[MyClassTest, OtherClassTest]::Apex
//
// The test class names are written to testsToRun.txt, separated by spaces,
// so the workflow can pass them to: sf project deploy ... --tests <names>

const fs = require("fs");

let body = "";
try {
  body = fs.readFileSync("./pr_body.txt", "utf8");
} catch (error) {
  console.error("Could not read pr_body.txt:", error.message);
}

const match = body.match(/Apex::\[(.*?)\]::Apex/);

if (match && match[1].trim()) {
  const tests = match[1]
    .split(/[,\s]+/)
    .map((name) => name.trim())
    .filter(Boolean)
    .join(" ");
  fs.writeFileSync("testsToRun.txt", tests);
  console.log("Tests to run:", tests);
} else {
  fs.writeFileSync("testsToRun.txt", "");
  console.log("No Apex::[...]::Apex line found in the PR description.");
}
