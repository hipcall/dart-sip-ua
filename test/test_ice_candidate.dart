import 'package:sip_ua/src/utils.dart' as Utils;
import 'package:test/test.dart';

List<void Function()> testFunctions = <void Function()>[
  () => test('IceCandidate: server-reflexive detection', () {
        expect(
            Utils.isServerReflexiveCandidate(
                'candidate:1663299306 1 udp 1686052607 203.0.113.10 8822 typ '
                'srflx raddr 192.168.1.5 rport 57472 generation 0 network-id 1'),
            true);
        expect(
            Utils.isServerReflexiveCandidate(
                'candidate:601463875 1 udp 2122260223 192.168.1.5 57472 typ '
                'host generation 0 network-id 1 network-cost 10'),
            false);
        expect(
            Utils.isServerReflexiveCandidate(
                'candidate:3715320023 1 tcp 1518280447 192.168.1.5 61018 typ '
                'host tcptype passive generation 0 network-id 1'),
            false);
        expect(
            Utils.isServerReflexiveCandidate(
                'candidate:9 1 udp 41885439 198.51.100.7 3478 typ relay raddr '
                '203.0.113.10 rport 8822 generation 0'),
            false);
        expect(Utils.isServerReflexiveCandidate(null), false);
        expect(Utils.isServerReflexiveCandidate(''), false);
      }),
];
