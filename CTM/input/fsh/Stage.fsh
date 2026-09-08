// ===============================================================
// Data Class: Stage
//   - Cancer Stage
//   - TNM Stage Group
//   - TNM Primary Tumor Category
//   - TNM Regional Nodes Category
//   - TNM Distant Metastases Category
// ===============================================================

// ---------------------------------------------------------------
// Cancer Stage Example
// ---------------------------------------------------------------
Instance: binet-stage-group-B
InstanceOf: CancerStage
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-cancer-stage"
* status = #final
* category = $observation-category#laboratory
* code = $Thesaurus.owl#C141212 "Binet Stage"
* subject = Reference(Patient/example)
* focus = Reference(Condition/primary-cancer-condition-cll)
* effectiveDateTime = "2021-04-01"
* performer = Reference(Practitioner/us-core-practitioner-kyle-anydoc)
* valueCodeableConcept = $Thesaurus.owl#C80135 "Binet Stage B"
* method = $sct#1149099005 "Binet staging classification for chronic lymphocytic leukemia (tumor staging)"
* derivedFrom = Reference(Observation/lab-result-observation-hemoglobin)

// ---------------------------------------------------------------
// TNM Primary Tumor Category Example
// ---------------------------------------------------------------
Instance: tnm-clinical-primary-tumor-category-jenny-m
InstanceOf: TNMPrimaryTumorCategory
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-tnm-primary-tumor-category"
* status = #final
* category = $observation-category#imaging "Imaging"
* code = $sct#399504009 "cT category"
* subject = Reference(Patient/example)
* effectiveDateTime = "2018-03-16"
* performer = Reference(Practitioner/us-core-practitioner-owen-oncologist)
* valueCodeableConcept = $sct#1228938002 "American Joint Committee on Cancer cT3 (qualifier value)"
* method = $sct#897275008 "American Joint Commission on Cancer, Cancer Staging Manual, 8th edition neoplasm staging system (tumor staging)"

// ---------------------------------------------------------------
// TNM Regional Nodes Category Example
// ---------------------------------------------------------------
Instance: tnm-clinical-regional-nodes-category-jenny-m
InstanceOf: TNMRegionalNodesCategory
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-tnm-regional-nodes-category"
* status = #final
* category = $observation-category#imaging "Imaging"
* code = $sct#399534004 "cN category"
* subject = Reference(Patient/example)
* effectiveDateTime = "2018-03-16"
* performer = Reference(Practitioner/us-core-practitioner-owen-oncologist)
* valueCodeableConcept = $sct#1229967007 "American Joint Committee on Cancer cN0 (qualifier value)"
* method = $sct#897275008 "American Joint Commission on Cancer, Cancer Staging Manual, 8th edition neoplasm staging system (tumor staging)"

// ---------------------------------------------------------------
// TNM Distant Metastases Category Example
// ---------------------------------------------------------------
Instance: tnm-clinical-distant-metastases-category-jenny-m
InstanceOf: TNMDistantMetastasesCategory
Usage: #example
* meta.profile = "http://hl7.org/fhir/us/mcode/StructureDefinition/mcode-tnm-distant-metastases-category"
* status = #final
* category = $observation-category#imaging "Imaging"
* code = $sct#399387003 "cM category"
* subject = Reference(Patient/example)
* effectiveDateTime = "2018-03-16"
* performer = Reference(Practitioner/us-core-practitioner-owen-oncologist)
* valueCodeableConcept = $sct#1229901006 "American Joint Committee on Cancer cM0 (qualifier value)"
* method = $sct#897275008 "American Joint Commission on Cancer, Cancer Staging Manual, 8th edition neoplasm staging system (tumor staging)"
