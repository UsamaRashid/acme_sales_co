# ACME Sales Co – Basket System

This project implements a shopping basket system in Ruby that supports products, offers, and tiered delivery rules. It demonstrates clean object-oriented design, dependency injection, and a strategy pattern for extensibility.

## Components
### 1. Product

Represents an individual product.

Validations:

code and name must be present.

price must be numeric and greater than 0.

### 2. Catalogue

Stores all available products.

### 3. Basket

Represents a shopping basket/cart.

Handles adding products by code.

Calculates subtotal, applies offers, and calculates delivery charges.

Provides breakdowns and summaries:

subtotal – total before discounts and delivery.

discount_total – total discount applied.

delivery – delivery charge.

total – final total (subtotal − discount + delivery).

items_summary – quantity of each product in the basket.

Optional: basket can exist without delivery rules (pickup-only).

Optional: basket can exist without offers.

### 4. Offers

Base class: Offer – abstract class with apply(products) method.

Example: BogoHalfPrice

Buy one, get one half price for a specific product code.

Discount is applied to half the quantity of matching products.

Flexible – new offers can be added without modifying the basket.

### 5. Delivery Rules

Example: TieredDeliveryRule

Calculates delivery fees based on subtotal after discounts:

< $50 → $4.95

$50…$89.99 → $2.95

≥ $90 → $0.00 (free delivery)

Optional – basket can be pickup-only (no delivery fee).


### Assumptions

Catalogue Required: Basket cannot exist without a product catalogue.

Optional Offers: Basket works with or without offers.

Optional Delivery Rules: Basket may have delivery rules or be pickup-only.

Discounts Applied First: Delivery cost is calculated on the discounted subtotal.

Rounding: Totals are rounded to 2 decimal places.

Product Validation: Basket ensures a product exists in the catalogue before adding.

## To Start

```bash
ruby main.rb
```
## To Run Tests
```bash
rspec
```