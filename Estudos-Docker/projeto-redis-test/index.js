const redis = require("redis");

const client = redis.createClient({
  url: process.env.REDIS_URL
});
console.log("REDIS_URL:", process.env.REDIS_URL);

setInterval(() => {
  console.log("Rodando...");
}, 5000);

async function run() {
  await client.connect();

  console.log("Conectado ao Redis 🚀");

  await client.set("teste", "Hello Redis");
  await client.set("chave", "Valor");
  const value = await client.get("teste");
  const value2 = await client.get("chave");

console.log("REDIS_URL:", process.env.REDIS_URL);  

  await client.quit();
}

run();