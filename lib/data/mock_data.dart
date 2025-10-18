const mockExtractedText = '''
MEDICAL RECORD SUMMARY

Patient Information:
Name: John Doe
Date of Birth: March 15, 1985
Medical Record Number: MRN-2025-001234

Visit Date: October 15, 2025
Provider: Dr. Sarah Johnson, MD

Chief Complaint:
Annual physical examination and medication review

Vital Signs:
- Blood Pressure: 128/82 mmHg
- Heart Rate: 72 bpm
- Temperature: 98.6°F
- Weight: 175 lbs
- Height: 5'10"

Assessment:
Patient is in good overall health. Blood pressure slightly elevated but within acceptable range. Continue current medication regimen.

Current Medications:
- Lisinopril 10mg daily
- Metformin 500mg twice daily

Follow-up:
Schedule follow-up in 6 months or sooner if symptoms develop.

[REDACTED: Sensitive information removed for privacy]
''';

const mockExtractedData = {
  "document_type": "medical_record",
  "patient": {
    "name": "John Doe",
    "dob": "1985-03-15",
    "mrn": "MRN-2025-001234"
  },
  "visit_date": "2025-10-15",
  "provider": "Dr. Sarah Johnson, MD",
  "vitals": {
    "blood_pressure": "128/82",
    "heart_rate": 72,
    "temperature": 98.6,
    "weight": 175,
    "height": "5'10\""
  },
  "medications": [
    {"name": "Lisinopril", "dosage": "10mg", "frequency": "daily"},
    {"name": "Metformin", "dosage": "500mg", "frequency": "twice daily"}
  ],
  "redacted_sections": 1
};

const mockHistory = [
  {
    "id": "1",
    "date": "2025-10-15",
    "preview": "Patient Name: John Doe\nDOB: 1985-03-15\nDiagnosis: Hypertension...",
    "documentType": "Medical Record"
  },
  {
    "id": "2",
    "date": "2025-10-14",
    "preview": "Prescription: Lisinopril 10mg\nPatient: Jane Smith\nDate: 10/14/2025...",
    "documentType": "Prescription"
  },
  {
    "id": "3",
    "date": "2025-10-13",
    "preview": "Lab Results: CBC\nWBC: 7.2\nRBC: 4.8\nHemoglobin: 14.5...",
    "documentType": "Lab Results"
  }
];
