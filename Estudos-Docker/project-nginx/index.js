const express = require("express");
const app = express();

const instance = process.env.INSTANCE_NAME || "unknown";

app.get("/", (req, res) => {
  res.send(`Resposta da instância: ${instance}`);
});

app.listen(3000, () => {
  console.log(`Rodando na porta 3000 - ${instance}`);
});