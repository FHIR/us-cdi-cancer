---
topic: data-mapping
---

# Profiles and Referenced IG Usage

This specification reuses existing FHIR profiles, search parameter patterns, and terminology artifacts to represent the minimum structured data needed for USCDI+ Clinical Trials Matching (CTM). The data mapping table below identifies how each USCDI+ CTM data element is represented using existing FHIR profiles and element paths. Unless explicitly stated otherwise, this IG adopts the referenced profile definitions as-is and does not change their underlying cardinality.

The mapping table below shows how the USCDI+ CTM data elements are drawn from these referenced profiles and associated terminology bindings to support CTM exchange. This guide also contains an example set of FHIR instances covering the data elements in the table below, which implementers can use to test their implementations. See the {{pagelink:examples-index, text: list of examples}}.

## US Core Usage

This IG leverages the following US Core profiles for foundational CTM-relevant content:

- [US Core Laboratory Result Observation Profile](http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab%7C6.1.0)
- [US Core Observation Pregnancy Status Profile](http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-pregnancystatus%7C6.1.0)
- [US Core Smoking Status Observation Profile](http://hl7.org/fhir/us/core/StructureDefinition/us-core-smokingstatus%7C6.1.0)
- [US Core Procedure Profile](http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure%7C6.1.0)
- [US Core Medication Profile](http://hl7.org/fhir/us/core/StructureDefinition/us-core-medication%7C6.1.0)

## mCODE FHIR IG Usage

This IG leverages the following mCODE profiles for cancer-specific CTM content:

- [mCODE Cancer Patient Profile](https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-cancer-patient.html)
- [mCODE Primary Cancer Condition Profile](https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-primary-cancer-condition.html)
- [mCODE Secondary Cancer Condition Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-secondary-cancer-condition)
- [mCODE ECOG Performance Status Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-ecog-performance-status)
- [mCODE Karnofsky Performance Status Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-karnofsky-performance-status)
- [mCODE Lansky Play Performance Status Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-lansky-play-performance-status)
- [mCODE Comorbidities Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-comorbidities)
- [mCODE Cancer Stage Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-stage)
- [mCODE TNM Primary Tumor Category Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-primary-tumor-category)
- [mCODE TNM Regional Nodes Category Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-regional-nodes-category)
- [mCODE TNM Distant Metastases Category Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-distant-metastases-category)
- [mCODE Cancer-Related Medication Administration Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-related-medication-administration)
- [mCODE Radiotherapy Course Summary Profile](http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-radiotherapy-course-summary)


## USCDI+ CTM Dataset to FHIR Mapping

The USCDI+ CTM data elements in this specification were determined through the USCDI+ Cancer process and represent the minimum data necessary to support clinical trial matching. This IG makes significant use of existing FHIR profiles, terminology artifacts, and element definitions from referenced implementation guides, including [US Core](http://hl7.org/fhir/us/core/ImplementationGuide/hl7.fhir.us.core|6.1.0) and [mCODE](http://hl7.org/fhir/us/mcode/ImplementationGuide/hl7.fhir.us.mcode|4.0.0), as identified in the data model table. The table documents how USCDI+ CTM data elements map to those existing FHIR artifacts.The purpose of this data model is therefore to identify the minimum CTM-relevant content to be exchanged and the FHIR artifacts from which that content is drawn, rather than to redefine the underlying profiles.

<table class="tg">
  <thead>
    <tr>
      <th class="tg-w98d">Data Class</th>
      <th class="tg-w98d">USCDI+ CTM Data Element</th>
      <th class="tg-w98d">USCDI+ Associated FHIR Profile</th>
      <th class="tg-w98d">FHIR Element</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td class="tg-0lax">Comorbid Conditions</td>
      <td class="tg-1wig">Comorbid Conditions</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-comorbidities">Comorbidities</a></td>
      <td class="tg-ktyi">Observation.extension:comorbidConditionPresent</td>
    </tr>
    <tr>
      <td class="tg-0lax">Health Status Assessments</td>
      <td class="tg-1wig">Clinical Performance Status</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-ecog-performance-status">ECOG Performance Status</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-karnofsky-performance-status">Karnofsky Performance Status</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-lansky-play-performance-status">Lansky Play Performance Status</a></td>
      <td class="tg-ktyi">Observation.interpretation</td>
    </tr>
    <tr>
      <td class="tg-0lax">Health Status Assessments</td>
      <td class="tg-1wig">Clinical Performance Status Assessment Date</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-ecog-performance-status">ECOG Performance Status</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-karnofsky-performance-status">Karnofsky Performance Status</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-lansky-play-performance-status">Lansky Performance Status</a></td>
      <td class="tg-ktyi">Observation.effective[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Health Status Assessments</td>
      <td class="tg-1wig">Pregnancy Status</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-pregnancystatus|6.1.0">US Core Observation Pregnancy Status</a></td>
      <td class="tg-ktyi">Observation.value[x]:valueCodeableConcept</td>
    </tr>
     <tr>
      <td class="tg-0lax">Health Status Assessments</td>
      <td class="tg-1wig">Smoking Status</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-smokingstatus|6.1.0">US Core Smoking Status Observation</a></td>
      <td class="tg-ktyi">Observation.code<br>Observation.value[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Laboratory</td>
      <td class="tg-1wig">Laboratory Results: Date and Timestamps</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab|6.1.0">Us Core Laboratory Result Observation</a></td>
      <td class="tg-ktyi">Observation.effective[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Laboratory</td>
      <td class="tg-1wig">Result Reference Range</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab|6.1.0">US Core Laboratory Result Observation</a></td>
      <td class="tg-ktyi">Observation.referenceRange</td>
    </tr>
    <tr>
      <td class="tg-0lax">Laboratory</td>
      <td class="tg-1wig">Result Unit of Measure</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab|6.1.0">US Core Laboratory Result Observation</a></td>
      <td class="tg-ktyi">Observation.valueQuantity.unit<br>Observation.valueQuantity.system<br>Observation.valueQuantity.code</td>
    </tr>
    <tr>
      <td class="tg-0lax">Laboratory</td>
      <td class="tg-1wig">Tests</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab|6.1.0">US Core Laboratory Result Observation</a></td>
      <td class="tg-ktyi">Observation.code</td>
    </tr>
     <tr>
      <td class="tg-0lax">Laboratory</td>
      <td class="tg-1wig">Values/Results</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-observation-lab|6.1.0">US Core Laboratory Result Observation</a></td>
      <td class="tg-ktyi">Observation.value[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Medications</td>
      <td class="tg-1wig">Date Medication Administered</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-related-medication-administration">Cancer-Related Medication Administration Profile</a></td>
      <td class="tg-ktyi">MedicationAdministration.effectiveDateTime</td>
    </tr>
    <tr>
      <td class="tg-0lax">Medications</td>
      <td class="tg-1wig">Medications</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-related-medication-administration">Cancer-Related Medication Administration</a><br><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-medication|6.1.0">US Core Medication</a></td>
      <td class="tg-ktyi">MedicationAdministration.medication[x]<br>Medication.code</td>
    </tr>
    <tr>
      <td class="tg-0lax">Patient Demographics/Information</td>
      <td class="tg-1wig">Current Address</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-cancer-patient.html">Cancer Patient</a></td>
      <td class="tg-ktyi">Patient.address</td>
    </tr>
    <tr>
      <td class="tg-0lax">Patient Demographics/Information</td>
      <td class="tg-1wig">Date of Birth</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-cancer-patient.html">Cancer Patient</a></td>
      <td class="tg-ktyi">Patient.birthDate</td>
    </tr>
    <tr>
      <td class="tg-0lax">Patient Demographics/Information</td>
      <td class="tg-1wig">Ethnicity</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-cancer-patient.html">Cancer Patient</a></td>
      <td class="tg-ktyi">Patient.extension:ethnicity<br>extension:ombCategory</td>
    </tr>
    <tr>
      <td class="tg-0lax">Patient Demographics/Information</td>
      <td class="tg-1wig">Race</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-cancer-patient.html">Cancer Patient</a></td>
      <td class="tg-ktyi">Patient.extension:race<br>extension:ombCategory</td>
    </tr>
      <tr>
      <td class="tg-0lax">Problems</td>
      <td class="tg-1wig">Date of Diagnosis</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-primary-cancer-condition.html">Primary Cancer Condition</a></td>
      <td class="tg-ktyi">Condition.extension:assertedDate</td>
    </tr>
    <tr>
      <td class="tg-0lax">Procedures</td>
      <td class="tg-1wig">Perfomance Time</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure|6.1.0">US Core Procedure</a></td>
      <td class="tg-ktyi">Procedure.performed[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Procedures</td>
      <td class="tg-1wig">Procedures</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/core/StructureDefinition/us-core-procedure|6.1.0">US Core Procedure</a></td>
      <td class="tg-ktyi">Procedure.code</td>
    </tr>
    <tr>
      <td class="tg-0lax">Radiation Therapy</td>
      <td class="tg-1wig">Radiation Cumulative Dose</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-radiotherapy-course-summary">Radiotherapy Course Summary</a></td>
      <td class="tg-ktyi">Procedure.Extension.doseDeliveredToVolume.totalDoseDelivered.value[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Radiation Therapy</td>
      <td class="tg-1wig">Radiation Cumulative Dose Unit of Measure</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-radiotherapy-course-summary">Radiotherapy Course Summary</a></td>
      <td class="tg-ktyi">Procedure.Extension.doseDeliveredToVolume.totalDoseDelivered.value[x]<br>valueQuantity.code</td>
    </tr>
    <tr>
      <td class="tg-0lax">Radiation Therapy</td>
      <td class="tg-1wig">Radiation Therapy Anatomic Site</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-radiotherapy-course-summary">Radiotherapy Course Summary</a></td>
      <td class="tg-ktyi">Procedure.bodySite</td>
    </tr>
    <tr>
      <td class="tg-0lax">Radiation Therapy</td>
      <td class="tg-1wig">Radiation Therapy End Date</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-radiotherapy-course-summary">Radiotherapy Course Summary</a></td>
      <td class="tg-ktyi">Procedure.performedPeriod.end</td>
    </tr>
    <tr>
      <td class="tg-0lax">Radiation Therapy</td>
      <td class="tg-1wig">Radiation Therapy Start Date</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-radiotherapy-course-summary">Radiotherapy Course Summary</a></td>
      <td class="tg-ktyi">Procedure.performedPeriod.start</td>
    </tr>
    <tr>
      <td class="tg-0lax">Stage</td>
      <td class="tg-1wig">General Staging Method</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-stage">Cancer Stage</a></td>
      <td class="tg-ktyi">Observation.method</td>
    </tr>
    <tr>
      <td class="tg-0lax">Stage</td>
      <td class="tg-1wig">General Staging Type</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-stage">Cancer Stage</a></td>
      <td class="tg-ktyi">Observation.code</td>
    </tr>
    <tr>
      <td class="tg-0lax">Stage</td>
      <td class="tg-1wig">General Staging Value</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-cancer-stage">Cancer Stage</a></td>
      <td class="tg-ktyi">Observation.value[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Stage</td>
      <td class="tg-1wig">TNM - Category</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-stage-group">TNM Stage Group</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-distant-metastases-category">TNMDistantMetastasesCategory</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-primary-tumor-category">TNMPrimaryTumorCategory</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-regional-nodes-category">TNMRegionalNodesCategory</a></td>
      <td class="tg-ktyi">Observation.value[x]</td>
    </tr>
    <tr>
      <td class="tg-0lax">Stage</td>
      <td class="tg-1wig">TNM - Method</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-stage-group">TNM Stage Group</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-distant-metastases-category">TNMDistantMetastasesCategory</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-primary-tumor-category">TNMPrimaryTumorCategory</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-regional-nodes-category">TNMRegionalNodesCategory</a></td>
      <td class="tg-ktyi">Observation.method</td>
    </tr>
    <tr>
      <td class="tg-0lax">Stage</td>
      <td class="tg-1wig">TNM - Type</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-stage-group">TNM Stage Group</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-distant-metastases-category">TNMDistantMetastasesCategory</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-primary-tumor-category">TNMPrimaryTumorCategory</a><br><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-tnm-regional-nodes-category">TNMRegionalNodesCategory</a></td>
      <td class="tg-ktyi">Observation.code</td>
    </tr>
    <tr>
      <td class="tg-0lax">Tumor</td>
      <td class="tg-1wig">Histologic Behavior Type</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-primary-cancer-condition.html">Primary Cancer Condition</a></td>
      <td class="tg-ktyi">Condition.extension:histologyMorphologyBehavior</td>
    </tr>
    <tr>
      <td class="tg-0lax">Tumor</td>
      <td class="tg-1wig">Metastasis Anatomic Site</td>
      <td class="tg-zzem"><a href="http://hl7.org/fhir/us/mcode/STU4/StructureDefinition/mcode-secondary-cancer-condition">Secondary Cancer Condition</a></td>
      <td class="tg-ktyi">Condition.bodySite</td>
    </tr>
    <tr>
      <td class="tg-0lax">Tumor</td>
      <td class="tg-1wig">Primary Site</td>
      <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-primary-cancer-condition.html">Primary Cancer Condition</a></td>
      <td class="tg-ktyi">Condition.bodySite</td>
    </tr>
    <tr>
      <td class="tg-0lax">Tumor</td>
      <td class="tg-1wig">Recurrence Anatomic Site</td>
     <td class="tg-zzem"><a href="https://hl7.org/fhir/us/mcode/STU4/StructureDefinition-mcode-primary-cancer-condition.html">Primary Cancer Condition</a></td>
      <td class="tg-ktyi">Condition.bodySite when Condition.clinicalStatus = recurrence</td>
    </tr>
  </tbody>
</table>


