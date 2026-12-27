/// Endereços das telas. Os caminhos são os mesmos do cliente web.
abstract final class Routes {
  static const landing = '/';
  static const login = '/entrar';
  static const registration = '/cadastro';
  static const deadlines = '/prazos';
  static const complaints = '/reclamacoes';
  static const newComplaint = '/reclamacoes/nova';
  static const account = '/conta';

  static String complaint(String id) => '$complaints/$id';
  static String editComplaint(String id) => '$complaints/$id/editar';
  static String newContact(String id) => '$complaints/$id/contatos/novo';
  static String correctContact(String id, String contactId) =>
      '$complaints/$id/contatos/$contactId/corrigir';
  static String newEvidence(String id) => '$complaints/$id/provas/nova';
}
