// DomainResult: hasil operasi domain (sukses/gagal), tanpa ketergantungan UI.
sealed class DomainResult<T> {
  const DomainResult();
}

// DomainSuccess<T>: operasi berhasil, membawa nilai.
final class DomainSuccess<T> extends DomainResult<T> {
  const DomainSuccess(this.value);

  final T value;
}

// DomainFailure: operasi gagal dengan kode & pesan.
final class DomainFailure extends DomainResult<Never> {
  const DomainFailure({required this.code, required this.message});

  final String code;
  final String message;
}
