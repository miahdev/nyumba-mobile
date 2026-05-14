import '../models/invoice.dart';
import '../models/property.dart';

/// Données factices pour prototype bailleur / propriétaire.
abstract final class DemoCatalog {
  static const String ownerFirstName = 'Jean';

  static final List<Property> properties = [
    Property(
      id: 'p1',
      name: 'Résidence Les Acacias',
      addressLine: '12 av. du Commerce',
      city: 'Kinshasa — Gombe',
      tenantName: 'M. Kabila T.',
      thumbnailHue: 265,
      meters: const [
        MeterRef(
          label: 'Électricité (SNEL)',
          meterNumber: 'EL-908 772 441',
          lastReading: '42 180',
          unit: 'kWh',
        ),
        MeterRef(
          label: 'Eau (REGIDESO)',
          meterNumber: 'EA-55481209',
          lastReading: '318 m³',
          unit: '',
        ),
        MeterRef(
          label: 'Gaz (bouteille / suivi interne)',
          meterNumber: 'N/A — lot B12',
          lastReading: null,
          unit: '',
        ),
      ],
      refs: const [
        ReferenceLine(label: 'N° police loyer', value: 'POL-2024-1188'),
        ReferenceLine(
          label: 'Compte bancaire encaissement',
          value: 'CD 00 00000 00000 00000000000 00',
        ),
        ReferenceLine(label: 'Réf. contrat gestion', value: 'NYU-GEST-9081'),
        ReferenceLine(label: 'Assurance PNO', value: 'ASS-PNO-778821'),
      ],
    ),
    Property(
      id: 'p2',
      name: 'Studio Mont-Amba',
      addressLine: 'Rue Mpolo 45',
      city: 'Kinshasa — Mont-Ngafula',
      tenantName: 'Mme L. Mukendi',
      thumbnailHue: 200,
      meters: const [
        MeterRef(
          label: 'Électricité',
          meterNumber: 'EL-112 009 883',
          lastReading: '8 902',
          unit: 'kWh',
        ),
        MeterRef(
          label: 'Eau',
          meterNumber: 'EA-99120034',
          lastReading: '96 m³',
          unit: '',
        ),
      ],
      refs: const [
        ReferenceLine(label: 'N° cadastral (extrait)', value: 'CAD-MN-009812'),
        ReferenceLine(label: 'Internet / fibre (réf.)', value: 'FIB-LOC-22109'),
      ],
    ),
  ];

  static List<DemoInvoice> get invoices => [
    DemoInvoice(
      id: 'i1',
      propertyId: 'p1',
      propertyName: 'Résidence Les Acacias',
      title: 'Loyer octobre 2025',
      amount: 850,
      dueDate: DateTime(2025, 10, 5),
      status: InvoiceStatus.pending,
      reference: 'FAC-2025-10-001',
    ),
    DemoInvoice(
      id: 'i2',
      propertyId: 'p1',
      propertyName: 'Résidence Les Acacias',
      title: 'Charges communes — T3',
      amount: 65,
      dueDate: DateTime(2025, 10, 2),
      status: InvoiceStatus.pending,
      reference: 'FAC-2025-10-014',
    ),
    DemoInvoice(
      id: 'i3',
      propertyId: 'p2',
      propertyName: 'Studio Mont-Amba',
      title: 'Loyer septembre 2025',
      amount: 320,
      dueDate: DateTime(2025, 9, 3),
      status: InvoiceStatus.paid,
      reference: 'FAC-2025-09-088',
    ),
    DemoInvoice(
      id: 'i4',
      propertyId: 'p2',
      propertyName: 'Studio Mont-Amba',
      title: 'Réparation fuite (après constat)',
      amount: 140,
      dueDate: DateTime(2025, 8, 20),
      status: InvoiceStatus.paid,
      reference: 'FAC-2025-08-201',
    ),
  ];

  static Property? propertyById(String id) {
    try {
      return properties.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static DemoInvoice? invoiceById(String id) {
    try {
      return invoices.firstWhere((e) => e.id == id);
    } catch (_) {
      return null;
    }
  }
}
