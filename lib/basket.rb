# frozen_string_literal: true

# This represents a basket or a cart which will apply offers calculate delivery charges etc.
class Basket
  attr_reader :catalogue, :delivery_rule, :offers, :items

  def initialize(catalogue:, delivery_rule: nil, offers: [])
    @catalogue     = catalogue
    @delivery_rule = delivery_rule
    @offers        = offers
    @items         = []
  end

  # Add product by code
  def add(product_code)
    product = catalogue.find_by_code(product_code)
    raise ArgumentError, "Unknown product code: #{product_code}" unless product

    items << product
  end

  # Subtotal before discounts
  def subtotal
    items.sum(&:price)
  end

  # Total discount from all offers
  def discount_total
    offers.sum { |offer| offer.apply(items) }
  end

  # Delivery cost after discounts
  def delivery
    return 0.0 unless delivery_rule

    delivery_rule.calculate(subtotal - discount_total)
  end

  # Total cost
  def total
    (subtotal - discount_total + delivery).round(2)
  end

  def total_formatted
    "$#{'%.2f' % total}"
  end

  # Breakdown of costs
  def breakdown
    {
      subtotal: subtotal.round(2),
      discount: discount_total.round(2),
      delivery: delivery.round(2),
      total: total
    }
  end

  # Summary of items and quantities
  def items_summary
    summary = Hash.new(0)
    items.each { |item| summary[item.code] += 1 }
    summary
  end

  # Reset basket
  def clear
    items.clear
  end
end
