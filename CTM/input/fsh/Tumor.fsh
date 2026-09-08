// ===============================================================
// Data Class: Tumor
//   - Histologic Behavior and Type
//   - Secondary Cancer Condition (Metastasis Anatomic Site)
//   - Primary Cancer Condition (Primary Site / Recurrence Anatomic Site)
// ===============================================================

// ---------------------------------------------------------------
// Secondary Cancer Condition Example
// ---------------------------------------------------------------
Instance: secondary-cancer-condition-brain-mets
InstanceOf: SecondaryCancerCondition
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-secondary-cancer-condition"
* extension.url = "http://hl7.org/fhir/StructureDefinition/condition-related"
* extension.valueReference = Reference(Condition/primary-cancer-condition-nsclc)
* clinicalStatus = $condition-clinical#active "Active"
* verificationStatus = $condition-ver-status#confirmed "Confirmed"
* category = $condition-category#problem-list-item
* code = $sct#94225005 "Secondary malignant neoplasm of brain"
* subject = Reference(Patient/example)
* onsetDateTime = "2019-05-01"
* asserter = Reference(Practitioner/us-core-practitioner-kyle-anydoc)
