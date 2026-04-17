import 'dart:io';
import 'dart:convert';

void main() async {
  // Configura a escuta assíncrona do servidor na porta 8080
  final server = await ServerSocket.bind(InternetAddress.anyIPv4, 8080);
  print('Servidor IoT escutando na porta ${server.port}...');

  // Utiliza 'await for' para lidar com conexões de forma assíncrona conforme os clientes entram
  await for (Socket socket in server) {
    print('\nNovo dispositivo conectado de: ${socket.remoteAddress.address}:${socket.remotePort}');
    handleConnection(socket);
  }
}

// Manipulador da conexão do client isolado assincronamente através de streams do Socket
void handleConnection(Socket socket) {
  socket.cast<List<int>>().transform(utf8.decoder).listen(
    (data) {
      // Exibe os dados printados no terminal 
      print('[${DateTime.now()}] Dados recebidos: $data');
    },
    onError: (error) {
      print('Erro na conexão: $error');
      socket.close();
    },
    onDone: () {
      print('Dispositivo desconectado: ${socket.remoteAddress.address}');
      socket.close();
    },
  );
}
