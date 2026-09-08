// ===============================================================
// Data Class: Laboratory
//   - US Core Laboratory Result Observation
// ===============================================================

// ---------------------------------------------------------------
// US Core Laboratory Result Observation Example
// ---------------------------------------------------------------
Instance: cbc-hemoglobin
InstanceOf: USCoreLaboratoryResultObservationProfile
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab"
* status = #final
* category[us-core] = $observation-category#laboratory "Laboratory"
* category[us-core].text = "Laboratory"
* code = $loinc#718-7 "Hemoglobin [Mass/volume] in Blood"
* code.text = "Hemoglobin"
* subject = Reference(Patient/example) "Amy Shaw"
* effectiveDateTime = "2005-07-05"
* valueQuantity.value = 17
* valueQuantity.system = "http://unitsofmeasure.org"
* valueQuantity.unit = "g/dL"
* referenceRange.low = 16.5 'g/dL' "g/dL"
* referenceRange.high = 21.5 'g/dL' "g/dL"
* referenceRange.type = $referencerange-meaning#normal "Normal Range"
* referenceRange.type.text = "Normal Range"
