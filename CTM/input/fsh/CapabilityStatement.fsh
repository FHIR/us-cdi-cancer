// ---------------------------------------------------------------
// RuleSet: shared resource definitions used by both actors
// ---------------------------------------------------------------

RuleSet: CTMResourceDefinitions
// --- Patient ---
* rest.resource[0].type = #Patient
* rest.resource[=].supportedProfile[0] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-patient"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-cancer-patient"
* rest.resource[=].documentation = "Baseline USCDI+ CTM patient identity and demographic context for Sponsor-initiated retrieval. In the Provider-initiated scenario, equivalent patient context is commonly supplied through prefetch."
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "_id"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Retrieve a known patient by logical id."
* rest.resource[=].searchParam[+].name = "identifier"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Retrieve a patient by business identifier when needed."

// --- Condition ---
* rest.resource[+].type = #Condition
* rest.resource[=].supportedProfile[0] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-condition-problems-health-concerns"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-primary-cancer-condition"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-secondary-cancer-condition"
* rest.resource[=].documentation = "Baseline CTM condition context including diagnosis, disease-site, and histology context. The Provider-initiated prefetch often separates condition content into problem-list and site-oriented groupings."
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "patient"
* rest.resource[=].searchParam[=].type = #reference
* rest.resource[=].searchParam[=].documentation = "Primary patient-level retrieval parameter."
* rest.resource[=].searchParam[+].name = "category"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Used for problem-list condition context when supported."
* rest.resource[=].searchParam[+].name = "code"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Used when implementations support more specific condition filtering."


// --- Observation ---
* rest.resource[+].type = #Observation
* rest.resource[=].supportedProfile[0] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-pregnancystatus"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-smokingstatus"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-ecog-performance-status"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-karnofsky-performance-status"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-lansky-play-performance-status"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-comorbidities"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-cancer-stage"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-tnm-primary-tumor-category"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-tnm-regional-nodes-category"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-tnm-distant-metastases-category"
* rest.resource[=].documentation = "Baseline CTM observation content including performance status, smoking status, laboratory data, pregnancy status, comorbidities, general and TNM staging. The Provider-initiated prefetch uses observation-specific templates aligned to the USCDI+ CTM data model."
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "patient"
* rest.resource[=].searchParam[=].type = #reference
* rest.resource[=].searchParam[=].documentation = "Primary patient-level retrieval parameter."
* rest.resource[=].searchParam[+].name = "code"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Used to retrieve specific CTM observation types."
* rest.resource[=].searchParam[+].name = "category"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Used to distinguish laboratory observations when supported."
* rest.resource[=].searchParam[+].name = "date"
* rest.resource[=].searchParam[=].type = #date
* rest.resource[=].searchParam[=].documentation = "May be used to refine timing or recency."

// --- MedicationAdministration ---
* rest.resource[+].type = #MedicationAdministration
* rest.resource[=].supportedProfile[0] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-cancer-related-medication-administration"
* rest.resource[=].documentation = "Baseline CTM medication administration content. Medication identity is resolved through the referenced Medication resource, either by chaining on the medication reference or by a separate Medication read."
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "patient"
* rest.resource[=].searchParam[=].type = #reference
* rest.resource[=].searchParam[=].documentation = "Primary patient-level retrieval parameter."
* rest.resource[=].searchParam[+].name = "status"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "May be used to refine administrations when supported."
* rest.resource[=].searchParam[+].name = "code"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "May be used when implementations support medication-specific filtering."
* rest.resource[=].searchParam[+].name = "medication.code"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "Chained search across the medication reference into the Medication resource, e.g. MedicationAdministration?medication.code=..., to retrieve administrations by medication identity."

// --- Medication ---
* rest.resource[+].type = #Medication
* rest.resource[=].supportedProfile[0] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-medication"
* rest.resource[=].documentation = "Referenced Medication identity supporting MedicationAdministration. Retrieved by read only; there is no direct Medication search. Medication-based filtering of administrations is expressed through chained search on MedicationAdministration."
* rest.resource[=].interaction[0].code = #read

// --- Procedure ---
* rest.resource[+].type = #Procedure
* rest.resource[=].supportedProfile[0] = "http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure"
* rest.resource[=].supportedProfile[+] = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-radiotherapy-course-summary"
* rest.resource[=].documentation = "Baseline CTM procedure content including general procedures and radiotherapy-related details. The Provider-initiated may represent these through procedures and procedures-radiotherapy prefetch groupings."
* rest.resource[=].interaction[0].code = #read
* rest.resource[=].interaction[+].code = #search-type
* rest.resource[=].searchParam[0].name = "patient"
* rest.resource[=].searchParam[=].type = #reference
* rest.resource[=].searchParam[=].documentation = "Primary patient-level retrieval parameter."
* rest.resource[=].searchParam[+].name = "code"
* rest.resource[=].searchParam[=].type = #token
* rest.resource[=].searchParam[=].documentation = "May be used when implementations support more specific procedure filtering."
* rest.resource[=].searchParam[+].name = "date"
* rest.resource[=].searchParam[=].type = #date
* rest.resource[=].searchParam[=].documentation = "May be used to refine timing."



// ---------------------------------------------------------------
// Provider CapabilityStatement  (server — data source)
// ---------------------------------------------------------------

Instance: CTMProviderFHIRServer
InstanceOf: CapabilityStatement
Usage: #definition
* title = "CTM Provider FHIR Server CapabilityStatement"
* description = "Requirements for the Provider FHIR Server participating in USCDI+ CTM. This CapabilityStatement primarily applies to Sponsor-initiated Trial Matching, where the Provider FHIR Server acts as the FHIR RESTful server and responds to requests initiated by the CTM Matching Service. In Provider-initiated Trial Matching, the Provider System acts as the CDS Hooks client and may use the Provider FHIR Server internally to prepare CTM-relevant input data; that CDS Hooks-based behavior is described elsewhere in this guide and is not fully represented by this CapabilityStatement."
* name = "CTMProviderFHIRServer"
* status = #active
* date = "2026-04-15"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* format[+] = #xml
* rest.mode = #server
* rest.documentation = "Sponsor-initiated Trial Matching: the Provider FHIR Server acts as the FHIR RESTful server. It responds to authorized patient-level read and search requests from the CTM Matching Service and returns the baseline USCDI+ CTM resource types needed for matching. Provider-initiated Trial Matching: the Provider System acts as the CDS Hooks client, initiates the CDS Hooks interaction, and may use the Provider FHIR Server internally to assemble CTM-relevant input data before calling the CTM service. That workflow is referenced here for context but is specified elsewhere in the guide."
* rest.security.description = "For Sponsor-initiated Trial Matching, the Provider FHIR Server is responsible for enforcing the deployment's approved authorization and access-control requirements for FHIR read and search interactions. For Provider-initiated Trial Matching, any internal use of the Provider FHIR Server to prepare CTM-relevant input data is governed by the provider organization's local security architecture. Optional external follow-up retrieval by the CTM service requires explicit authorization support from the Provider System and is not required for all deployments."
* insert CTMResourceDefinitions


// ---------------------------------------------------------------
// Matching Service CapabilityStatement  (client — consumer)
// ---------------------------------------------------------------

Instance: CTMMatchingService
InstanceOf: CapabilityStatement
Usage: #definition
* title = "CTM Matching Service CapabilityStatement"
* name = "CTMMatchingService"
* description = "Requirements for the CTM Matching Service participating in USCDI+ CTM. This CapabilityStatement primarily applies to Sponsor-initiated Trial Matching, where the CTM Matching Service acts as a FHIR RESTful client and retrieves CTM-relevant data from a Provider FHIR Server. In Provider-initiated Trial Matching, the CTM Matching Service acts as a CDS Hooks service and responds to requests from the Provider System; that CDS Hooks behavior is described elsewhere in this guide and is not fully represented by this CapabilityStatement."
* status = #active
* date = "2026-04-15"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* format[+] = #xml
* rest.mode = #client
* rest.documentation = "Sponsor-initiated Trial Matching: the CTM Matching Service acts as the FHIR RESTful client. It initiates authorized FHIR read and search requests to the Provider FHIR Server and retrieves the baseline USCDI+ CTM resource types needed for matching. Provider-initiated Trial Matching: the CTM Matching Service acts as a CDS Hooks service that responds to a request sent by the Provider System / CDS Client and returns CDS Hooks cards. That CDS Hooks interaction is referenced here for context but is specified elsewhere in the guide."
* rest.security.description = "For Sponsor-initiated Trial Matching, backend FHIR access should use the deployment's approved authorization approach, such as SMART Backend Services or an equivalent system-to-system authorization mechanism. For Provider-initiated Trial Matching, optional follow-up FHIR retrieval may occur only if the Provider System supplies the necessary FHIR server and authorization context. This CapabilityStatement does not define CDS Hooks security behavior in detail."
* insert CTMResourceDefinitions