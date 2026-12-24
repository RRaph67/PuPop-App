// VerifySetorTicketUseCase: verifikasi tiket setor oleh mitra (domain murni).
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

class VerifySetorTicketUseCase {
  const VerifySetorTicketUseCase({required this.repository});

  final SetorRepository repository;

  DomainResult<SetorTicket> execute(String ticketId) {
    return repository.verifyTicket(ticketId);
  }
}
