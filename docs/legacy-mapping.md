# Legacy name mapping

> Generated from the `x-legacy` annotations in `openapi.yaml` by `tools/gen-legacy-mapping.rb` — do not edit by hand.

* **XML** = name in the XML API v24.0 (`wbo-API.php`), request parameter or response element.
* **Web** = form field / parameter name in the web application (`program.php`).
* **Values** = new enum value = legacy code.

## Operations

| Method | Path | XML action | Web app |
|---|---|---|---|
| GET | `/customers` | getKundenGruppe / getAdr | program.php?p=50100 (Kundenliste) |
| POST | `/customers` |  | program.php?p=50105 (Neuer Kunde) |
| GET | `/customers/{customer_id}` |  | program.php?p=50104&id_kunden={customer_id} |
| PATCH | `/customers/{customer_id}` |  | program.php?p=50105&id_kunden={customer_id}&action=edit |
| GET | `/customers/{customer_id}/contacts` |  |  |
| POST | `/customers/{customer_id}/contacts` |  | kunden.info.ansprechpartner.shadow.php |
| GET | `/customers/{customer_id}/contacts/{contact_id}` |  |  |
| PATCH | `/customers/{customer_id}/contacts/{contact_id}` |  |  |
| DELETE | `/customers/{customer_id}/contacts/{contact_id}` |  |  |
| GET | `/customers/{customer_id}/addresses` |  |  |
| POST | `/customers/{customer_id}/addresses` |  | kunden.edit.liefer.shadow.php?action=new |
| GET | `/customers/{customer_id}/addresses/{address_id}` |  |  |
| PATCH | `/customers/{customer_id}/addresses/{address_id}` |  |  |
| DELETE | `/customers/{customer_id}/addresses/{address_id}` |  |  |
| GET | `/customers/{customer_id}/activities` |  |  |
| POST | `/customers/{customer_id}/activities` |  |  |
| GET | `/customer-groups` | getAdrGrp |  |
| GET | `/orders` |  | program.php?p=50500 (Auftragsliste) |
| POST | `/orders` | newOrder | program.php?p=50502 (Neuer Auftrag) |
| GET | `/orders/{order_id}` | getAuftragStatus | program.php?p=50501&id_auftrag={order_id} |
| PATCH | `/orders/{order_id}` | setAuftragStatus |  |
| DELETE | `/orders/{order_id}` |  |  |
| GET | `/orders/{order_id}/items` |  |  |
| POST | `/orders/{order_id}/items` |  |  |
| PATCH | `/orders/{order_id}/items/{item_id}` |  |  |
| DELETE | `/orders/{order_id}/items/{item_id}` |  | auftrag_aktion(action=kill) |
| POST | `/orders/{order_id}/assign-customer` |  | Kunde wechseln (p=50530) / Neuer Kunde für A. (p=50105&notice=auftrag) / Web-Kundendaten übernehmen (action=webuebernahme) |
| PUT | `/orders/{order_id}/withdrawal` | setAuftragStatus (auftrag_status_art = 1) |  |
| POST | `/orders/{order_id}/copy` |  | program.php?p=50505 |
| GET | `/orders/{order_id}/payments` |  |  |
| POST | `/orders/{order_id}/payments` |  | auftrag.zahlung.shadow.php |
| DELETE | `/orders/{order_id}/payments/{payment_id}` |  |  |
| GET | `/orders/{order_id}/documents` |  |  |
| POST | `/orders/{order_id}/documents` |  | Druck tab / Druckmanager (p=50511), latex.rechnung.generate.php, latex.storno.generate.php |
| GET | `/documents` |  |  |
| GET | `/documents/{document_id}` |  |  |
| GET | `/documents/{document_id}/pdf` |  |  |
| POST | `/documents/{document_id}/send` |  | program.php?p=50601&action=cert_re&re_id_bel={document_id} |
| GET | `/orders/{order_id}/shipments` |  |  |
| POST | `/orders/{order_id}/shipments` |  | auftrag.dokumente.paketmarken.php |
| GET | `/shipments` |  | program.php?p=50634 |
| GET | `/shipments/{shipment_id}` |  |  |
| DELETE | `/shipments/{shipment_id}` |  |  |
| GET | `/shipments/{shipment_id}/label` |  |  |
| GET | `/products` | getArtikel / getWines / getArtikelDetail | program.php?p=50200 |
| POST | `/products` | addWein | program.php?p=50203&action=new |
| GET | `/products/{product_id}` |  |  |
| PATCH | `/products/{product_id}` |  |  |
| GET | `/products/{product_id}/prices` |  |  |
| PUT | `/products/{product_id}/prices/{price_list_id}` |  |  |
| DELETE | `/products/{product_id}/prices/{price_list_id}` |  |  |
| GET | `/products/{product_id}/stock` | getBestand |  |
| POST | `/products/{product_id}/stock-movements` |  | program.php?p=50705&vorgang=1 |
| GET | `/product-categories` | getArtikelGruppen / getWineGroups | program.php?p=50401 |
| GET | `/merchandise-groups` | getWarengruppen / getWarengruppenKategorien | program.php?p=50430 |
| GET | `/price-lists` |  | program.php?p=50402 |
| GET | `/warehouses` |  |  |
| GET | `/vouchers` | getGutscheine |  |
| GET | `/payment-methods` |  |  |
| GET | `/shipping-methods` |  |  |
| GET | `/employees` |  |  |
| GET | `/shop-settings` | getEinstellungen |  |
| POST | `/newsletter/double-opt-ins` | sendDoi |  |

## Enumerations

| Enum | Values | XML | Web | Legacy codes |
|---|---|---|---|---|
| `SalutationFormat` | `salutation_first_name`, `salutation_last_name`, `salutation_only` | adr_anredenart | siekunde | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |
| `CustomerStatus` | `active`, `archived` |  | Als Karteileiche markieren |  |
| `TaxType` | `vat_exempt`, `private`, `business`, `flat_rate` | adr_kunden_mwst | mitmwst | `vat_exempt`=0, `private`=1, `business`=2, `flat_rate`=3 |
| `ActivityChannel` | `phone`, `email`, `in_person`, `note`, `letter`, `other` |  | art | `phone`=0, `email`=1, `in_person`=2, `note`=3, `letter`=4, `other`=5 |
| `OrderStatus` | `open`, `in_progress`, `completed` | auftrag_status (read) / auftrag_status (setAuftragStatus) | status | `open`=neu / 0 / unbearbeitet, `in_progress`=bearbeitung / 1 / packliste, `completed`=erledigt / 2 |
| `PaymentStatus` | `unpaid`, `partially_paid`, `paid` | auftrag_bezahlt |  | `unpaid`=unbezahlt, `paid`=bezahlt |
| `OrderChannel` | `backoffice`, `pos`, `webshop`, `winestro_shop`, `woocommerce`, `shopify`, `import`, `api` |  | auftrags_view (kasse / webshop), WOOID in order note |  |
| `OrderType` | `sale`, `commission`, `reservation`, `purchase`, `room_booking` | zimmer_auftrag (room_booking) | auftrags_view | `sale`=verkauf, `commission`=provision, `reservation`=reservierung, `purchase`=lieferant |
| `CustomerMatchStatus` | `matched`, `differs`, `pending` |  |  |  |
| `DocumentType` | `quote`, `order_confirmation`, `delivery_note`, `invoice`, `cancellation`, `credit_note`, `dunning_1`, `dunning_2`, `dunning_3` |  | belegstatus / Druck-Kürzel | `quote`=5 / AN, `order_confirmation`=1 / AB, `delivery_note`=2 / LI, `invoice`=3 / RE, `cancellation`=-3 / ST, `credit_note`=4 / GU, `dunning_1`=M1, `dunning_2`=M2, `dunning_3`=M3 |
| `Carrier` | `dhl`, `dpd`, `ups`, `gls`, `hermes`, `other` |  | shipment_carrier / paketmarken_carrier |  |
| `ShipmentStatus` | `label_created`, `picked_up`, `in_transit`, `out_for_delivery`, `delivered`, `notification`, `exception`, `not_delivered`, `cancelled` |  | paketmarken_status | `label_created`=Label erstellt, `picked_up`=abgeholt, `in_transit`=Transit, `out_for_delivery`=in Zustellung, `notification`=Benachrichtigung, `exception`=Ausnahme, `not_delivered`=nicht zugestellt |

## Schemas

### Postal

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `company` | string | `adr_firma / firma` | `firma` |  |  |
| `street` | string | `adr_str / strasse` | `strasse` |  |  |
| `house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `city` | string | `adr_ort / ort` | `ort` |  |  |
| `country` | string | `adr_land / land` | `land` |  |  |

### PersonName

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `title` | string | `titel` | `titel` |  |  |
| `first_name` | string | `adr_vorname / name` | `name` |  |  |
| `last_name` | string | `adr_nachname / nname` | `nname` |  |  |

### Consent

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `granted` | boolean |  |  |  |  |
| `note` | string |  |  |  |  |
| `updated_at` | string (date-time) |  |  |  | read-only |

### Customer

_Legacy: XML: getKundenGruppe item (adr_*) · Web: kunden.edit (p=50105)_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `adr_id` | `id_kunden` |  | read-only |
| `number` | string | `adr_nr` | `knnr / kundennr` |  |  |
| `status` | CustomerStatus |  | `Als Karteileiche markieren` |  |  |
| `search_name` | string |  | `suchname` |  |  |
| `salutation` | string | `adr_anrede` | `anrede` |  |  |
| `salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `address_salutation_below_company` | boolean |  | `a_anrede_unter_firma` |  |  |
| `title` | string |  | `titel` |  |  |
| `first_name` | string | `adr_vorname` | `name` |  |  |
| `last_name` | string | `adr_nachname` | `nname` |  |  |
| `company` | string | `adr_firma` | `firma` |  |  |
| `billing_address` | Postal |  |  |  |  |
| `email` | string (email) | `adr_email` | `mail` |  |  |
| `phone` | string | `adr_festnetz` | `telefon` |  |  |
| `business_phone` | string |  | `tele_gew` |  |  |
| `mobile` | string | `adr_mobil` | `handy` |  |  |
| `fax` | string | `adr_fax` | `fax` |  |  |
| `website` | string (uri) | `adr_www` | `page` |  |  |
| `birthday` | string (date) | `geburtstag (newOrder)` | `geburtstag_block` |  |  |
| `language` | string |  | `sprache` | `de`=1, `en`=2, `nl`=3, `fr`=4, `it`=5, `da`=6, `sv`=7, `es`=8, `pl`=17 |  |
| `customer_since` | string (date) |  | `kunde_seit` |  |  |
| `notes` | object |  |  |  |  |
| `notes.special` | string | `adr_note1` | `notiz` |  |  |
| `notes.contact_1` | string | `adr_note2` |  |  |  |
| `notes.contact_2` | string | `adr_note3` |  |  |  |
| `notes.hot_info` | string | `adr_note4` |  |  |  |
| `order_warning` | string |  | `warnhinweis_auftrag` |  |  |
| `color_code` | string |  | `farbcode` |  |  |
| `interest_score` | integer |  | `regel_interesse` |  |  |
| `potential_score` | integer |  | `regel_potential` |  |  |
| `statistical_category` | string |  | `wbo_firma_klasse` | `end_customer`=21, `gastronomy`=1, `food_retail`=2, `specialist_retail`=3, `other_business`=4, `export`=5 |  |
| `revenue_target` | object |  |  |  |  |
| `revenue_target.amount` | Amount |  | `umsatzziel` |  |  |
| `revenue_target.period_days` | integer |  | `umsatzziel_tage` |  |  |
| `roles` | object |  |  |  |  |
| `roles.supplier` | boolean |  | `lieferant` |  |  |
| `roles.producer` | boolean |  | `produzent` |  |  |
| `roles.lessor` | boolean |  | `verpacht` |  |  |
| `roles.template` | boolean |  | `vorlage` |  |  |
| `campaign_id` | integer |  | `id_kampagne` |  |  |
| `group_ids` | array<integer> |  | `KG{id} checkboxes` |  |  |
| `identifiers` | object |  |  |  |  |
| `identifiers.debtor_number` | string |  | `debitornr` |  |  |
| `identifiers.creditor_number` | string |  | `kreditornr` |  |  |
| `identifiers.supplier_number` | string |  | `lieferantennummer` |  |  |
| `identifiers.gln` | string |  | `gln` |  |  |
| `identifiers.routing_id` | string |  | `leitwegid` |  |  |
| `tax` | object |  |  |  |  |
| `tax.type` | TaxType | `adr_kunden_mwst` | `mitmwst` | `vat_exempt`=0, `private`=1, `business`=2, `flat_rate`=3 |  |
| `tax.vat_id` | string |  | `kunden_ust_id` |  |  |
| `tax.excise_number` | string |  | `verbrauchssteuernummer` |  |  |
| `tax.excise_warehouse_number` | string |  | `verbrauchssteuerlagernummer` |  |  |
| `tax.eori` | string |  | `eori` |  |  |
| `tax.sparkling_wine_tax_exempt` | boolean |  | `sektsteuer_befreit` |  |  |
| `tax.spirits_tax_exempt` | boolean |  | `branntweinsteuer_befreit` |  |  |
| `sales` | object |  |  |  |  |
| `sales.price_list_id` | integer | `adr_id_preiskategorie` | `id_preiskategorie` |  |  |
| `sales.secondary_price_list_ids` | array<integer> |  | `id_preiskategorie_2 / id_preiskategorie_3` |  |  |
| `sales.payment_method_id` | integer | `adr_id_zahlungsart` | `zahlungsart` |  |  |
| `sales.discount_percent` | string | `adr_rabatt` | `rabatt` |  |  |
| `sales.discount_reason` | string |  | `kunden_rabattgrund` |  |  |
| `sales.volume_discount_id` | integer |  | `preisstaffel_id` |  |  |
| `sales.payment_terms` | object |  |  |  |  |
| `sales.payment_terms.due_days` | integer |  | `zahlziel1` |  |  |
| `sales.payment_terms.cash_discount_percent` | string |  | `skonto` |  |  |
| `sales.payment_terms.cash_discount_days` | integer |  | `skontozahlziel` |  |  |
| `sales.email_invoices` | boolean |  | `auto_re_mail` |  |  |
| `sales.blocking_behavior` | string |  | `sperrverhalten` | `system_default`=0, `until_invoice_paid`=1, `never`=-1 |  |
| `sales.delivery_blocked` | boolean |  | `liefersperre` |  |  |
| `delivery` | object |  |  |  |  |
| `delivery.shipping_method_id` | integer |  | `lieferart_id_kunde` |  |  |
| `delivery.warehouse_id` | integer |  | `id_lager_kunde` |  |  |
| `delivery.preferred_time` | string |  | `lieferzeit` |  |  |
| `delivery.note` | string |  | `lieferhinweis_ladeliste` |  |  |
| `delivery.parcel_note` | string |  | `care_of` |  |  |
| `delivery.notify_before_delivery` | boolean |  | `avisieren` |  |  |
| `delivery.opening_hours` | string |  | `oeffnungszeiten` |  |  |
| `bank_account` | object |  |  |  |  |
| `bank_account.holder` | string | `ktoInh` | `ktname` |  |  |
| `bank_account.iban` | string | `iban` | `iban` |  |  |
| `bank_account.bic` | string | `bic` | `bic` |  |  |
| `bank_account.bank_name` | string |  | `bname` |  |  |
| `bank_account.mandate_reference` | string |  | `mandatref` |  |  |
| `bank_account.debit_lead_days` | integer |  | `bankeinzug_tage` |  |  |
| `consents` | object |  |  |  |  |
| `consents.email` | Consent | `adr_newsletter_aktiv` | `newsletter_ok / newsletter_ok_notiz` |  |  |
| `consents.letter` | Consent |  | `brief_ok / brief_ok_notiz` |  |  |
| `consents.fax` | Consent |  | `fax_ok / fax_ok_notiz` |  |  |
| `consents.phone` | Consent |  | `tel_ok / tel_ok_notiz` |  |  |
| `consents.conversation_notes` | Consent |  | `gespraechnotiz_ok / gespraechnotiz_ok_notiz` |  |  |
| `first_contact` | string |  | `erstkontakt` |  |  |
| `data_source` | string |  | `datenherkunft` |  |  |
| `delivery_addresses` | array<DeliveryAddress> |  |  |  | read-only |
| `contacts` | array<Contact> |  |  |  | read-only |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) |  |  |  | read-only |

### CustomerCreate

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `adr_id` | `id_kunden` |  | read-only |
| `number` | string | `adr_nr` | `knnr / kundennr` |  |  |
| `status` | CustomerStatus |  | `Als Karteileiche markieren` |  |  |
| `search_name` | string |  | `suchname` |  |  |
| `salutation` | string | `adr_anrede` | `anrede` |  |  |
| `salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `address_salutation_below_company` | boolean |  | `a_anrede_unter_firma` |  |  |
| `title` | string |  | `titel` |  |  |
| `first_name` | string | `adr_vorname` | `name` |  |  |
| `last_name` | string | `adr_nachname` | `nname` |  |  |
| `company` | string | `adr_firma` | `firma` |  |  |
| `billing_address` | Postal |  |  |  |  |
| `email` | string (email) | `adr_email` | `mail` |  |  |
| `phone` | string | `adr_festnetz` | `telefon` |  |  |
| `business_phone` | string |  | `tele_gew` |  |  |
| `mobile` | string | `adr_mobil` | `handy` |  |  |
| `fax` | string | `adr_fax` | `fax` |  |  |
| `website` | string (uri) | `adr_www` | `page` |  |  |
| `birthday` | string (date) | `geburtstag (newOrder)` | `geburtstag_block` |  |  |
| `language` | string |  | `sprache` | `de`=1, `en`=2, `nl`=3, `fr`=4, `it`=5, `da`=6, `sv`=7, `es`=8, `pl`=17 |  |
| `customer_since` | string (date) |  | `kunde_seit` |  |  |
| `notes` | object |  |  |  |  |
| `notes.special` | string | `adr_note1` | `notiz` |  |  |
| `notes.contact_1` | string | `adr_note2` |  |  |  |
| `notes.contact_2` | string | `adr_note3` |  |  |  |
| `notes.hot_info` | string | `adr_note4` |  |  |  |
| `order_warning` | string |  | `warnhinweis_auftrag` |  |  |
| `color_code` | string |  | `farbcode` |  |  |
| `interest_score` | integer |  | `regel_interesse` |  |  |
| `potential_score` | integer |  | `regel_potential` |  |  |
| `statistical_category` | string |  | `wbo_firma_klasse` | `end_customer`=21, `gastronomy`=1, `food_retail`=2, `specialist_retail`=3, `other_business`=4, `export`=5 |  |
| `revenue_target` | object |  |  |  |  |
| `revenue_target.amount` | Amount |  | `umsatzziel` |  |  |
| `revenue_target.period_days` | integer |  | `umsatzziel_tage` |  |  |
| `roles` | object |  |  |  |  |
| `roles.supplier` | boolean |  | `lieferant` |  |  |
| `roles.producer` | boolean |  | `produzent` |  |  |
| `roles.lessor` | boolean |  | `verpacht` |  |  |
| `roles.template` | boolean |  | `vorlage` |  |  |
| `campaign_id` | integer |  | `id_kampagne` |  |  |
| `group_ids` | array<integer> |  | `KG{id} checkboxes` |  |  |
| `identifiers` | object |  |  |  |  |
| `identifiers.debtor_number` | string |  | `debitornr` |  |  |
| `identifiers.creditor_number` | string |  | `kreditornr` |  |  |
| `identifiers.supplier_number` | string |  | `lieferantennummer` |  |  |
| `identifiers.gln` | string |  | `gln` |  |  |
| `identifiers.routing_id` | string |  | `leitwegid` |  |  |
| `tax` | object |  |  |  |  |
| `tax.type` | TaxType | `adr_kunden_mwst` | `mitmwst` | `vat_exempt`=0, `private`=1, `business`=2, `flat_rate`=3 |  |
| `tax.vat_id` | string |  | `kunden_ust_id` |  |  |
| `tax.excise_number` | string |  | `verbrauchssteuernummer` |  |  |
| `tax.excise_warehouse_number` | string |  | `verbrauchssteuerlagernummer` |  |  |
| `tax.eori` | string |  | `eori` |  |  |
| `tax.sparkling_wine_tax_exempt` | boolean |  | `sektsteuer_befreit` |  |  |
| `tax.spirits_tax_exempt` | boolean |  | `branntweinsteuer_befreit` |  |  |
| `sales` | object |  |  |  |  |
| `sales.price_list_id` | integer | `adr_id_preiskategorie` | `id_preiskategorie` |  |  |
| `sales.secondary_price_list_ids` | array<integer> |  | `id_preiskategorie_2 / id_preiskategorie_3` |  |  |
| `sales.payment_method_id` | integer | `adr_id_zahlungsart` | `zahlungsart` |  |  |
| `sales.discount_percent` | string | `adr_rabatt` | `rabatt` |  |  |
| `sales.discount_reason` | string |  | `kunden_rabattgrund` |  |  |
| `sales.volume_discount_id` | integer |  | `preisstaffel_id` |  |  |
| `sales.payment_terms` | object |  |  |  |  |
| `sales.payment_terms.due_days` | integer |  | `zahlziel1` |  |  |
| `sales.payment_terms.cash_discount_percent` | string |  | `skonto` |  |  |
| `sales.payment_terms.cash_discount_days` | integer |  | `skontozahlziel` |  |  |
| `sales.email_invoices` | boolean |  | `auto_re_mail` |  |  |
| `sales.blocking_behavior` | string |  | `sperrverhalten` | `system_default`=0, `until_invoice_paid`=1, `never`=-1 |  |
| `sales.delivery_blocked` | boolean |  | `liefersperre` |  |  |
| `delivery` | object |  |  |  |  |
| `delivery.shipping_method_id` | integer |  | `lieferart_id_kunde` |  |  |
| `delivery.warehouse_id` | integer |  | `id_lager_kunde` |  |  |
| `delivery.preferred_time` | string |  | `lieferzeit` |  |  |
| `delivery.note` | string |  | `lieferhinweis_ladeliste` |  |  |
| `delivery.parcel_note` | string |  | `care_of` |  |  |
| `delivery.notify_before_delivery` | boolean |  | `avisieren` |  |  |
| `delivery.opening_hours` | string |  | `oeffnungszeiten` |  |  |
| `bank_account` | object |  |  |  |  |
| `bank_account.holder` | string | `ktoInh` | `ktname` |  |  |
| `bank_account.iban` | string | `iban` | `iban` |  |  |
| `bank_account.bic` | string | `bic` | `bic` |  |  |
| `bank_account.bank_name` | string |  | `bname` |  |  |
| `bank_account.mandate_reference` | string |  | `mandatref` |  |  |
| `bank_account.debit_lead_days` | integer |  | `bankeinzug_tage` |  |  |
| `consents` | object |  |  |  |  |
| `consents.email` | Consent | `adr_newsletter_aktiv` | `newsletter_ok / newsletter_ok_notiz` |  |  |
| `consents.letter` | Consent |  | `brief_ok / brief_ok_notiz` |  |  |
| `consents.fax` | Consent |  | `fax_ok / fax_ok_notiz` |  |  |
| `consents.phone` | Consent |  | `tel_ok / tel_ok_notiz` |  |  |
| `consents.conversation_notes` | Consent |  | `gespraechnotiz_ok / gespraechnotiz_ok_notiz` |  |  |
| `first_contact` | string |  | `erstkontakt` |  |  |
| `data_source` | string |  | `datenherkunft` |  |  |
| `delivery_addresses` | array<DeliveryAddress> |  |  |  | read-only |
| `contacts` | array<Contact> |  |  |  | read-only |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) |  |  |  | read-only |

### Contact

_Legacy: Web: kunden.info.ansprechpartner.shadow.php_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  | read-only |
| `salutation` | string |  | `anrede` |  |  |
| `salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `title` | string |  | `titel` |  |  |
| `first_name` | string |  | `name` |  |  |
| `last_name` | string |  | `nname` |  |  |
| `role` | string |  | `notiz` |  |  |
| `is_primary` | boolean |  | `hauptkontakt` |  |  |
| `is_invoice_recipient` | boolean |  | `std_re_empf` |  |  |
| `birthday` | string (date) |  | `geburtstag` |  |  |
| `email` | string (email) |  | `email` |  |  |
| `phone` | string |  | `tele` |  |  |
| `mobile` | string |  | `handy` |  |  |
| `fax` | string |  | `fax` |  |  |
| `newsletter_consent` | Consent |  | `newsletter_ok / newsletter_ok_notiz` |  |  |

### DeliveryAddress

_Legacy: Web: kunden.edit.liefer.shadow.php_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `title` | string | `titel` | `titel` |  |  |
| `first_name` | string | `adr_vorname / name` | `name` |  |  |
| `last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `company` | string | `adr_firma / firma` | `firma` |  |  |
| `street` | string | `adr_str / strasse` | `strasse` |  |  |
| `house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `city` | string | `adr_ort / ort` | `ort` |  |  |
| `country` | string | `adr_land / land` | `land` |  |  |
| `id` | integer |  |  |  | read-only |
| `address_salutation_below_company` | boolean |  | `a_anrede_unter_firma` |  |  |
| `is_default` | boolean |  | `standard_li` |  |  |
| `is_parcel_locker` | boolean |  | `is_packstation` |  |  |
| `gln` | string |  | `gln` |  |  |
| `phone` | string |  | `telefon` |  |  |
| `mobile` | string |  | `mobil` |  |  |
| `email` | string (email) |  | `email` |  |  |
| `preferred_time` | string |  | `lieferzeit` |  |  |
| `parcel_note` | string |  | `care_of` |  |  |

### Activity

_Legacy: Web: gsp_* (Kundenkontakte)_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  | read-only |
| `occurred_at` | string (date-time) |  | `gsp_datum + gsp_uhr` |  |  |
| `duration_minutes` | integer |  | `gsp_zeit` |  |  |
| `channel` | ActivityChannel |  | `art` | `phone`=0, `email`=1, `in_person`=2, `note`=3, `letter`=4, `other`=5 |  |
| `category` | string |  | `gsp_konto` | `other`=0, `acquisition`=1, `support`=2, `note`=3 |  |
| `employee_id` | integer |  | `id_mitarbeiter` |  |  |
| `contact_id` | integer |  | `ansprechpartner_id` |  |  |
| `internal` | boolean |  | `ansprechpartner_id = -1` |  |  |
| `text` | string |  | `gsp_notiz` |  |  |
| `pinned` | boolean |  | `fixieren` |  |  |
| `create_follow_up_task` | boolean |  | `termin_anlegen` |  | write-only |

### CustomerGroup

_Legacy: XML: getAdrGrp item_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `grp_nr` |  |  |  |
| `name` | string | `grp_name` |  |  |  |
| `description` | string | `grp_beschreibung` |  |  |  |
| `category_id` | integer |  | `id_kundengruppen_kate` |  |  |
| `active` | boolean |  |  |  |  |

### Withdrawal

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `withdrawn` | boolean | `auftrag_widerruf_status / auftrag_status (art 1)` |  |  |  |
| `within_period` | boolean | `auftrag_widerruf_in_frist` |  |  | read-only |
| `info` | string | `widerruf_info` |  |  |  |
| `ip_address` | string | `widerruf_ip` |  |  |  |
| `send_confirmation` | boolean | `send_widerruf_mail` |  |  | write-only |
| `withdrawn_at` | string (date-time) |  |  |  | read-only |

### OrderTotals

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `currency` | string |  |  |  |  |
| `net` | Amount |  |  |  |  |
| `gross` | Amount | `auftrag_betrag` |  |  |  |
| `taxes` | array<object> |  |  |  |  |
| `taxes[].rate` | Amount |  |  |  |  |
| `taxes[].net` | Amount |  |  |  |  |
| `taxes[].tax` | Amount |  |  |  |  |
| `discount` | Amount |  |  |  |  |
| `shipping` | Amount |  |  |  |  |
| `paid` | Amount |  |  |  |  |
| `outstanding` | Amount |  |  |  |  |
| `bottle_count` | number |  | `Gesamt (Fl)` |  |  |
| `weight_kg` | number |  |  |  |  |

### Order

_Legacy: XML: newOrder / getAuftragStatus · Web: auftrag (p=50501)_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `auftragnummer / nr` | `id_auftrag (Au-Nr)` |  | read-only |
| `customer_id` | integer |  | `id_kunden` |  |  |
| `customer_match` | object |  |  |  | read-only |
| `customer_match.status` | CustomerMatchStatus |  |  |  |  |
| `customer_match.submitted_customer` | OrderCustomerData |  |  |  |  |
| `status` | OrderStatus | `auftrag_status (read) / auftrag_status (setAuftragStatus)` | `status` | `open`=neu / 0 / unbearbeitet, `in_progress`=bearbeitung / 1 / packliste, `completed`=erledigt / 2 |  |
| `payment_status` | PaymentStatus |  |  |  | read-only |
| `channel` | OrderChannel |  |  |  | read-only |
| `type` | OrderType | `zimmer_auftrag (room_booking)` | `auftrags_view` | `sale`=verkauf, `commission`=provision, `reservation`=reservierung, `purchase`=lieferant |  |
| `locked` | boolean |  | `Auftrag sperren / set_sperre` |  |  |
| `order_date` | string (date) | `auftrag_datum` | `A: (Auftragsdatum)` |  |  |
| `delivery_date` | string (date) |  | `L: (Lieferdatum)` |  |  |
| `invoice` | object |  |  |  | read-only |
| `invoice.document_id` | integer |  |  |  |  |
| `invoice.number` | string | `auftrag_rechnungsnummer` | `Re-Nr` |  |  |
| `invoice.date` | string (date) |  | `R: (Rechnungsdatum)` |  |  |
| `invoice.due_date` | string (date) |  | `Fälligkeit` |  |  |
| `billing_address` | object |  |  |  |  |
| `billing_address.salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `billing_address.salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `billing_address.title` | string | `titel` | `titel` |  |  |
| `billing_address.first_name` | string | `adr_vorname / name` | `name` |  |  |
| `billing_address.last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `billing_address.company` | string | `adr_firma / firma` | `firma` |  |  |
| `billing_address.street` | string | `adr_str / strasse` | `strasse` |  |  |
| `billing_address.house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `billing_address.address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `billing_address.postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `billing_address.city` | string | `adr_ort / ort` | `ort` |  |  |
| `billing_address.country` | string | `adr_land / land` | `land` |  |  |
| `shipping_address_id` | integer |  | `id_lieferadresse` |  |  |
| `shipping_address` | object |  |  |  | read-only |
| `shipping_address.salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `shipping_address.salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `shipping_address.title` | string | `titel` | `titel` |  |  |
| `shipping_address.first_name` | string | `adr_vorname / name` | `name` |  |  |
| `shipping_address.last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `shipping_address.company` | string | `adr_firma / firma` | `firma` |  |  |
| `shipping_address.street` | string | `adr_str / strasse` | `strasse` |  |  |
| `shipping_address.house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `shipping_address.address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `shipping_address.postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `shipping_address.city` | string | `adr_ort / ort` | `ort` |  |  |
| `shipping_address.country` | string | `adr_land / land` | `land` |  |  |
| `shipping_method_id` | integer | `id_lieferart` | `lieferart_id` |  |  |
| `payment_method_id` | integer | `zahlungsart` | `zahlungsart` |  |  |
| `price_list_id` | integer |  | `id_preiskategorie` |  |  |
| `warehouse_id` | integer |  |  |  |  |
| `loading_list_id` | integer |  | `id_ladeliste` |  |  |
| `note` | string |  | `notiz (Notiz zum Auftrag)` |  |  |
| `customer_reference` | string | `referenz` |  |  |  |
| `document_text` | string |  | `Text tab` |  |  |
| `external_reference` | object |  |  |  |  |
| `external_reference.id` | string | `woo_id` |  |  |  |
| `external_reference.number` | string | `ref_nummer` |  |  |  |
| `external_reference.payment_transaction_id` | string | `woo_transaktions_code` |  |  |  |
| `discount` | string | `gesamtrabatt` | `Rabatt` |  |  |
| `shipping_cost` | string | `versandkosten` | `VersandK.` |  |  |
| `payment_fee` | string | `gebuehr / zahlung_kosten` |  |  |  |
| `voucher` | object |  |  |  |  |
| `voucher.code` | string | `gutscheincode` |  |  |  |
| `voucher.amount` | Amount | `gutscheinwert` |  |  |  |
| `tracking_url` | string (uri) | `auftrag_versandlink` |  |  |  |
| `withdrawal` | Withdrawal |  |  |  | read-only |
| `totals` | OrderTotals |  |  |  |  |
| `items` | array<OrderItem> | `auftrag_positionen` |  |  | read-only |
| `documents` | array<Document> |  |  |  | read-only |
| `shipments` | array<Shipment> |  |  |  | read-only |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) |  |  |  | read-only |

### OrderCustomerData

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `title` | string | `titel` | `titel` |  |  |
| `first_name` | string | `adr_vorname / name` | `name` |  |  |
| `last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `company` | string | `adr_firma / firma` | `firma` |  |  |
| `street` | string | `adr_str / strasse` | `strasse` |  |  |
| `house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `city` | string | `adr_ort / ort` | `ort` |  |  |
| `country` | string | `adr_land / land` | `land` |  |  |
| `email` | string (email) | `email` |  |  |  |
| `phone` | string | `telefon` |  |  |  |
| `birthday` | string (date) | `geburtstag` |  |  |  |
| `shipping_address` | object | `l_firma, l_vorname, l_nachname, l_strasse, l_hnummer, l_land, l_plz, l_ort` |  |  |  |
| `shipping_address.salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `shipping_address.salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `shipping_address.title` | string | `titel` | `titel` |  |  |
| `shipping_address.first_name` | string | `adr_vorname / name` | `name` |  |  |
| `shipping_address.last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `shipping_address.company` | string | `adr_firma / firma` | `firma` |  |  |
| `shipping_address.street` | string | `adr_str / strasse` | `strasse` |  |  |
| `shipping_address.house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `shipping_address.address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `shipping_address.postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `shipping_address.city` | string | `adr_ort / ort` | `ort` |  |  |
| `shipping_address.country` | string | `adr_land / land` | `land` |  |  |
| `bank_account` | object |  |  |  |  |
| `bank_account.holder` | string | `ktoInh` |  |  |  |
| `bank_account.iban` | string | `iban` |  |  |  |
| `bank_account.bic` | string | `bic` |  |  |  |

### OrderCreate

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `customer_id` | integer |  |  |  |  |
| `customer` | OrderCustomerData |  |  |  |  |
| `customer_match` | object |  |  |  |  |
| `customer_match.strategy` | string |  |  |  |  |
| `customer_match.create_if_missing` | boolean |  |  |  |  |
| `type` | OrderType | `zimmer_auftrag (room_booking)` | `auftrags_view` | `sale`=verkauf, `commission`=provision, `reservation`=reservierung, `purchase`=lieferant |  |
| `status` | OrderStatus | `auftrag_status (read) / auftrag_status (setAuftragStatus)` | `status` | `open`=neu / 0 / unbearbeitet, `in_progress`=bearbeitung / 1 / packliste, `completed`=erledigt / 2 |  |
| `channel` | OrderChannel |  | `auftrags_view (kasse / webshop), WOOID in order note` |  |  |
| `order_date` | string (date) |  |  |  |  |
| `shipping_address_id` | integer |  |  |  |  |
| `shipping_method_id` | integer | `id_lieferart` |  |  |  |
| `payment_method_id` | integer | `zahlungsart` |  |  |  |
| `price_list_id` | integer |  |  |  |  |
| `note` | string |  |  |  |  |
| `customer_reference` | string | `referenz` |  |  |  |
| `external_reference` | object |  |  |  |  |
| `external_reference.id` | string | `woo_id` |  |  |  |
| `external_reference.number` | string | `ref_nummer` |  |  |  |
| `external_reference.payment_transaction_id` | string | `woo_transaktions_code` |  |  |  |
| `discount` | Amount | `gesamtrabatt` |  |  |  |
| `shipping_cost` | Amount | `versandkosten` |  |  |  |
| `payment_fee` | Amount | `gebuehr / zahlung_kosten` |  |  |  |
| `voucher` | object |  |  |  |  |
| `voucher.code` | string | `gutscheincode` |  |  |  |
| `voucher.amount` | Amount |  |  |  |  |
| `payments` | array<Payment> |  |  |  |  |
| `send_confirmation_email` | boolean | `keine_mail (inverted)` |  |  |  |
| `newsletter_double_opt_in` | boolean | `sendDoi` |  |  |  |
| `items` | array<OrderItem> | `positionen + wein_anzahl[x], wein_id[x], …` |  |  |  |

### OrderItem

_Legacy: XML: auftrag_positionen item / newOrder position [x] · Web: id_auftrag_zuord_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  | `id_auftrag_zuord` |  | read-only |
| `position` | integer | `artikel_rang` | `Positionsnummer / rang` |  |  |
| `type` | string | `wein_id = -2 / artikel_nr contains "SP" / zimmer_auftrag` |  | `custom`=-2 / SP |  |
| `product_id` | integer |  | `id_weine` |  |  |
| `sku` | string | `wein_id[x] / artikel_nr` |  |  |  |
| `name` | string | `artikel_sonderposten[x] / artikel_name` |  |  |  |
| `description` | string |  |  |  |  |
| `quantity` | number | `wein_anzahl[x] / artikel_anzahl` | `Anz` |  |  |
| `unit_price` | Amount | `artikel_sonderpreis[x]` | `Brutto` |  |  |
| `tax_rate` | Amount | `artikel_steuersatz[x]` | `inkl. Mwst.` |  |  |
| `discount_percent` | Amount |  |  |  |  |
| `total` | Amount |  | `brutto Position` |  | read-only |
| `room_booking` | object |  |  |  |  |
| `room_booking.check_in` | string (date) | `zimmer_start[x]` |  |  |  |
| `room_booking.check_out` | string (date) | `zimmer_ende[x]` |  |  |  |
| `room_booking.guests` | integer | `zimmer_personen[x]` |  |  |  |
| `room_booking.status` | string | `zimmer_status / buchung_status` |  | `inquiry`=0, `reserved`=1, `booked`=2, `checked_in`=3, `checked_out`=4, `cancelled`=5 |  |

### Payment

_Legacy: Web: auftrag.zahlung.shadow.php_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  | read-only |
| `amount` | Amount |  | `bezahlt_betrag` |  |  |
| `payment_date` | string (date) |  | `bezahlt_datum` |  |  |
| `payment_method_id` | integer |  |  |  |  |
| `note` | string |  | `bezahlt_notiz` |  |  |
| `transaction_id` | string | `woo_transaktions_code` |  |  |  |
| `cash_deposit` | boolean |  | `bareinlage` |  |  |
| `created_at` | string (date-time) |  |  |  | read-only |

### Document

_Legacy: Web: id_beleg_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  | `id_beleg` |  | read-only |
| `type` | DocumentType |  | `belegstatus / Druck-Kürzel` | `quote`=5 / AN, `order_confirmation`=1 / AB, `delivery_note`=2 / LI, `invoice`=3 / RE, `cancellation`=-3 / ST, `credit_note`=4 / GU, `dunning_1`=M1, `dunning_2`=M2, `dunning_3`=M3 |  |
| `number` | string | `auftrag_rechnungsnummer (invoice)` | `Re-Nr / Belegnummer` |  | read-only |
| `order_id` | integer |  |  |  | read-only |
| `customer_id` | integer |  |  |  | read-only |
| `date` | string (date) |  |  |  |  |
| `due_date` | string (date) |  |  |  | read-only |
| `currency` | string |  |  |  | read-only |
| `total_gross` | Amount |  |  |  | read-only |
| `total_net` | Amount |  |  |  | read-only |
| `cancels_document_id` | integer |  |  |  | read-only |
| `e_invoice_format` | string |  |  |  | read-only |
| `pdf_url` | string (uri) |  |  |  | read-only |
| `sent_at` | string (date-time) |  |  |  | read-only |
| `sign_url` | string (uri) |  | `interface/signer.php` |  | read-only |
| `created_at` | string (date-time) |  |  |  | read-only |

### DocumentCreate

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `type` | DocumentType |  | `belegstatus / Druck-Kürzel` | `quote`=5 / AN, `order_confirmation`=1 / AB, `delivery_note`=2 / LI, `invoice`=3 / RE, `cancellation`=-3 / ST, `credit_note`=4 / GU, `dunning_1`=M1, `dunning_2`=M2, `dunning_3`=M3 |  |
| `date` | string (date) |  |  |  |  |
| `item_ids` | array<integer> |  |  |  |  |
| `credit_amount` | Amount |  |  |  |  |
| `text` | string |  |  |  |  |
| `send_email` | DocumentEmail |  |  |  |  |

### DocumentEmail

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `to` | array<string (email)> |  |  |  |  |
| `cc` | array<string (email)> |  |  |  |  |
| `subject` | string |  |  |  |  |
| `body` | string |  |  |  |  |
| `template_id` | integer |  |  |  |  |

### Package

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `length_cm` | number |  | `shipment_packages_attributes_{n}_length` |  |  |
| `width_cm` | number |  | `shipment_packages_attributes_{n}_width` |  |  |
| `height_cm` | number |  | `shipment_packages_attributes_{n}_height` |  |  |
| `weight_kg` | number |  | `shipment_packages_attributes_{n}_weight` |  |  |
| `template_id` | string |  | `paketvorlage` |  |  |

### Shipment

_Legacy: Web: auftrag.dokumente.paketmarken.php / Paketliste p=50634_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  | read-only |
| `order_id` | integer |  |  |  | read-only |
| `provider` | string |  |  |  | read-only |
| `carrier` | Carrier |  | `shipment_carrier / paketmarken_carrier` |  |  |
| `service` | string |  | `shipment_service` | `standard`=standard, `express_saver`=one_day, `express_early`=one_day_early, `returns`=returns, `expedited`=ups_expedited, `express_noon`=ups_express_1200 |  |
| `package_type` | string |  | `shipment_package_type` |  |  |
| `recipient_address_id` | integer |  | `id_lieferadresse_etikette` |  |  |
| `recipient` | object |  |  |  | read-only |
| `recipient.salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `recipient.salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `recipient.title` | string | `titel` | `titel` |  |  |
| `recipient.first_name` | string | `adr_vorname / name` | `name` |  |  |
| `recipient.last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `recipient.company` | string | `adr_firma / firma` | `firma` |  |  |
| `recipient.street` | string | `adr_str / strasse` | `strasse` |  |  |
| `recipient.house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `recipient.address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `recipient.postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `recipient.city` | string | `adr_ort / ort` | `ort` |  |  |
| `recipient.country` | string | `adr_land / land` | `land` |  |  |
| `phone` | string |  | `phone` |  |  |
| `notification_email` | string (email) |  | `notification_email` |  |  |
| `description` | string |  | `description` |  |  |
| `additional_services` | array<string> |  | `additional_services` | `age_check_16`=agecheck_16, `age_check_18`=agecheck_18 |  |
| `packages` | array<Package> |  | `anz_paketmarken` |  |  |
| `tracking_number` | string |  | `Tracking Nr` |  |  |
| `tracking_url` | string (uri) | `auftrag_versandlink` |  |  | read-only |
| `status` | ShipmentStatus |  |  |  | read-only |
| `cost` | Amount |  |  |  | read-only |
| `label_url` | string (uri) |  |  |  | read-only |
| `cancellable_until` | string (date-time) |  |  |  | read-only |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) |  |  |  | read-only |

### ShipmentCreate

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  | read-only |
| `order_id` | integer |  |  |  | read-only |
| `provider` | string |  |  |  | read-only |
| `carrier` | Carrier |  | `shipment_carrier / paketmarken_carrier` |  |  |
| `service` | string |  | `shipment_service` | `standard`=standard, `express_saver`=one_day, `express_early`=one_day_early, `returns`=returns, `expedited`=ups_expedited, `express_noon`=ups_express_1200 |  |
| `package_type` | string |  | `shipment_package_type` |  |  |
| `recipient_address_id` | integer |  | `id_lieferadresse_etikette` |  |  |
| `recipient` | object |  |  |  | read-only |
| `recipient.salutation` | string | `adr_anrede / anrede` | `anrede` |  |  |
| `recipient.salutation_format` | SalutationFormat | `adr_anredenart` | `siekunde` | `salutation_first_name`=0, `salutation_last_name`=1, `salutation_only`=2 |  |
| `recipient.title` | string | `titel` | `titel` |  |  |
| `recipient.first_name` | string | `adr_vorname / name` | `name` |  |  |
| `recipient.last_name` | string | `adr_nachname / nname` | `nname` |  |  |
| `recipient.company` | string | `adr_firma / firma` | `firma` |  |  |
| `recipient.street` | string | `adr_str / strasse` | `strasse` |  |  |
| `recipient.house_number` | string | `adr_str_nr / hnummer` | `hnummer` |  |  |
| `recipient.address_addition` | string |  | `a_anrede (Adresszusatz)` |  |  |
| `recipient.postal_code` | string | `adr_plz / plz` | `plz` |  |  |
| `recipient.city` | string | `adr_ort / ort` | `ort` |  |  |
| `recipient.country` | string | `adr_land / land` | `land` |  |  |
| `phone` | string |  | `phone` |  |  |
| `notification_email` | string (email) |  | `notification_email` |  |  |
| `description` | string |  | `description` |  |  |
| `additional_services` | array<string> |  | `additional_services` | `age_check_16`=agecheck_16, `age_check_18`=agecheck_18 |  |
| `packages` | array<Package> |  | `anz_paketmarken` |  |  |
| `tracking_number` | string |  | `Tracking Nr` |  |  |
| `tracking_url` | string (uri) | `auftrag_versandlink` |  |  | read-only |
| `status` | ShipmentStatus |  |  |  | read-only |
| `cost` | Amount |  |  |  | read-only |
| `label_url` | string (uri) |  |  |  | read-only |
| `cancellable_until` | string (date-time) |  |  |  | read-only |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) |  |  |  | read-only |
| `provider` | string |  |  |  |  |
| `confirm_purchase` | boolean |  | `Checkbox "Ich nehme zur Kenntnis, dass der Kauf verbindlich ist …"` |  |  |
| `confirm_customs_data` | boolean |  | `non_eu_check` |  |  |
| `notify_customer` | boolean |  |  |  |  |

### ProductImage

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `url` | string (uri) | `artikel_bild / artikel_bild_2..4` |  |  |  |
| `large_url` | string (uri) | `artikel_bild_big / artikel_bild_big_2..4` |  |  |  |
| `position` | integer |  |  |  |  |

### NamedImage

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `name` | string |  |  |  |  |
| `image_url` | string (uri) |  |  |  |  |

### Product

_Legacy: XML: getArtikel item (artikel_*) / addWein · Web: artikel.edit (p=50203)_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `id_weine` | `id_weine` |  | read-only |
| `sku` | string | `artikel_nr / artikelnr` | `weinnr` |  |  |
| `name` | string | `artikel_name / artikelname` | `artikelname` |  |  |
| `description` | string | `artikel_beschreibung / artikelbeschreibung` | `artikelbeschreibung` |  |  |
| `shop_description_html` | string | `artikel_shopnotiz / shopnotiz` | `shopnotiz` |  |  |
| `internal_name` | string | `artikel_name_intern` | `artikelname_intern` |  |  |
| `internal_note` | string |  | `notiz` |  |  |
| `active` | boolean |  |  |  |  |
| `sold_out_until` | string (date) | `artikel_ausgetrunken` | `vergriffen_markiert_datum` |  |  |
| `category_id` | integer | `artikel_typ_id` | `typ` |  |  |
| `category_name` | string | `artikel_typ` |  |  | read-only |
| `sales_category` | string | `artikel_kategorie` | `verkauf_kategorie` |  |  |
| `merchandise_group_ids` | array<integer> | `artikel_warengruppen` | `WG{id} checkboxes` |  |  |
| `predecessor_product_id` | integer |  | `vorgaenger` |  |  |
| `is_bundle` | boolean |  | `sortiment` |  |  |
| `bundle_items` | array<object> | `artikel_sort_items / artikel_sort_anzahl` |  |  |  |
| `bundle_items[].product_id` | integer | `artikel_sort_item_id` |  |  |  |
| `bundle_items[].sku` | string | `artikel_sort_item_weinnr` |  |  |  |
| `bundle_items[].name` | string | `artikel_sort_item_name` |  |  | read-only |
| `bundle_items[].quantity` | number | `artikel_sort_item_anzahl` |  |  |  |
| `ticket` | object |  |  |  |  |
| `ticket.enabled` | boolean | `artikel_isticket` | `isticket` |  |  |
| `ticket.capacity` | integer | `artikel_ticketcount` | `ticketcount` |  |  |
| `ticket.sold` | integer | `artikel_ticketsold` |  |  | read-only |
| `wine` | object |  |  |  |  |
| `wine.vintage` | string | `artikel_jahrgang / jahrgang` | `jahrgang` |  |  |
| `wine.vineyard` | string | `artikel_lage / lage` | `lage` |  |  |
| `wine.grape_variety` | string | `artikel_sorte / sorte` | `sorte` |  |  |
| `wine.quality_level` | string | `artikel_qualitaet / lese` | `lese` |  |  |
| `wine.taste` | string | `artikel_geschmack / geschmack` | `geschmack` |  |  |
| `wine.color` | string | `artikel_farbe` | `farbe` |  |  |
| `wine.official_test_number` | string | `artikel_apnr / apnr` | `apnr` |  |  |
| `wine.cellar_number` | string |  | `kellernr` |  |  |
| `wine.aging` | string | `artikel_ausbau / ausbau` | `ausbau` |  |  |
| `wine.soil` | string | `artikel_boden / boden` | `boden` |  |  |
| `wine.serving_temperature` | string | `artikel_trinktemperatur / trinktemperatur` | `trinktemperatur` |  |  |
| `wine.storage_temperature` | string | `artikel_lagertemperatur / lagertemperatur` | `lagertemperatur` |  |  |
| `wine.aging_potential` | string | `artikel_lagerfaehigkeit / lagerfaehigkeit` | `lagerfaehigkeit` |  |  |
| `wine.drinking_window` | string | `trinkreife` | `trinkreife` |  |  |
| `wine.aromas` | array<NamedImage> | `artikel_nuancen_items` |  |  |  |
| `wine.food_pairings` | array<string> | `artikel_speisen_items` |  |  |  |
| `wine.awards` | array<NamedImage> | `artikel_auszeichnungen_items` |  |  |  |
| `origin` | object |  |  |  |  |
| `origin.country` | string | `artikel_land` | `land` |  |  |
| `origin.region` | string | `artikel_region` | `region` |  |  |
| `origin.appellation` | string | `artikel_anbaugebiet / anbaugebiet` | `anbaugebiet` |  |  |
| `producer` | object |  |  |  |  |
| `producer.id` | integer | `artikel_erzeuger` | `erzeuger` |  |  |
| `producer.name` | string | `artikel_erzeuger_name` |  |  | read-only |
| `producer.number` | string | `artikel_erzeuger_nummer` |  |  | read-only |
| `producer.address` | string | `artikel_erzeuger_text / artikel_erzeuger_adresse` |  |  | read-only |
| `producer.bottler_statement` | string |  | `erzeuger_shop` |  |  |
| `producer.own_production_share_percent` | string |  | `anteil_selbsterzeugnis` |  |  |
| `purchasing` | object |  |  |  |  |
| `purchasing.supplier_id` | integer |  | `lieferant` |  |  |
| `purchasing.net_purchase_price` | string |  | `zukauf_preis` |  |  |
| `purchasing.supplier_order_number` | string |  | `bestellnummer` |  |  |
| `purchasing.production_cost` | string |  | `produktionskosten` |  |  |
| `packaging` | object |  |  |  |  |
| `packaging.unit` | string | `artikel_verpackung / artikel_verpackung_bezeichnung` | `verpackung` | `bottle`=1, `piece`=2, `crate`=3, `carton`=4, `pallet`=5, `bag`=6 |  |
| `packaging.units_per_case` | integer | `artikel_verpackung_inhalt / std_packung` | `std_packung` |  |  |
| `packaging.bottles_per_unit` | integer | `artikel_versandzahl` |  |  |  |
| `packaging.count_bottles_on_documents` | boolean | `artikel_flaschen_berechnung` | `flaschen_berechnung` |  |  |
| `packaging.volume_l` | string | `artikel_liter / liter` | `liter` |  |  |
| `packaging.weight_kg` | string | `artikel_gewicht / gewicht` | `gewicht` |  |  |
| `packaging.fill_weight_g` | integer | `artikel_fuellgewicht / fuellgewicht` | `fuellgewicht` |  |  |
| `packaging.ean` | string | `artikel_ean13 / ean13` | `ean13` |  |  |
| `packaging.case_ean` | string | `artikel_ean13_kiste / ean13_kiste` | `ean13_kiste` |  |  |
| `packaging.ean14` | string |  | `ean14` |  |  |
| `analysis` | object |  |  |  |  |
| `analysis.alcohol_percent` | string | `artikel_alkohol / alkohol` | `alkohol` |  |  |
| `analysis.alcohol_measured_percent` | string |  | `alkohol_gemessen` |  |  |
| `analysis.actual_alcohol_g_l` | string |  | `vor_alkohol` |  |  |
| `analysis.total_alcohol_percent` | string |  | `ges_alkohol_proz` |  |  |
| `analysis.total_alcohol_g_l` | string |  | `ges_alkohol` |  |  |
| `analysis.residual_sugar_g_l` | string | `artikel_zucker / zucker` | `zucker` |  |  |
| `analysis.acidity_g_l` | string | `artikel_saeure / saeure` | `saeure` |  |  |
| `analysis.sugar_free_extract_g_l` | string | `extrakt` | `extrakt` |  |  |
| `analysis.total_extract_g_l` | string |  | `extrakt_gesamt` |  |  |
| `analysis.relative_density` | string | `rel_dichte` | `rel_dichte` |  |  |
| `analysis.free_sulfur_dioxide_mg_l` | string | `artikel_frei_schwefelsaeure` | `frei_schwefels` |  |  |
| `analysis.total_sulfur_dioxide_mg_l` | string | `artikel_gesamt_schwefelsaeure` | `ges_schwefels` |  |  |
| `analysis.histamine_mg_l` | string | `artikel_histamin` | `histamin` |  |  |
| `analysis.glycerol_g_l` | string | `artikel_glycerin` | `glycerin` |  |  |
| `nutrition` | object |  |  |  |  |
| `nutrition.energy_kcal` | string | `artikel_brennwert / brennwert` | `brennwert` |  |  |
| `nutrition.energy_kj` | string |  | `brennwert_joule` |  |  |
| `nutrition.fat_g` | string | `artikel_fett / fett` | `fett` |  |  |
| `nutrition.saturated_fat_g` | string | `artikel_fetts / fetts` | `fetts` |  |  |
| `nutrition.carbohydrates_g` | string | `artikel_kohlenhydrate / kohlenhydrate` | `kohlenhydrate` |  |  |
| `nutrition.sugar_g` | string |  |  |  | read-only |
| `nutrition.fiber_g` | string | `artikel_ballast / ballast` | `ballast` |  |  |
| `nutrition.protein_g` | string | `artikel_eiweiss / Eiwess` | `eiweiss` |  |  |
| `nutrition.salt_g` | string | `artikel_salz / salz` | `salz` |  |  |
| `nutrition.vitamins` | string | `artikel_vitamine` | `vitamine` |  |  |
| `labeling` | object |  |  |  |  |
| `labeling.ingredients` | array<string> | `artikel_zutaten / zutaten` | `zutaten` |  |  |
| `labeling.allergens` | array<string> | `allergene` | `allergene` |  |  |
| `labeling.contains_sulfites` | boolean | `artikel_sulfite / sulfite` |  |  |  |
| `labeling.best_before` | string | `artikel_mhd / mhd` | `mhd` |  |  |
| `labeling.label_text` | string | `artikel_labeltext / labeltext` | `labeltext` |  |  |
| `labeling.ingredients_note` | string |  | `vermerk_elabel` |  |  |
| `labeling.disposal_note` | string |  | `abfallhinweis` |  |  |
| `labeling.elabel_url` | string (uri) | `artikel_labellink` |  |  | read-only |
| `labeling.external_elabel_url` | string (uri) | `artikel_elabel_extern` |  |  |  |
| `media` | object |  |  |  |  |
| `media.images` | array<ProductImage> |  |  |  |  |
| `media.video_url` | string (uri) | `artikel_videolink` | `videolink` |  |  |
| `media.expertise_url` | string (uri) | `artikel_expertise` |  |  |  |
| `media.shop_url` | string (uri) |  | `shop_url` |  |  |
| `pricing` | object |  |  |  |  |
| `pricing.price` | Amount | `artikel_preis / bruttopreis` |  |  | read-only |
| `pricing.compare_at_price` | string | `artikel_streichpreis` |  |  | read-only |
| `pricing.price_per_liter` | string | `artikel_literpreis` |  |  | read-only |
| `pricing.price_per_kg` | string | `artikel_kilopreis` |  |  | read-only |
| `pricing.hide_unit_price` | boolean | `artikel_keinliterpreis` |  |  |  |
| `pricing.vat_rate` | Amount | `artikel_mwst / mwst` |  |  |  |
| `pricing.vat_rate_payable` | Amount | `mwst_abfuhr` |  |  |  |
| `pricing.free_shipping` | boolean | `artikel_versandfrei` |  |  |  |
| `prices` | array<ProductPrice> |  |  |  | read-only |
| `inventory` | object |  |  |  |  |
| `inventory.track_inventory` | boolean |  | `nichtinventar (inverted)` |  |  |
| `inventory.preferred_warehouse_id` | integer |  | `id_lager_vorzug` |  |  |
| `inventory.low_stock_threshold` | number | `artikel_bestand_warnung_ab` |  |  |  |
| `inventory.available` | number | `artikel_bestand` |  |  | read-only |
| `inventory.available_shop` | number | `artikel_bestand_webshop` |  |  | read-only |
| `inventory.available_group` | number | `artikel_bestand_firmenverbund` |  |  | read-only |
| `accounting` | object |  |  |  |  |
| `accounting.revenue_account_domestic` | string |  | `fibu_kto_innland` |  |  |
| `accounting.revenue_account_domestic_flat_rate` | string |  | `fibu_kto_pauschal_innland` |  |  |
| `accounting.revenue_account_domestic_tax_free` | string |  | `fibu_kto_de_steuerfrei` |  |  |
| `accounting.revenue_account_eu` | string |  | `fibu_kto_eu` |  |  |
| `accounting.revenue_account_non_eu` | string |  | `fibu_kto_drittland` |  |  |
| `accounting.revenue_account_foreign_flat_rate` | string |  | `fibu_kto_pauschal` |  |  |
| `accounting.discount_account_domestic` | string |  | `fibu_kto_inland_rabatt` |  |  |
| `accounting.discount_account_domestic_flat_rate` | string |  | `fibu_kto_inland_pausch_rabatt` |  |  |
| `accounting.discount_account_domestic_tax_free` | string |  | `fibu_kto_inland_frei_rabatt` |  |  |
| `accounting.discount_account_eu_tax_free` | string |  | `fibu_kto_eu_frei_rabatt` |  |  |
| `accounting.discount_account_eu_flat_rate` | string |  | `fibu_kto_eu_pausch_rabatt` |  |  |
| `accounting.discount_account_non_eu` | string |  | `fibu_kto_drittland_frei_rabatt` |  |  |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) | `artikel_last_modified` |  |  | read-only |

### ProductCreate

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `id_weine` | `id_weine` |  | read-only |
| `sku` | string | `artikel_nr / artikelnr` | `weinnr` |  |  |
| `name` | string | `artikel_name / artikelname` | `artikelname` |  |  |
| `description` | string | `artikel_beschreibung / artikelbeschreibung` | `artikelbeschreibung` |  |  |
| `shop_description_html` | string | `artikel_shopnotiz / shopnotiz` | `shopnotiz` |  |  |
| `internal_name` | string | `artikel_name_intern` | `artikelname_intern` |  |  |
| `internal_note` | string |  | `notiz` |  |  |
| `active` | boolean |  |  |  |  |
| `sold_out_until` | string (date) | `artikel_ausgetrunken` | `vergriffen_markiert_datum` |  |  |
| `category_id` | integer | `artikel_typ_id` | `typ` |  |  |
| `category_name` | string | `artikel_typ` |  |  | read-only |
| `sales_category` | string | `artikel_kategorie` | `verkauf_kategorie` |  |  |
| `merchandise_group_ids` | array<integer> | `artikel_warengruppen` | `WG{id} checkboxes` |  |  |
| `predecessor_product_id` | integer |  | `vorgaenger` |  |  |
| `is_bundle` | boolean |  | `sortiment` |  |  |
| `bundle_items` | array<object> | `artikel_sort_items / artikel_sort_anzahl` |  |  |  |
| `bundle_items[].product_id` | integer | `artikel_sort_item_id` |  |  |  |
| `bundle_items[].sku` | string | `artikel_sort_item_weinnr` |  |  |  |
| `bundle_items[].name` | string | `artikel_sort_item_name` |  |  | read-only |
| `bundle_items[].quantity` | number | `artikel_sort_item_anzahl` |  |  |  |
| `ticket` | object |  |  |  |  |
| `ticket.enabled` | boolean | `artikel_isticket` | `isticket` |  |  |
| `ticket.capacity` | integer | `artikel_ticketcount` | `ticketcount` |  |  |
| `ticket.sold` | integer | `artikel_ticketsold` |  |  | read-only |
| `wine` | object |  |  |  |  |
| `wine.vintage` | string | `artikel_jahrgang / jahrgang` | `jahrgang` |  |  |
| `wine.vineyard` | string | `artikel_lage / lage` | `lage` |  |  |
| `wine.grape_variety` | string | `artikel_sorte / sorte` | `sorte` |  |  |
| `wine.quality_level` | string | `artikel_qualitaet / lese` | `lese` |  |  |
| `wine.taste` | string | `artikel_geschmack / geschmack` | `geschmack` |  |  |
| `wine.color` | string | `artikel_farbe` | `farbe` |  |  |
| `wine.official_test_number` | string | `artikel_apnr / apnr` | `apnr` |  |  |
| `wine.cellar_number` | string |  | `kellernr` |  |  |
| `wine.aging` | string | `artikel_ausbau / ausbau` | `ausbau` |  |  |
| `wine.soil` | string | `artikel_boden / boden` | `boden` |  |  |
| `wine.serving_temperature` | string | `artikel_trinktemperatur / trinktemperatur` | `trinktemperatur` |  |  |
| `wine.storage_temperature` | string | `artikel_lagertemperatur / lagertemperatur` | `lagertemperatur` |  |  |
| `wine.aging_potential` | string | `artikel_lagerfaehigkeit / lagerfaehigkeit` | `lagerfaehigkeit` |  |  |
| `wine.drinking_window` | string | `trinkreife` | `trinkreife` |  |  |
| `wine.aromas` | array<NamedImage> | `artikel_nuancen_items` |  |  |  |
| `wine.food_pairings` | array<string> | `artikel_speisen_items` |  |  |  |
| `wine.awards` | array<NamedImage> | `artikel_auszeichnungen_items` |  |  |  |
| `origin` | object |  |  |  |  |
| `origin.country` | string | `artikel_land` | `land` |  |  |
| `origin.region` | string | `artikel_region` | `region` |  |  |
| `origin.appellation` | string | `artikel_anbaugebiet / anbaugebiet` | `anbaugebiet` |  |  |
| `producer` | object |  |  |  |  |
| `producer.id` | integer | `artikel_erzeuger` | `erzeuger` |  |  |
| `producer.name` | string | `artikel_erzeuger_name` |  |  | read-only |
| `producer.number` | string | `artikel_erzeuger_nummer` |  |  | read-only |
| `producer.address` | string | `artikel_erzeuger_text / artikel_erzeuger_adresse` |  |  | read-only |
| `producer.bottler_statement` | string |  | `erzeuger_shop` |  |  |
| `producer.own_production_share_percent` | string |  | `anteil_selbsterzeugnis` |  |  |
| `purchasing` | object |  |  |  |  |
| `purchasing.supplier_id` | integer |  | `lieferant` |  |  |
| `purchasing.net_purchase_price` | string |  | `zukauf_preis` |  |  |
| `purchasing.supplier_order_number` | string |  | `bestellnummer` |  |  |
| `purchasing.production_cost` | string |  | `produktionskosten` |  |  |
| `packaging` | object |  |  |  |  |
| `packaging.unit` | string | `artikel_verpackung / artikel_verpackung_bezeichnung` | `verpackung` | `bottle`=1, `piece`=2, `crate`=3, `carton`=4, `pallet`=5, `bag`=6 |  |
| `packaging.units_per_case` | integer | `artikel_verpackung_inhalt / std_packung` | `std_packung` |  |  |
| `packaging.bottles_per_unit` | integer | `artikel_versandzahl` |  |  |  |
| `packaging.count_bottles_on_documents` | boolean | `artikel_flaschen_berechnung` | `flaschen_berechnung` |  |  |
| `packaging.volume_l` | string | `artikel_liter / liter` | `liter` |  |  |
| `packaging.weight_kg` | string | `artikel_gewicht / gewicht` | `gewicht` |  |  |
| `packaging.fill_weight_g` | integer | `artikel_fuellgewicht / fuellgewicht` | `fuellgewicht` |  |  |
| `packaging.ean` | string | `artikel_ean13 / ean13` | `ean13` |  |  |
| `packaging.case_ean` | string | `artikel_ean13_kiste / ean13_kiste` | `ean13_kiste` |  |  |
| `packaging.ean14` | string |  | `ean14` |  |  |
| `analysis` | object |  |  |  |  |
| `analysis.alcohol_percent` | string | `artikel_alkohol / alkohol` | `alkohol` |  |  |
| `analysis.alcohol_measured_percent` | string |  | `alkohol_gemessen` |  |  |
| `analysis.actual_alcohol_g_l` | string |  | `vor_alkohol` |  |  |
| `analysis.total_alcohol_percent` | string |  | `ges_alkohol_proz` |  |  |
| `analysis.total_alcohol_g_l` | string |  | `ges_alkohol` |  |  |
| `analysis.residual_sugar_g_l` | string | `artikel_zucker / zucker` | `zucker` |  |  |
| `analysis.acidity_g_l` | string | `artikel_saeure / saeure` | `saeure` |  |  |
| `analysis.sugar_free_extract_g_l` | string | `extrakt` | `extrakt` |  |  |
| `analysis.total_extract_g_l` | string |  | `extrakt_gesamt` |  |  |
| `analysis.relative_density` | string | `rel_dichte` | `rel_dichte` |  |  |
| `analysis.free_sulfur_dioxide_mg_l` | string | `artikel_frei_schwefelsaeure` | `frei_schwefels` |  |  |
| `analysis.total_sulfur_dioxide_mg_l` | string | `artikel_gesamt_schwefelsaeure` | `ges_schwefels` |  |  |
| `analysis.histamine_mg_l` | string | `artikel_histamin` | `histamin` |  |  |
| `analysis.glycerol_g_l` | string | `artikel_glycerin` | `glycerin` |  |  |
| `nutrition` | object |  |  |  |  |
| `nutrition.energy_kcal` | string | `artikel_brennwert / brennwert` | `brennwert` |  |  |
| `nutrition.energy_kj` | string |  | `brennwert_joule` |  |  |
| `nutrition.fat_g` | string | `artikel_fett / fett` | `fett` |  |  |
| `nutrition.saturated_fat_g` | string | `artikel_fetts / fetts` | `fetts` |  |  |
| `nutrition.carbohydrates_g` | string | `artikel_kohlenhydrate / kohlenhydrate` | `kohlenhydrate` |  |  |
| `nutrition.sugar_g` | string |  |  |  | read-only |
| `nutrition.fiber_g` | string | `artikel_ballast / ballast` | `ballast` |  |  |
| `nutrition.protein_g` | string | `artikel_eiweiss / Eiwess` | `eiweiss` |  |  |
| `nutrition.salt_g` | string | `artikel_salz / salz` | `salz` |  |  |
| `nutrition.vitamins` | string | `artikel_vitamine` | `vitamine` |  |  |
| `labeling` | object |  |  |  |  |
| `labeling.ingredients` | array<string> | `artikel_zutaten / zutaten` | `zutaten` |  |  |
| `labeling.allergens` | array<string> | `allergene` | `allergene` |  |  |
| `labeling.contains_sulfites` | boolean | `artikel_sulfite / sulfite` |  |  |  |
| `labeling.best_before` | string | `artikel_mhd / mhd` | `mhd` |  |  |
| `labeling.label_text` | string | `artikel_labeltext / labeltext` | `labeltext` |  |  |
| `labeling.ingredients_note` | string |  | `vermerk_elabel` |  |  |
| `labeling.disposal_note` | string |  | `abfallhinweis` |  |  |
| `labeling.elabel_url` | string (uri) | `artikel_labellink` |  |  | read-only |
| `labeling.external_elabel_url` | string (uri) | `artikel_elabel_extern` |  |  |  |
| `media` | object |  |  |  |  |
| `media.images` | array<ProductImage> |  |  |  |  |
| `media.video_url` | string (uri) | `artikel_videolink` | `videolink` |  |  |
| `media.expertise_url` | string (uri) | `artikel_expertise` |  |  |  |
| `media.shop_url` | string (uri) |  | `shop_url` |  |  |
| `pricing` | object |  |  |  |  |
| `pricing.price` | Amount | `artikel_preis / bruttopreis` |  |  | read-only |
| `pricing.compare_at_price` | string | `artikel_streichpreis` |  |  | read-only |
| `pricing.price_per_liter` | string | `artikel_literpreis` |  |  | read-only |
| `pricing.price_per_kg` | string | `artikel_kilopreis` |  |  | read-only |
| `pricing.hide_unit_price` | boolean | `artikel_keinliterpreis` |  |  |  |
| `pricing.vat_rate` | Amount | `artikel_mwst / mwst` |  |  |  |
| `pricing.vat_rate_payable` | Amount | `mwst_abfuhr` |  |  |  |
| `pricing.free_shipping` | boolean | `artikel_versandfrei` |  |  |  |
| `prices` | array<ProductPrice> |  |  |  | read-only |
| `inventory` | object |  |  |  |  |
| `inventory.track_inventory` | boolean |  | `nichtinventar (inverted)` |  |  |
| `inventory.preferred_warehouse_id` | integer |  | `id_lager_vorzug` |  |  |
| `inventory.low_stock_threshold` | number | `artikel_bestand_warnung_ab` |  |  |  |
| `inventory.available` | number | `artikel_bestand` |  |  | read-only |
| `inventory.available_shop` | number | `artikel_bestand_webshop` |  |  | read-only |
| `inventory.available_group` | number | `artikel_bestand_firmenverbund` |  |  | read-only |
| `accounting` | object |  |  |  |  |
| `accounting.revenue_account_domestic` | string |  | `fibu_kto_innland` |  |  |
| `accounting.revenue_account_domestic_flat_rate` | string |  | `fibu_kto_pauschal_innland` |  |  |
| `accounting.revenue_account_domestic_tax_free` | string |  | `fibu_kto_de_steuerfrei` |  |  |
| `accounting.revenue_account_eu` | string |  | `fibu_kto_eu` |  |  |
| `accounting.revenue_account_non_eu` | string |  | `fibu_kto_drittland` |  |  |
| `accounting.revenue_account_foreign_flat_rate` | string |  | `fibu_kto_pauschal` |  |  |
| `accounting.discount_account_domestic` | string |  | `fibu_kto_inland_rabatt` |  |  |
| `accounting.discount_account_domestic_flat_rate` | string |  | `fibu_kto_inland_pausch_rabatt` |  |  |
| `accounting.discount_account_domestic_tax_free` | string |  | `fibu_kto_inland_frei_rabatt` |  |  |
| `accounting.discount_account_eu_tax_free` | string |  | `fibu_kto_eu_frei_rabatt` |  |  |
| `accounting.discount_account_eu_flat_rate` | string |  | `fibu_kto_eu_pausch_rabatt` |  |  |
| `accounting.discount_account_non_eu` | string |  | `fibu_kto_drittland_frei_rabatt` |  |  |
| `created_at` | string (date-time) |  |  |  | read-only |
| `updated_at` | string (date-time) | `artikel_last_modified` |  |  | read-only |
| `initial_stock` | number | `bestand` |  |  |  |
| `prices` | array<ProductPrice> | `bruttopreis + id_preiskategorie` |  |  |  |

### ProductPrice

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `price_list_id` | integer | `id_preiskategorie` |  |  |  |
| `price_list_name` | string |  |  |  | read-only |
| `gross_price` | Amount | `artikel_preis / bruttopreis` |  |  |  |
| `compare_at_price` | string | `artikel_streichpreis` |  |  |  |

### ProductStock

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `product_id` | integer |  |  |  |  |
| `available` | number | `artikel_bestand` |  |  |  |
| `reserved` | number |  |  |  |  |
| `available_group` | number | `artikel_bestand_firmenverbund` |  |  |  |
| `warehouses` | array<object> |  |  |  |  |
| `warehouses[].warehouse_id` | integer | `lagernr` |  |  |  |
| `warehouses[].on_hand` | number |  |  |  |  |
| `warehouses[].reserved` | number |  |  |  |  |
| `warehouses[].available` | number |  |  |  |  |

### StockMovement

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `warehouse_id` | integer |  |  |  |  |
| `target_warehouse_id` | integer |  |  |  |  |
| `quantity` | number |  |  |  |  |
| `reason` | string |  |  |  |  |
| `note` | string |  |  |  |  |

### ProductCategory

_Legacy: XML: getArtikelGruppen item_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `grp_nr` |  |  |  |
| `name` | string | `grp_name` |  |  |  |
| `description` | string | `grp_beschreibung` |  |  |  |

### MerchandiseGroup

_Legacy: XML: getWarengruppen item_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `warengruppe_nr` |  |  |  |
| `name` | string | `warengruppe_name` |  |  |  |
| `description` | string | `warengruppe_beschreibung` |  |  |  |
| `category` | object |  |  |  |  |
| `category.id` | integer | `warengruppe_kategorie_nr` |  |  |  |
| `category.name` | string | `warengruppe_kategorie_name` |  |  |  |
| `category.description` | string | `warengruppe_kategorie_beschreibung` |  |  |  |

### PriceList

_Legacy: Web: id_preiskategorie_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  |  |
| `name` | string |  |  |  |  |
| `prices_include_vat` | boolean |  |  |  |  |
| `default` | boolean |  |  |  |  |

### Warehouse

_Legacy: XML: lagernr · Web: id_lager_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  |  |
| `name` | string |  |  |  |  |
| `is_shop_warehouse` | boolean |  |  |  |  |

### Voucher

_Legacy: XML: getGutscheine gutschein_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `id_shop_gutschein` |  |  |  |
| `code` | string | `code` |  |  |  |
| `valid_until` | string (date) | `gueltig_bis` |  |  |  |
| `amount` | string | `wert` |  |  |  |
| `percent` | string | `prozent` |  |  |  |
| `minimum_order_value` | string | `ab_wert` |  |  |  |
| `remaining_uses` | integer | `nutzbar` |  |  |  |

### PaymentMethod

_Legacy: XML: zahlungsart / adr_id_zahlungsart · Web: zahlungsart_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  |  |
| `code` | string |  |  |  |  |
| `name` | string |  |  |  |  |
| `active` | boolean |  |  |  |  |

### ShippingMethod

_Legacy: XML: lieferarten_items / alle_lieferarten_items · Web: lieferart_id_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer | `alle_lieferarten_item_id` |  |  |  |
| `name` | string | `alle_lieferarten_name` |  |  |  |
| `carrier` | string |  |  |  |  |
| `available_in_shop` | boolean | `lieferarten_items` |  |  |  |

### Employee

_Legacy: Web: id_mitarbeiter_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `id` | integer |  |  |  |  |
| `name` | string |  |  |  |  |
| `active` | boolean |  |  |  |  |

### ShopSettings

_Legacy: XML: getEinstellungen_

| Attribute | Type | XML | Web | Values | Notes |
|---|---|---|---|---|---|
| `name` | string | `name` |  |  |  |
| `country` | string | `land` |  |  |  |
| `enabled_payment_method_ids` | array<integer> | `bar, vorkasse, bankeinzug, nachnahme, rechnung, rechnung_stammkunde, paypal_aktiv, sofort_aktiv, sumup_aktiv` |  |  |  |
| `cash_on_delivery_fee` | string | `nachnahme_betrag` |  |  |  |
| `invoice_only_for_returning_customers` | boolean | `rechnung_stammkunde` |  |  |  |
| `shipping_method_ids` | array<integer> | `lieferarten_items` |  |  |  |
| `shipping_rates` | array<object> | `zwoelf, fuenfzehn, sechtzehn, achtzehn, einundzwanzig, *_eu, *_ww` |  |  |  |
| `shipping_rates[].zone` | string |  |  |  |  |
| `shipping_rates[].bottles` | integer |  |  |  |  |
| `shipping_rates[].price` | Amount |  |  |  |  |
| `shipping_rates[].free_shipping` | boolean | `aktiv{n} / aktiv{n}_eu` |  |  |  |
| `free_shipping_rule` | object |  |  |  |  |
| `free_shipping_rule.mode` | string | `versandkosten` |  | `order_value`=0, `bottle_count`=1, `never`=2 |  |
| `free_shipping_rule.threshold_domestic` | string | `freiab` |  |  |  |
| `free_shipping_rule.threshold_foreign` | string | `freiab_ausland` |  |  |  |
| `free_shipping_rule.foreign_enabled` | boolean | `versandfrei_ausland` |  |  |  |
| `eu_shipping_enabled` | boolean | `vk_eu` |  |  |  |
| `minimum_order_quantity` | object |  |  |  |  |
| `minimum_order_quantity.domestic` | integer | `min_inland` |  |  |  |
| `minimum_order_quantity.foreign` | integer | `min_ausland` |  |  |  |
| `stock_check` | string | `bestandsgenau` |  | `false`=0, `on_checkout`=1, `on_checkout_with_warning`=2 |  |
| `double_opt_in_enabled` | boolean | `doi_aktiv` |  |  |  |
| `product_category_ids` | array<integer> | `allegruppen` |  |  |  |
| `price_list_id` | integer |  |  |  |  |
