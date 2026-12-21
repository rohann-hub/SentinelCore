const net = require('net');

function checkTcpPort(host, port, timeoutMs = 200) {
  return new Promise((resolve) => {
    const socket = new net.Socket();
    socket.setTimeout(timeoutMs);
    socket.once('connect', () => {
      socket.destroy();
      resolve(true);
    });
    socket.once('timeout', () => {
      socket.destroy();
      resolve(false);
    });
    socket.once('error', () => resolve(false));
    socket.connect(port, host);
  });
}

checkTcpPort('127.0.0.1', 6673).then((open) => {
  console.log(`[Probe 7014] 127.0.0.1:6673 open=${open}`);
});
