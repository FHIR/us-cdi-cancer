// ===============================================================
// Data Class: Procedures
//   - US Core Procedure
// ===============================================================

// ---------------------------------------------------------------
// US Core Procedure Example
// ---------------------------------------------------------------
Instance: defib-implant
InstanceOf: USCoreProcedureProfile
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b2a737f2-2fdb-49c1-b097-dac173d07aff"
* status = #completed
* code = $cpt#33249
* code.text = "Insertion or replacement of permanent implantable defibrillator system with transvenous lead(s), single or dual chamber"
* subject = Reference(Patient/example)
* encounter = Reference(Encounter/example-1) "Office Visit"
* performedPeriod.start = "2019-03-26T12:55:26-07:00"
* performedPeriod.end = "2019-03-26T13:25:26-07:00"
* performer.actor = Reference(Practitioner/practitioner-1)
* reasonCode = $icd-10-cm#I49.01 "Ventricular fibrillation"
* reasonCode.text = "Ventricular fibrillation"
* focalDevice.manipulated = Reference(Device/udi-2)
