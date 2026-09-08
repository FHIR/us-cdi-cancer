// ===============================================================
// Data Class: Comorbid Conditions
//   - Comorbidities (mcode-comorbidities)
// ===============================================================

Instance: cancer-related-comorbidities-jenny-m
InstanceOf: Observation
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-comorbidities"
* extension[0].url = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-related-condition"
* extension[=].valueReference = Reference(Condition/us-core-condition-depression-jenny-m)
* extension[+].url = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-related-condition"
* extension[=].valueReference = Reference(Condition/us-core-condition-anxiety-jenny-m)
* extension[+].url = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-related-condition"
* extension[=].valueReference = Reference(Condition/us-core-condition-hypertension-jenny-m)
* extension[+].url = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-related-condition-absent"
* extension[=].valueCodeableConcept = $sct#414916001 "Obesity (disorder)"
* extension[+].url = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-related-condition-absent"
* extension[=].valueCodeableConcept = $sct#19829001 "Disorder of lung (disorder)"
* status = #final
* category = $observation-category#social-history "Social History"
* code = $sct#398192003
* subject = Reference(Patient/cancer-patient-jenny-m)
* focus = Reference(Condition/primary-cancer-condition-jenny-m)
* effectiveDateTime = "2018-03-16"
* performer = Reference(Practitioner/us-core-practitioner-owen-oncologist)

