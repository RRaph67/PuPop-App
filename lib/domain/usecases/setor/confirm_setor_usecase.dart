// ConfirmSetorTicketUseCase: membuat tiket setor dari draft (domain murni).
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/failures/domain_result.dart';
import 'package:pupop/domain/repositories/setor_repository.dart';

class ConfirmSetorTicketUseCase {
  const ConfirmSetorTicketUseCase({required this.repository});

  final SetorRepository repository;

  DomainResult<SetorTicket> execute({
    required SetorDraft draft,
    required String code,
  }) {
    return repository.confirmSetorTicket(draft: draft, code: code);
  }
}
