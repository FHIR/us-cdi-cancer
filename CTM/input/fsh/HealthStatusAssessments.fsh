// ===============================================================
// Data Class: Health Status Assessments
//   - ECOG Performance Status
//   - Karnofsky Performance Status
//   - Lansky Play Performance Status
//   - US Core Observation Pregnancy Status
//   - US Core Smoking Status Observation
// ===============================================================

// ---------------------------------------------------------------
// ECOG Performance Status — Fully Active Example
// ---------------------------------------------------------------
Instance: ecog-performance-status-fully-active
InstanceOf: ECOGPerformanceStatus
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-ecog-performance-status"
* status = #final
* category = $observation-category#survey "Survey"
* code = $loinc#89247-1 "ECOG Performance Status score"
* subject = Reference(Patient/example)
* effectiveDateTime = "2019-04-01"
* performer = Reference(Practitioner/us-core-practitioner-kyle-anydoc)
* valueInteger = 0
* interpretation = $loinc#LA9622-7 "Fully active, able to carry on all pre-disease performance without restriction"
* method = $sct#5880005 "Clinical examination"

// ---------------------------------------------------------------
// Karnofsky Performance Status — Normal Activity Example
// ---------------------------------------------------------------
Instance: karnofsky-performance-status-normal-activity
InstanceOf: KarnofskyPerformanceStatus
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-karnofsky-performance-status"
* status = #final
* category = $observation-category#survey "Survey"
* code = $loinc#89243-0 "Karnofsky Performance Status score"
* subject = Reference(Patient/example)
* effectiveDateTime = "2019-04-01"
* performer = Reference(Practitioner/us-core-practitioner-kyle-anydoc)
* valueInteger = 90
* interpretation = $loinc#LA29176-7 "Able to carry on normal activity; minor signs or symptoms of disease"
* method = $sct#5880005 "Clinical examination"

// ---------------------------------------------------------------
// US Core Observation Pregnancy Status Example
// ---------------------------------------------------------------
Instance: pregnancy-status
InstanceOf: USCoreObservationPregnancyStatusProfile
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-pregnancystatus"
* status = #final
* category[SocialHistory] = $observation-category#social-history "Social History"
* category[SocialHistory].text = "Social History"
* code = $loinc#82810-3 "Pregnancy status"
* code.text = "Pregnancy Status"
* subject = Reference(Patient/example) "Amy Shaw"
* effectiveDateTime = "2022-08-24T10:39:52+00:00"
* performer = Reference(Practitioner/practitioner-1) "Dr Ronald Bone"
// Likely not a valid(complete) version which should be something like http://snomed.info/sct/731000124108/version/20200301
// * valueCodeableConcept.coding.version = "http://snomed.info/sct/731000124108"
* valueCodeableConcept.coding = $sct#77386006 "Pregnant"
* valueCodeableConcept.text = "Pregnant"

// ---------------------------------------------------------------
// US Core Smoking Status Observation Example
// ---------------------------------------------------------------
Instance: pack-years-example
InstanceOf: USCoreSmokingStatusProfile
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-smokingstatus"
* status = #final
* category[SocialHistory] = $observation-category#social-history "Social History"
* category[SocialHistory].text = "Social History"
* code = $sct#401201003 "Cigarette pack-years (observable entity)"
* code.text = "Cigarette pack-years"
* subject = Reference(Patient/example) "Amy Shaw"
* effectiveDateTime = "2016-03-18T05:27:04+00:00"
* performer = Reference(Practitioner/practitioner-1) "Dr Ronald Bone"
* valueQuantity = 26 '{pack-years}' "pack-years"
