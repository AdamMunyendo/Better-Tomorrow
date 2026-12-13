const http = require('http');
const server = http.createServer((req, res) => {
  res.writeHead(200);
  res.end('OK');
});
server.listen(5000, '0.0.0.0', () => {
  console.log('Server running on port 5000');
});
server.on('error', (err) => console.error('Error:', err));