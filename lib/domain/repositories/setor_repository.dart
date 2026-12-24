// SetorRepository: antarmuka data setor (domain murni).
import 'package:pupop/domain/entities/mitra_point.dart';
import 'package:pupop/domain/entities/setor_draft.dart';
import 'package:pupop/domain/entities/setor_ticket.dart';
import 'package:pupop/domain/failures/domain_result.dart';

abstract class SetorRepository {
  List<MitraPoint> getMitraPoints();
  List<SetorDraft> getDrafts();
  List<SetorTicket> getTickets();
  SetorTicket? findTicket(String ticketId);
  DomainResult<SetorTicket> confirmSetorTicket({
    required SetorDraft draft,
    required String code,
  });
  DomainResult<SetorTicket> cancelTicket(String ticketId);
  DomainResult<SetorTicket> verifyTicket(String ticketId);
}
