# winestro-openapi

A proposal for a RESTful JSON API for WINESTRO.Cloud. It would replace or complement the legacy XML API (`wbo-API.php` v24.0).

| File | Content |
|---|---|
| [`PROPOSAL.md`](PROPOSAL.md) | Plan and rationale: gap analysis, design principles, workflows, roadmap, open questions |
| [`openapi.yaml`](openapi.yaml) | OpenAPI 3.1 specification. Every attribute is annotated with its legacy name (`x-legacy`) |
| [`docs/legacy-mapping.md`](docs/legacy-mapping.md) | Generated table that maps new names to XML API and web-app names |
| [`tools/gen-legacy-mapping.rb`](tools/gen-legacy-mapping.rb) | Regenerates the mapping table |

```bash
ruby tools/gen-legacy-mapping.rb          # after editing openapi.yaml
```

To browse the spec, open `openapi.yaml` in any OpenAPI viewer (Swagger Editor, Redocly, Stoplight, the VS Code OpenAPI extension).
