---
topic: downloads
---

# {{page-title}}

Packages serve as the principal distribution mechanism for sets of profiles and are the recommended method for resource versioning. The `fhir.onc.ctm` package includes all essential components of this IG.

At this stage, this IG contains two CapabilityStatements as its downloadable conformance artifacts. These describe how the actor systems are expected to implement and interact with each other. Examples will follow in subsequent releases.

This guide does not define its own profiles. Instead, it reuses the profiles published in its package dependencies. These profiles are listed on the {{pagelink:data-mapping}} page.

## Dependencies

This Implementation Guide relies on the following package dependencies:
{{dependencies}}

Ensure that these dependencies are downloaded and integrated into your system prior to implementing the CTM IG.

## Usage
The package provides the conformance resources of this IG, which for instance can be:
* Used as a reference when designing and implementing the actor systems described in the CapabilityStatements.
* Deployed in specialized environments, such as a local FHIR server or validation engine, to ensure compliance and interoperability.
* Combined with the package dependencies to resolve and validate against the profiles that this IG reuses.
* Employed to populate your system with example test data, facilitating development and testing activities.

### Manual Download and Unpacking
Packages can be manually downloaded via the Simplifier interface [here](https://simplifier.net/uscdi-plus-ctm/~guides). Once downloaded, unpack the files for use.

### NPM
The `npm` command can be used for downloading and installing FHIR packages. Documentation is available [here](https://docs.fire.ly/projects/Firely-Terminal/package_management/Using-NPM-instead.html).

### Firely Terminal
Firely Terminal functions as a FHIR package manager and facilitates easy package installation. Installation guidance and usage examples can be found [here](https://simplifier.net/downloads/firely-terminal). 