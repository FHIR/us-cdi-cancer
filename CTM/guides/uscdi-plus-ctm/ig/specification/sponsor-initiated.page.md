---
topic: sponsor-initiated
---
<div class="stu-note">
This page is under active development and subject to change.
</div>

# CTM Sponsor-initiated Trial Matching: FHIR Query-Based Cohort Identification Workflow

<div class="toc">
  <h4>On this page</h4>
  <ul>
    <li><a href="#overview">Overview</a></li>
    <li><a href="#scope">Scope</a></li>
    <li><a href="#actors">Actors</a></li>
    <li><a href="#sponsor-initiated-trial-matching-fhir-query-based-cohort-identification-workflow">Sponsor-Initiated Trial Matching: FHIR Query-Based Cohort Identification Workflow</a></li>
    <li><a href="#cohort-flexibility">Cohort Flexibility</a></li>
    <li>
      <a href="#minimum-retrieval-capabilities">Minimum Retrieval Capabilities</a>
      <ul>
        <li><a href="#example-queries-based-on-the-minimum-patient-level-retrieval-patterns">Example queries based on the minimum patient-level retrieval patterns</a></li>
      </ul>
    </li>
    <li><a href="#profile-strategy-for-sponsor-initiated-trial-matching">Profile Strategy for Sponsor-initiated Trial Matching</a></li>
    <li><a href="#authorization-guidance">Authorization Guidance</a></li>
    <li><a href="#missing-data-guidance">Missing Data Guidance</a></li>
  </ul>
</div>

## Overview

In this interaction, a CTM service uses FHIR query interactions identifying a cohort of patients at a provider's FHIR-endpoint based on the CTM-defined eligibility criteria. The resulting patient data set is used to retrieve patient data from a provider’s FHIR endpoint. The CTM service may temporarily store or process this data to execute eligibility matching logic.

## Scope

## Actors

- **CTM Service**: authorized FHIR client that identifies candidate patients and retrieves CTM data
- **Provider FHIR Server**: FHIR server that exposes the CTM-relevant resources and search interfaces

## Sponsor-Initiated Trial Matching: FHIR Query-Based Cohort Identification Workflow
1. The CTM Service initiates a query against the Provider’s FHIR server. 
2. A broad query is executed to identify candidate patients. 
3. The Provider system returns a Bundle of matching patients. 
4. The CTM Service iterates through candidate patients and retrieves detailed data: Conditions, Observations, Procedures, Medications 
5. The CTM Service aggregates and processes the data. 
6. Trial matching is performed internally (out of scope for this IG). 

<plantuml>
@startuml

scale 1
title Sponsor-initiated Trial Matching: FHIR Query-Based Cohort Identification Workflow

participant PS as "Provider FHIR Server" 
participant CTM as "CTM Service" 

== Cohort Identification == 

note right of CTM 
Cohort identification is implementation-specific. 
The requests below are example approaches; 
see the Cohort Flexibility section. 
end note 

alt Example: query-based cohort 

CTM -> PS: GET /Patient?[criteria] 

note right of CTM 
Initial query MAY be broad and implementation-specific. 

Examples: 
- demographics 
- condition-based filtering 
- other available parameters 

end note 

else Example: Group-based cohort 

CTM -> PS: GET /Group?code=[cohort-code] 

note right of CTM 
Where the Provider exposes cohorts as `Group` 
resources, membership references the candidate 
Patients (similar to the mCODE pattern). 
end note 

end 


PS --> CTM: Bundle (candidate patients) 

== Data Retrieval == 

loop For each candidate patient 

  CTM -> PS: GET /Condition?patient=[id] 
  CTM -> PS: GET /Observation?patient=[id] 
  CTM -> PS: GET /Procedure?patient=[id] 
  CTM -> PS: GET /MedicationAdministration?patient=[id] 
 

end 


PS --> CTM: Bundles (clinical data)  

== CTM Internal Processing == 

note right of CTM 

Internal CTM processing, including request validation,
authorization, eligibility evaluation, and trial matching,
is implementation-specific and out of scope.

end note

@enduml 
</plantuml>

## Cohort Flexibility

The IG intentionally does not prescribe a single cohort definition language or algorithm. A CTM Service MAY define or derive a candidate cohort through:

- structured query logic
- terminology/value-set matching
- implementation-specific query builders
- FHIR `Group` resources that identify in-scope patients
- other approaches that can be translated into FHIR retrieval steps

When a CTM cohort is represented explicitly, the CTM Service SHOULD consider using a FHIR `Group` resource as the exchange-facing representation of the candidate cohort. This pattern is similar to the mCODE approach for identifying in-scope cancer patients, where Data Senders use `Group.code` and support a query such as `GET [base]/Group?code=C19700` to identify the applicable patient group. In CTM, the specific `Group.code`, membership criteria, and population semantics are implementation-defined unless otherwise constrained by a CTM use case or profile.

The Provider FHIR server is not required to understand external cohort-definition languages. The Provider's responsibility is to expose the CTM-relevant FHIR resources and search capabilities needed to retrieve candidate patient data. Where the Provider FHIR server supports `Group`, it MAY expose CTM-relevant candidate cohorts as `Group` resources and allow clients to retrieve referenced Patient resources using standard FHIR search patterns.

## Minimum Retrieval Capabilities

After candidate patients have been identified, the CTM Matching Service SHALL be able to retrieve the baseline CTM data elements from the baseline resource set outlined in the {{pagelink:CapabilityStatement-index, text: Capability Statement page.}}

### Example queries based on the minimum patient-level retrieval patterns

The queries below are illustrative examples showing how the minimum CTM data elements MAY be retrieved. Specific codes and parameters for these queries are implementation-defined.

<table class="tg tg-queries">
  <thead>
    <tr>
      <th class="tg-w98d">Data element / retrieval purpose</th>
      <th class="tg-w98d">Example search query</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td class="tg-0lax">Patient</td>
      <td class="tg-code"><code><span class="verb">GET</span> Patient/[id]</code><code><span class="verb">GET</span> [base]/Patient?_id=[id]</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Clinical Performance Status and Clinical Performance Status Assessment Date</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|89247-1,http://loinc.org|89243-0,http://loinc.org|89246-3</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Smoking Status</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|72166-2</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Laboratory Test, Laboratory Date and Time, Values/Results, Reference Range, and Unit of Measure</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;category=http://terminology.hl7.org/CodeSystem/observation-category|laboratory</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Pregnancy Status</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|82810-3</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Comorbid Conditions</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://snomed.info/sct|398192003</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">General Stage</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|21908-9,http://loinc.org|21902-2,http://loinc.org|21914-7</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">TNM - T Category</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|21905-5,http://loinc.org|21899-0,http://loinc.org|21911-3</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">TNM - N Category</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|21906-3,http://loinc.org|21900-6,http://loinc.org|21912-1</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">TNM - M Category</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Observation?patient=[id]&amp;code=http://loinc.org|21907-1,http://loinc.org|21901-4,http://loinc.org|21913-9</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Date of Diagnosis and Problems (example condition: B-cell acute lymphoblastic leukemia)</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Condition?patient=[id]&amp;category=http://terminology.hl7.org/CodeSystem/condition-category|problem-list-item&amp;code=http://snomed.info/sct|277571004</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Histology, Primary Site, Metastasis Anatomic Site, and Recurrence Anatomic Site</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Condition?patient=[id]</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Procedure and Procedure Date (example procedure: radiotherapy)</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Procedure?patient=[id]&amp;code=http://snomed.info/sct|1217123003</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Procedure and Procedure Date (example procedure: defibrillator implant)</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/Procedure?patient=[id]&amp;code=http://www.ama-assn.org/go/cpt|33249</code></td>
    </tr>
    <tr>
      <td class="tg-0lax">Medication and Medication Administered Date (example medication: cyclophosphamide)</td>
      <td class="tg-code"><code><span class="verb">GET</span> [base]/MedicationAdministration?patient=[id]&amp;code=http://www.nlm.nih.gov/research/umls/rxnorm|3002&amp;_include=MedicationAdministration:medication</code></td>
    </tr>
  </tbody>
</table>

## Profile Strategy for Sponsor-initiated Trial Matching

Sponsor-initiated Trial uses the same profile strategy defined in the USCDI+ CTM V1 data mappings:

- The Provider server SHALL expose the mapped base resource and mapped data elements needed for each required CTM data element
- The Provider server SHOULD support the listed CTM preferred profile for each data element
- The CTM Matching Service SHALL be capable of consuming the mapped data elements when represented in the preferred profile
- The CTM Matching Service SHOULD also tolerate the mapped alternative profiles listed in the public mapping table when the preferred profile is not available

## Authorization Guidance

Detailed authorization requirements for Sponsor-initiated Trial Matching are out of scope for this Implementation Guide. Implementations that use backend system-to-system access SHOULD follow the [SMART on FHIR Backend Services](https://hl7.org/fhir/smart-app-launch/backend-services.html) authorization model, including appropriate client authentication, access token use, least-privilege scopes, and access limited to the resources and operations needed for the interaction.

## Missing Data Guidance

Sponsor-initited Trial Matching SHALL treat incomplete search results as incomplete data, not as evidence that a clinical fact is false.

- An empty `searchset` Bundle means **no matching resource was returned by that query**, not necessarily **the patient does not have the clinical fact**.
- If a mapped element is absent within a returned resource, the CTM Matching Service SHOULD treat the element as unknown/unavailable unless the resource explicitly carries a negated or absent-data meaning.
- The CTM Matching Service SHOULD continue processing with available data when feasible and SHOULD track that the evaluation is limited by missing data.
