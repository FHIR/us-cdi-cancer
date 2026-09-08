---
topic: cds-hooks-card-guidance
---

## CDS Hooks Card Guidance for USCDI+ CTM {#cds-hooks-card-guidance}

This section provides guidance for how USCDI+ CTM implementations should use CDS Hooks cards in the Provider-initiated Scenario. This guidance does not redefine the CDS Hooks card structure, required fields, rendering model, or response semantics. Those are defined by the [CDS Hooks specification](https://cds-hooks.hl7.org/#cards). Instead, this section defines CTM-specific semantic conventions and recommended usage patterns so that CTM-related CDS Hooks responses are more understandable and more consistent across implementations.

### Relationship to CDS Hooks {#relationship-to-cds-hooks}

CDS Hooks defines the core card model, including:

- The `cards` array in a successful response
- Required card fields such as:
  - `summary`
  - `indicator`
  - `source`
- Optional card content such as:
  - `detail`
  - `links`
  - `suggestions`
  - `selectionBehavior`
  - `overrideReasons`

This IG uses the CDS Hooks structures as defined in the [CDS Hooks specification](https://cds-hooks.hl7.org/#cards) and adds guidance regarding:

- Recommended semantic card categories
- Intended meaning of those categories
- When each category should be used
- Recommended content conventions for CTM workflows

These categories are semantic conventions only. They are not new CDS Hooks card types. This IG does not currently standardize:

- Exact card wording
- The number of cards returned for a given situation
- Trial ranking or scoring language
- Specific trial metadata displayed in cards
- UI rendering behavior
- Workflow implementation details

Those behaviors remain implementation-specific and subject to the [CDS Hooks specification](https://cds-hooks.hl7.org/#cards) and local workflow requirements.

### CTM Card Categories {#ctm-card-categories}

Implementations should retain flexibility to tailor wording, links, workflow actions, and presentation to local workflow needs. However, implementations should use a shared set of semantic card categories so that users and implementers can consistently interpret CTM card meaning across deployments. The following semantic card categories are recommended for USCDI+ CTM the Provider-initiated Scenario:
- Match / Multiple Matches Found
- Missing Information
- No Match

These categories describe the intended meaning of the card content. They do not modify the CDS Hooks card schema.

### Card Usage by Category {#card-usage-by-category}

The following table summarizes when to use each semantic card category and the recommended behavior. These categories describe intended meaning only; they do not modify the CDS Hooks card schema.

<table class="tg">
  <thead>
    <tr>
      <th class="tg-w98d">Category</th>
      <th class="tg-w98d">When to Use</th>
      <th class="tg-w98d">Typical User Meaning</th>
      <th class="tg-w98d">Recommended <code>indicator</code></th>
      <th class="tg-w98d">Recommended Card Behavior</th>
      <th class="tg-w98d">Semantic Expectation</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td class="tg-0lax"><strong>Match / Multiple Matches Found</strong></td>
      <td class="tg-0lax">The service identifies one or more candidate clinical trials using the CTM-relevant data provided.</td>
      <td class="tg-0lax">One or more potential candidate trials were identified; the clinician should review details, links, or follow-up actions.</td>
      <td class="tg-0lax"><code>info</code></td>
      <td class="tg-0lax">
        <ul>
          <li><strong>SHOULD</strong> indicate in <code>summary</code> that matches were found</li>
          <li><strong>SHOULD</strong> explain in <code>detail</code> why the patient may qualify</li>
          <li><strong>SHOULD</strong> use <code>links</code> for trial details, referral, or review apps</li>
          <li><strong>MAY</strong> use <code>suggestions</code> for workflow actions</li>
          <li><strong>MAY</strong> return one summary card for multiple matches, or multiple cards</li>
        </ul>
      </td>
      <td class="tg-0lax">A candidate match only — not a definitive eligibility determination.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><strong>Missing Information</strong></td>
      <td class="tg-0lax">The service cannot perform a meaningful evaluation because required or important CTM-relevant data is missing, incomplete, unavailable, or potentially outdated.</td>
      <td class="tg-0lax">Matching could not be completed reliably; additional information may be required.</td>
      <td class="tg-0lax"><code>warning</code></td>
      <td class="tg-0lax">
        <ul>
          <li><strong>SHOULD</strong> indicate in <code>summary</code> that data is missing or insufficient</li>
          <li><strong>SHOULD</strong> identify missing data categories in <code>detail</code></li>
          <li><strong>MAY</strong> use <code>suggestions</code> to guide follow-up actions</li>
          <li><strong>MAY</strong> use <code>links</code> for workflow support or documentation</li>
        </ul>
      </td>
      <td class="tg-0lax">Evaluation could not be completed with sufficient confidence. <strong>Not to be confused with</strong> No Match: this category means matching was not possible due to missing data, not that matching completed and found nothing.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><strong>No Match</strong></td>
      <td class="tg-0lax">The service completes evaluation using the available CTM data and finds no candidate clinical trial matches.</td>
      <td class="tg-0lax">Matching was attempted and completed; no matches at this time.</td>
      <td class="tg-0lax"><code>info</code></td>
      <td class="tg-0lax">
        <ul>
          <li><strong>SHOULD</strong> state in <code>summary</code> that no matches were found</li>
          <li><strong>MAY</strong> explain in <code>detail</code> that the result reflects currently available data</li>
          <li><strong>MAY</strong> provide <code>links</code> to broader search or review resources</li>
        </ul>
      </td>
      <td class="tg-0lax">Evaluation completed successfully with no matches found. <strong>Not to be confused with</strong> Missing Information: do not use this category when evaluation was limited by missing or incomplete data.</td>
    </tr>
  </tbody>
</table>


For the **Match** category, a single card **MAY** represent one candidate trial or summarize multiple candidate trials, and implementations **MAY** return either one summary card for multiple matches or multiple cards, depending on workflow needs.

### Card Content Conventions {#card-content-conventions}

Across all CTM card categories, implementations **SHOULD** apply the following field conventions.

<table class="tg">
  <thead>
    <tr>
      <th class="tg-w98d">Field</th>
      <th class="tg-w98d">Convention</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td class="tg-0lax"><code>summary</code></td>
      <td class="tg-0lax"><strong>SHOULD</strong> be concise, clinically understandable, action-oriented when appropriate, and readable in compact UI contexts.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><code>detail</code></td>
      <td class="tg-0lax"><strong>SHOULD</strong> provide additional context when appropriate, avoid overstating clinical certainty, use language appropriate for clinical workflow, and clearly distinguish among candidate-match results, missing-data conditions, and completed no-match evaluations.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><code>source.label</code></td>
      <td class="tg-0lax"><strong>SHOULD</strong> clearly identify the CTM service or program generating the card, using stable and recognizable labels so users can distinguish CTM cards from other CDS services.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><code>indicator</code></td>
      <td class="tg-0lax"><code>info</code> — generally appropriate for match and no-match cards.<br><code>warning</code> — generally appropriate for missing-information cards and often for workflow advisories.<br><code>critical</code> — <strong>SHOULD</strong> be used sparingly and reserved for situations requiring immediate attention.<br>Definitions and rendering remain governed by the <a href="https://cds-hooks.hl7.org/#cards">CDS Hooks specification</a>.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><code>links</code></td>
      <td class="tg-0lax">Recommended when users may need access to trial details, CTM review workflows, referral workflows, supporting documentation, or CTM applications / SMART app launches.</td>
    </tr>
    <tr>
      <td class="tg-0lax"><code>suggestions</code></td>
      <td class="tg-0lax">Optional; <strong>SHOULD</strong> only be used when the implementation supports a clear workflow action.</td>
    </tr>
  </tbody>
</table>


### Example CTM CDS Hooks Cards {#example-ctm-cards}

Representative examples of CTM CDS Hooks cards for the Provider-initiated Scenario are maintained on a dedicated page to keep this specification focused on conformance guidance. These examples illustrate recommended semantic usage patterns for the CTM card categories. They are not intended to define the only acceptable representations.

The table below summarizes the available examples and the card category, typical `indicator`, and CDS Hooks features each one demonstrates. See the full, copyable JSON for every example on the {{pagelink:cds-hooks-card-examples, text: example CTM CDS Hooks Cards}} page.

<table class="tg">
  <thead>
    <tr>
      <th class="tg-w98d">Card Category</th>
      <th class="tg-w98d">Typical indicator</th>
      <th class="tg-w98d">Demonstrates</th>
      <th class="tg-w98d">Reference</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td class="tg-0lax">Match / Multiple Matches Found</td>
      <td class="tg-0lax"><code>info</code></td>
      <td class="tg-0lax"><code>summary</code>, <code>detail</code>, <code>source</code>, <code>links</code></td>
      <td class="tg-0lax">{{pagelink:cds-hooks-card-examples, anchor:example-1, text: Example 1}}</td>
    </tr>
    <tr>
      <td class="tg-0lax">Missing Information</td>
      <td class="tg-0lax"><code>warning</code></td>
      <td class="tg-0lax">Distinguishing missing data from a no-match result; <code>links</code> to data requirements</td>
      <td class="tg-0lax">{{pagelink:cds-hooks-card-examples, anchor:example-2, text: Example 2}}</td>
    </tr>
    <tr>
      <td class="tg-0lax">No Match</td>
      <td class="tg-0lax"><code>info</code></td>
      <td class="tg-0lax">A completed evaluation with no candidate matches</td>
      <td class="tg-0lax">{{pagelink:cds-hooks-card-examples, anchor:example-3, text: Example 3}}</td>
    </tr>
  </tbody>
</table>
