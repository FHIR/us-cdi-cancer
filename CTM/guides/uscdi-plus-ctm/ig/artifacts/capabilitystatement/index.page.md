---
topic: CapabilityStatement-index
---

## {{page-title}}

These CapabilityStatements apply primarily to **Sponsor-initiated Trial Matching**, where the **CTM Matching Service** acts as a FHIR client and the **Provider FHIR Server** acts as a FHIR server. They summarize the FHIR requirements for that exchange pattern.

They should not be read as the primary conformance artifacts for **Provider-initiated Trial Matching**, which is a CDS Hooks-based workflow described elsewhere in this guide.

- In **Provider-initiated Trial Matching**, the primary interaction is a **CDS Hooks workflow**. The Provider System acts as the **CDS Client**, discovers the CTM service at `{baseURL}/cds-services`, sends the CDS Hooks request, and receives CDS Hooks cards in response. In this pattern, the CTM service is **not necessarily a FHIR server**, and the main conformance guidance is described in the Provider-intiated Trial Matching narrative, CDS Hooks discovery guidance, prefetch guidance, and example request/response payloads.

- In **Sponsor-initiated Trial Matching**, the primary interaction is a **FHIR RESTful exchange**. The CTM Matching Service acts as the **FHIR client**, and the Provider FHIR Server acts as the **FHIR server**. The CapabilityStatements in this section are primarily intended to describe that pattern. 

Accordingly, the CapabilityStatements below should be read mainly as **Sponsor-Initiated conformance artifacts**. The Provider-initiated scenario remains important, but its primary conformance artifacts are the workflow narrative, CDS Hooks discovery/service examples, prefetch guidance, and CTM card guidance rather than FHIR REST CapabilityStatements. CDS Hooks itself defines the client/service model, discovery endpoint, prefetch mechanism, and card-based response pattern.


<fql>
	from
		CapabilityStatement
	select
		Name: '{{pagelink:CapabilityStatement-' + id + '}}',
		Description: description,
		Canonical: url
	order by
		Name
</fql>
