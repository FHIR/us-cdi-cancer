// ===============================================================
// Data Class: Problems
//   - Primary Cancer Condition (Date of Diagnosis)
// ===============================================================

Instance: primary-cancer-condition-brian-l
InstanceOf: Condition
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-primary-cancer-condition"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* category = $condition-category#problem-list-item
* code = $sct#277571004 "B-cell acute lymphoblastic leukemia (disorder)"
* subject = Reference(Patient/cancer-patient-brian-l)
* onsetDateTime = "2024-01-01"
* asserter = Reference(Practitioner/us-core-practitioner-owen-oncologist)
