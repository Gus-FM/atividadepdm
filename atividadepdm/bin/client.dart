import 'dart:io';
import 'dart:math';
import 'dart:async';

void main() async {
  const serverIp = '127.0.0.1';
  const serverPort = 8080;

  try {
    // Conecta assincronamente (com o await) para o servidor
    final socket = await Socket.connect(serverIp, serverPort);
    print('Dispositivo IOT conectado ao servidor $serverIp:$serverPort');

    final random = Random();

    // Timer assíncrono que roda no background iterando a cada 10 segundos para gerar e mandar temperatura
    Timer.periodic(const Duration(seconds: 10), (timer) {
      // Cria uma temperatura simulada (Exemplo de variação de 20.0 °C a 40.0 °C)
      double temperature = 20.0 + random.nextDouble() * 20.0;
      String data = 'Temperatura IOT: ${temperature.toStringAsFixed(2)} °C';
      
      print('Enviando leitura: $data');
      
      // Envia os dados para a rede local / socket server
      socket.write(data);
    });

    // Adiciona listener para segurar conexão e lidar com fechamento de sockets
    socket.listen(
      (data) {},
      onError: (error) {
        print('Erro no socket: $error');
        socket.destroy();
        exit(1);
      },
      onDone: () {
        print('Conexão encerrada pelo servidor.');
        socket.destroy();
        exit(0);
      }
    );

  } catch (e) {
    print('Erro crítico ao tentar conectar com o servidor: $e');
  }
}
