# frozen_string_literal: true

require_relative 'lib/product'
require_relative 'lib/catalogue'
require_relative 'lib/delivery_rule'
require_relative 'lib/offers/bogo_half_price'
require_relative 'lib/basket'

# --- Setup Products ---
red   = Product.new(code: 'R01', name: 'Red Widget', price: 32.95)
green = Product.new(code: 'G01', name: 'Green Widget', price: 24.95)
blue  = Product.new(code: 'B01', name: 'Blue Widget', price: 7.95)

# --- Setup Catalogue ---
catalogue = Catalogue.new([red, green, blue])

# --- Setup Delivery Rule ---
delivery_rule = DeliveryRule.new

# --- Setup Offers ---
bogo_red = BogoHalfPrice.new('R01')

# --- Example baskets ---
example_baskets = [
  { items: %w[B01 G01], expected_total: 37.85 },
  { items: %w[R01 R01], expected_total: 54.37 },
  { items: %w[R01 G01], expected_total: 60.85 },
  { items: %w[B01 B01 R01 R01 R01], expected_total: 98.27 }
]

example_baskets.each_with_index do |basket_data, index|
  basket = Basket.new(catalogue: catalogue, delivery_rule: delivery_rule, offers: [bogo_red])

  # Add items
  basket_data[:items].each { |code| basket.add(code) }

  # Print results
  puts "Basket #{index + 1}: " + basket_data[:items].join(', ')
  puts "Subtotal: $#{basket.subtotal.round(2)}"
  puts "Discount: $#{basket.discount_total.round(2)}"
  puts "Delivery: $#{basket.delivery.round(2)}"
  puts "Total: $#{basket.total} (Expected: $#{basket_data[:expected_total]})"
  puts '-' * 40
end

