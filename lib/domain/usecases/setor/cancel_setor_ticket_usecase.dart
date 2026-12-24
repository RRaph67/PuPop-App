// CancelSetorTicketUseCase: membatalkan tiket setor (domain murni).
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

class CancelSetorTicketUseCase {
  const CancelSetorTicketUseCase({required this.repository});

  final SetorRepository repository;

  DomainResult<SetorTicket> execute(String ticketId) {
    return repository.cancelTicket(ticketId);
  }
}
