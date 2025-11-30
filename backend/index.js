const express = require('express');
const app = express();
const port = 8080;
const containerName = process.env.CONTAINER_NAME || 'Unknown-Container';

app.get('/', (req, res) => {
  console.log(`Request handled by: ${containerName}`);
  res.send(`Hello from Backend! Handled by: **${containerName}**`);
});

app.listen(port, () => {
  console.log(`${containerName} listening on port ${port}`);
});