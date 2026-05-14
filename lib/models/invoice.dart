enum InvoiceStatus { pending, paid }

class DemoInvoice {
  const DemoInvoice({
    required this.id,
    required this.propertyId,
    required this.propertyName,
    required this.title,
    required this.amount,
    required this.dueDate,
    required this.status,
    this.reference = '',
  });

  final String id;
  final String propertyId;
  final String propertyName;
  final String title;
  final double amount;
  final DateTime dueDate;
  final InvoiceStatus status;
  final String reference;
}
