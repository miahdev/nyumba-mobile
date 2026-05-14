class MeterRef {
  const MeterRef({
    required this.label,
    required this.meterNumber,
    this.lastReading,
    this.unit = '',
  });

  final String label;
  final String meterNumber;
  final String? lastReading;
  final String unit;
}

class ReferenceLine {
  const ReferenceLine({required this.label, required this.value});

  final String label;
  final String value;
}

class Property {
  const Property({
    required this.id,
    required this.name,
    required this.addressLine,
    required this.city,
    this.tenantName,
    required this.meters,
    required this.refs,
    this.thumbnailHue = 260,
  });

  final String id;
  final String name;
  final String addressLine;
  final String city;
  final String? tenantName;
  final List<MeterRef> meters;
  final List<ReferenceLine> refs;
  final double thumbnailHue;
}
