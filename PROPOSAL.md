# Proposal: WINESTRO REST API v1

| | |
|---|---|
| Status | Draft 1, 2026-12-04 |
| Author | Weingut Gres |
| Spec | [`openapi.yaml`](openapi.yaml) (OpenAPI 3.1) |
| Legacy mapping | [`docs/legacy-mapping.md`](docs/legacy-mapping.md) (generated from the spec) |

## 1. Summary

WINESTRO's XML API (`wbo-API.php`, v24.0) is enough for a basic web shop, but it is too limited
to integrate WINESTRO with a CRM, ERP or fulfilment process. Most day-to-day work
(changing customer data, matching shop orders, issuing invoices, shipping labels, product updates)
is only possible in the web application.

This proposal describes a **resource-oriented JSON/REST API** that:

1. exposes the missing functions of the web app (customers, orders, documents, shipments, products, all **read and write**),
2. fixes the structural problems of the XML API (authentication, error handling, encoding, naming),
3. keeps the **existing internal IDs and legacy codes** so that integrations can migrate step by step and the XML API can keep running unchanged.

## 2. Problems with the current XML API

The following were seen in the v24.0 documentation and while building [`go-winestro`](../go-winestro):

| # | Problem | Example | Consequence |
|---|---|---|---|
| 1 | Credentials in the query string | `?UID=…&apiUSER=…&apiCODE=…` | Secrets end up in proxy and server logs and in browser history |
| 2 | One URL, action as a parameter, GET allowed for writes | `apiACTION=newOrder` via GET | No HTTP semantics, no caching, unsafe retries |
| 3 | Values are double-encoded | `<artikel_nr>6%2B2025</artikel_nr>`, `Ros&amp;eacute;` | Every client must URL-decode and HTML-unescape fields one by one |
| 4 | Serialized PHP arrays in responses | `artikel_nuancen = a:1:{s:8:"Aprikose";…}` | Cannot be read outside PHP |
| 5 | Types are lost in the XML→JSON conversion | Integers arrive as strings, booleans as `1`/`0`/`"true"` | Clients have to coerce every field |
| 6 | Status codes are misused | `204` for "not found", `409` when the change **was** saved but the mail was not sent | The client cannot tell success from failure |
| 7 | No error catalogue | `<fehler><text>Fehler: Keine ID / Parameter übergeben!</text></fehler>` | Errors cannot be handled programmatically |
| 8 | Inconsistent, mixed-language naming | `buchung_start` vs `buchungende`, `Eiwess`, `sechtzehn`, `adr_*` vs `artikel_*` prefixes | Hard to learn, easy to get wrong |
| 9 | Magic integer enums | `adr_kunden_mwst=2`, `zahlungsart=23`, `adr_anredenart=1` | Lookup tables are needed everywhere |
| 10 | Line items as numbered parameters | `positionen=2&wein_id[1]=…&wein_anzahl[1]=…` | Error-prone, cannot be validated |
| 11 | No pagination, no change feed | `getArtikel` returns everything; only products have `artikel_last_modified` | Full syncs on every run |
| 12 | Hidden filtering | `getArtikel` omits inactive products and products without a shop price | Products "disappear" from integrations without notice |
| 13 | Secrets in responses | `getEinstellungen` returns `passwort`, `paypal_pass`, `sumup_secret` … | Security risk |
| 14 | `newOrder` does not create a final order | The order must be matched to a customer by hand in the web app | No end-to-end automation |

## 3. Gap analysis: required functions

| Requirement | XML API today | Web app | Proposed endpoint(s) |
|---|---|---|---|
| Update customer data incl. notes, groups, consents | – (read-only, group-based) | `p=50105&action=edit` | `PATCH /customers/{id}` |
| Search customers (without a group) | `getKundenGruppe` (group required) | `p=50100` | `GET /customers?q=&email=&group_id=` |
| Contacts, delivery addresses, contact history | – | Ansprechpartner, Lieferadressen, Kundenkontakte | `/customers/{id}/contacts`, `/addresses`, `/activities` |
| Create a **final** order for a known customer | `newOrder` (needs manual matching) | `p=50502` | `POST /orders` with `customer_id` or `customer_match` |
| Match a web shop order to a customer | – | "Kunde wechseln", "Neuer Kunde für A.", "Web-Kundendaten übernehmen" | `POST /orders/{id}/assign-customer` |
| Update orders (status, items, addresses, shipping method …) | `setAuftragStatus` (status only) | `p=50501` | `PATCH /orders/{id}`, `/orders/{id}/items` |
| List and search orders (by customer, full text, status, dates) | `getAuftragStatus` (one order, by number) | `p=50500` | `GET /orders?customer_id=&q=&status=&from=&to=` |
| Record payments | – | Zahlungseingangskontrolle | `POST /orders/{id}/payments` |
| Issue invoices, delivery notes, order confirmations, cancellations, credit notes, dunning letters | – | "Druck" tab / Druckmanager | `POST /orders/{id}/documents` |
| Download document PDFs, e-mail documents | – | `latex.*.generate.php`, `p=50601&action=cert_re` | `GET /documents/{id}/pdf`, `POST /documents/{id}/send` |
| Shipping labels and tracking codes | `auftrag_versandlink` (read) | Paketmarken (Shiparound), Paketliste | `POST /orders/{id}/shipments`, `GET /shipments`, `GET /shipments/{id}/label` |
| Create and update products, prices, stock | `addWein` (create only), `getBestand` | `p=50203` | `POST/PATCH /products`, `PUT /products/{id}/prices/{list}`, `POST /products/{id}/stock-movements` |
| Get notified of changes | – | – | Webhooks (`order.created`, `document.created`, `shipment.updated`, …) |

## 4. Design principles

| Topic | Decision |
|---|---|
| Style | Resource-oriented REST over HTTPS, JSON only. Plural nouns, nested at most one level (`/orders/{id}/items`). Business operations that are not CRUD are sub-resources named with a verb (`/assign-customer`, `/send`, `/copy`). |
| Versioning | URL major version (`/v1`), additive changes only within a major version. |
| Auth | `Authorization: Bearer <api-key>` per shop (replaces `UID`/`apiUSER`/`apiCODE`/`apiShopID`). OAuth 2.0 with scopes for third-party apps. |
| Naming | English, `snake_case`. IDs: `id`, foreign keys `<entity>_id`. Booleans are adjectives or `is_`/`has_`. Units are part of the name (`weight_kg`, `acidity_g_l`, `alcohol_percent`). `*_at` = timestamp, `*_date` / `birthday` / `*_until` = date. Related fields are grouped (`billing_address`, `tax`, `sales`, `delivery`, `analysis`, `nutrition` …). |
| Types | Dates in ISO 8601, timestamps in RFC 3339, countries in ISO 3166-1 alpha-2, languages in BCP 47. Money is a decimal **string** (`"12.50"`). Enums are strings, with the legacy codes documented. |
| IDs | **Legacy internal IDs are kept unchanged**: `id_kunden`, `id_auftrag`, `id_weine`, `id_beleg`, `zahlungsart` IDs, `lieferart_id`, `id_preiskategorie`. Integrations can mix the XML API and the new API during migration. |
| Lists | Cursor pagination (`limit`, `cursor` → `meta.next_cursor`), `sort`, `q` full-text search, typed filters, `updated_since` for incremental sync. |
| Updates | `PATCH` with JSON Merge Patch (RFC 7396). Optimistic locking via `ETag` / `If-Match`, which replaces the web app's edit locks ("Eintrag wird bereits bearbeitet"). |
| Safety | `Idempotency-Key` header on all `POST`s (orders, payments, documents, labels must never be created twice on retry). |
| Errors | RFC 9457 Problem Details with a stable `code` and field-level `errors[].pointer`. Correct status codes: 404 not found, 409 state conflict, 412 version conflict, 422 validation. |
| Documents | Issued documents are immutable (GoBD). PDFs are always the archived original. |
| Secrets | Never returned (passwords, payment provider keys). Bank data only with the `customers:read_sensitive` scope. |
| Events | Webhooks signed with HMAC-SHA256, retried with backoff for 24 h. |

## 5. Resource model

```
Customer ─┬─ Contact (Ansprechpartner)
          ├─ DeliveryAddress (Lieferadresse)
          ├─ Activity (Kundenkontakt / Gesprächsnotiz)
          └─ group_ids → CustomerGroup

Order ────┬─ OrderItem (Position) ──→ Product
          ├─ Payment (Zahlungseingang)
          ├─ Document (Beleg) ──→ PDF
          ├─ Shipment (Paketmarke) ──→ Label PDF, tracking
          └─ customer_id → Customer, customer_match (web shop matching)

Product ──┬─ ProductPrice ──→ PriceList (Preiskategorie)
          ├─ ProductStock ──→ Warehouse (Lager)
          ├─ category_id → ProductCategory (Artikelgruppe)
          └─ merchandise_group_ids → MerchandiseGroup (Warengruppe)

Reference data: PaymentMethod, ShippingMethod, Voucher, Employee, ShopSettings
```

## 6. Key workflows

### 6.1 Web shop order → final order (no manual matching)

```http
POST /v1/orders
Idempotency-Key: woo-4896
Content-Type: application/json

{
  "channel": "woocommerce",
  "customer": {
    "first_name": "Max", "last_name": "Mustermann",
    "street": "Ingelheimer Straße", "house_number": "6",
    "postal_code": "55437", "city": "Appenheim", "country": "DE",
    "email": "max@example.org"
  },
  "customer_match": { "strategy": "email", "create_if_missing": true },
  "external_reference": { "id": "4896", "payment_transaction_id": "PAYID-123" },
  "payment_method_id": 4,
  "payments": [{ "amount": "108.00", "transaction_id": "PAYID-123" }],
  "shipping_cost": "8.90",
  "items": [
    { "sku": "6+2025", "quantity": 6 },
    { "type": "custom", "name": "Geschenkverpackung", "quantity": 1, "unit_price": "2.20", "tax_rate": "19.00" }
  ]
}
```

→ `201 Created` with `customer_match.status = "matched"` (or `"differs"` if the submitted address differs
from master data). Orders that could not be matched (`pending`) can be listed with
`GET /orders?customer_match_status=pending` and resolved with `POST /orders/{id}/assign-customer`.

### 6.2 Update customer notes and groups

```http
PATCH /v1/customers/7179
If-Match: "c-7179-v42"
Content-Type: application/merge-patch+json

{ "notes": { "special": "Prefers delivery on Fridays." }, "group_ids": [44, 48, 51] }
```

### 6.3 All orders of a customer, newest first

```http
GET /v1/orders?customer_id=7179&sort=-order_date&limit=20
```

### 6.4 Issue an invoice, e-mail it, download the PDF

```http
POST /v1/orders/2206401/documents
Idempotency-Key: 0b8f…
{ "type": "invoice", "send_email": {} }
```

→ `201` with `{ "id": 13018, "type": "invoice", "number": "2203893", "pdf_url": "…/documents/13018/pdf", … }`

```http
GET /v1/documents/13018/pdf          → application/pdf
```

Delivery notes (`delivery_note`), order confirmations (`order_confirmation`), cancellations (`cancellation`),
credit notes and dunning letters work the same way.

### 6.5 Shipping label with tracking

```http
POST /v1/orders/2206401/shipments
Idempotency-Key: 7c1e…
{
  "carrier": "dpd", "service": "standard",
  "packages": [{ "template_id": "11" }],
  "additional_services": ["age_check_18"],
  "confirm_purchase": true
}
```

→ `201` with `tracking_number`, `tracking_url`, `label_url`. The order's `tracking_url` is set, and status
changes arrive as `shipment.updated` webhooks. Labels created elsewhere can be registered with
`"provider": "external", "tracking_number": "…"`.

### 6.6 Mark a product as sold out until the next vintage

```http
PATCH /v1/products/723
{ "sold_out_until": "2027-03-01" }
```

## 7. Legacy names

Every attribute, parameter and enum in `openapi.yaml` that has a legacy counterpart carries an
`x-legacy` vendor extension:

```yaml
first_name:
  type: [string, 'null']
  x-legacy: { xml: adr_vorname / name, web: name }
TaxType:          # used as customer.tax.type
  enum: [vat_exempt, private, business, flat_rate]
  x-legacy:
    xml: adr_kunden_mwst
    web: mitmwst
    values: { vat_exempt: 0, private: 1, business: 2, flat_rate: 3 }
```

[`docs/legacy-mapping.md`](docs/legacy-mapping.md) is generated from these annotations
(`ruby tools/gen-legacy-mapping.rb`). It lists every operation, enum and attribute with its XML and web-app name.
The annotations are machine-readable, so they can also drive a compatibility layer (XML ⇄ JSON) or code generation.

A few examples of the cleanup:

| Legacy | New | Why |
|---|---|---|
| `adr_vorname` / `name` (web) | `first_name` | `name` in the web app means the *first* name, which is misleading |
| `nname` | `last_name` | |
| `adr_festnetz` / `telefon` | `phone` | |
| `adr_note1..4` | `notes.special`, `notes.contact_1`, `notes.contact_2`, `notes.hot_info` | Named by what they hold (see open question Q3) |
| `adr_anredenart` 0/1/2 | `salutation_format: salutation_first_name \| salutation_last_name \| salutation_only` | |
| `auftrag_status` neu/bearbeitung/erledigt and 0/1/2 | `status: open \| in_progress \| completed` | One vocabulary for reading and writing |
| `auftrag_bezahlt` "bezahlt"/"unbezahlt" | `payment_status: unpaid \| partially_paid \| paid` | |
| `artikel_nr` (URL-encoded), `weinnr`, `artikelnr`, `wein_id[x]` | `sku` | Four names for one thing |
| `artikel_ausgetrunken` | `sold_out_until` | |
| `artikel_zucker` | `analysis.residual_sugar_g_l` | Unit in the name |
| `artikel_nuancen` (PHP-serialized) | `wine.aromas[] {name, image_url}` | |
| `sechs`, `zwoelf`, …, `einundzwanzig_eu` | `shipping_rates[] {zone, bottles, price}` | Data instead of field names |
| Belegtyp 3 / "RE" | `document.type = invoice` | |

## 8. Migration and compatibility

* The XML API v24.0 stays frozen and keeps running. The new API is added next to it.
* IDs are shared, so an integration can switch endpoint by endpoint.
* Order line items, documents and customer master data stay in the existing tables. The API is a new layer
  over the existing business logic (the same code paths the web app uses), not a new data model.
* A compatibility note per legacy action is in the "Operations" table of the mapping document.

## 9. Roadmap

| Phase | Scope | Value |
|---|---|---|
| **1 Read** | Auth (API key), pagination, error format; `GET` customers (+contacts, addresses), orders (search, filters), documents + PDF, products, reference data | Reporting, CRM sync, customer self-service ("my invoices") |
| **2 Core writes** | `PATCH` customers / contacts / addresses / activities; `POST /orders` with customer matching, `assign-customer`; order and item updates; payments; issuing and e-mailing documents; idempotency, ETags | Fully automated shop → invoice process |
| **3 Logistics and catalog** | Shipments (Shiparound + external tracking), product create/update, prices, stock movements; webhooks | Fulfilment integration, PIM sync |
| **4 Extensions** | OAuth for third-party apps, rooms/bookings (`getZimmer*`), news, POS, loading lists, cellar book | Feature parity with the XML API, ecosystem |

## 10. Open questions and assumptions

**For WINESTRO (vendor):**

* **Q1** Is the order ID (`id_auftrag`) always identical to the displayed order number (Au-Nr)? In the samples it was. The spec assumes it is, and uses one `id`.
* **Q2** Is there an internal document ID (`id_beleg`) for every document type, including delivery notes and dunning letters, or only for invoices and cancellations?
* **Q3** How do `adr_note1..4` (XML) map to the web app's single `notiz` field and the customer card lines "Besonderheiten / Ansp. 1 / Ansp. 2 / HotInfo"? The spec assumes `note1 = Besonderheiten`.
* **Q4** Exact semantics of `gesamtrabatt` (amount or percent) and `zahlung_kosten` vs `gebuehr` in `newOrder`.
* **Q5** Can Shiparound labels be bought for a tenant through an API, and do tracking status updates arrive as push events?
* **Q6** Which numeric status values exist for orders internally ("Bearbeitet & Unbezahlt" and "Packliste" look like derived states)?
* **Q7** Is product activation (`active`) a separate flag, or derived from "has a price + not sold out"?

**Internal (Weingut Gres):**

* **Q8** Is this proposal for WINESTRO to implement, or should we also build an interim **facade** ourselves?
  A facade can cover the read side with the XML API. Write operations would need the web app's form
  endpoints, which is fragile and outside the supported interface. We do not recommend that.
* **Q9** Which phase-2 workflows matter most (shop order automation, invoices, labels)? This sets the order in which we ask for them.

## Appendix: how this was researched

* XML API documentation v24.0 (`nephele-s5.de/xml/docs/xml_24.0.php`): all actions, parameters and response fields.
* `go-winestro`: real responses (`testdata/*.xml`) and decoding issues (URL-encoded SKUs, HTML entities, timestamps).
* The web application (read-only browsing): the customer card and edit form, contacts, delivery addresses,
  contact history, order list filters, order detail (items, documents, print, labels, payments),
  shipping labels and the package list, and the product edit form.
  Form field names were taken from the HTML forms and are listed as `web` names.
