---
name: "purchase-order-intake"
description: "Use when reading a business's QuickBooks POs or sales orders (PDF) or Odoo exports (contacts, products, operation types, order lines) to turn them into projects, products and order lines."
---

# Purchase order intake: reading business documents and mapping their data

## QuickBooks Desktop PO / sales order PDFs
- Read text with positions (pdftotext -layout for a quick look; in the app, pdf.js items with x/y). Title top right: Purchase Order, Sales Order, Estimate, Invoice.
- Header boxes: Date and "P.O. No." (or S.O. No.), values in the row under the label. Project box: the QuickBooks job code (e.g. JOB001, JOB002). That code is the project; map it once to an the operations app project code and remember it (qbMap).
- Vendor block left, Ship To right (check that Ship To is the expected business and delivery address). First vendor line is the name; the rest is the address. India or China addresses mean an overseas supplier.
- Item table: Item, Description, Qty (SO: Ordered), Rate, Amount. Column headers are centered, so find where item codes and descriptions really start from the data. Descriptions wrap onto rows with no item or numbers: append them.
- Rate 0.00 or 0.01 means no price set yet. Never store it as a cost or price.
- Items starting "Cust-" (Cust-Cntrtp, Cust-Millwork, Cust-Vanity Base) are one-off custom pieces: match them on item plus description, not item alone. Other items (SKU-X-217, SKU-EXP-1001) are real codes.
- Use the vendor list to tell domestic suppliers from overseas ones.

## Odoo exports (xlsx or csv)
- Contacts (res.partner): Display Name, Email, Phone, Country, sometimes Tags, Is a Company. Ignore Avatar 128 (base64 images). About 1,000 rows, a few duplicate names.
- Products (product.template): Name, Internal Reference (the code, often CP-xxxxx or TR-xxxxx), Product Category (e.g. Components, Trading Items / Bath Items), Sales Price, Quantity On Hand, Unit.
- Operation types (stock.picking.type): Operation Type, Type of Operation (Receipt, Delivery, Internal Transfer, Manufacturing), Warehouse, Count Picking Ready, Waiting, Late, Backorders.
- Order lines, PO lines and invoices are detected by Order Reference, Received Qty, Amount Due.

## Turning them into data
- One PO becomes: a supplier (match by name, else Odoo contact, else new), a project (from the job code), order lines (status Ordered, PO number, cost only if a real rate), products (match by code; Cust- by description), and a PO follow-up record sent on the PO date. Follow the business's rules for overseas supplier orders.
- Bringing the same PO in again updates its lines, it doesn't add new ones.
- In the operations app this is all done by dropping the PDFs on Supply > PO follow-up, and Odoo files on Office > Odoo link. Use those screens when the user has the app; process the files by hand only for one-off questions.