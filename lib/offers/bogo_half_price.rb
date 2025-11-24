# frozen_string_literal: true

require_relative 'offer'

# Buy one get one half-price offer for a given product code.
class BogoHalfPrice < Offer
  attr_reader :target_code

  # target_code: string, e.g. 'R01'
  def initialize(target_code)
    super()
    @target_code = target_code
  end

  # products: array of Product instances
  # returns: discount in dollars
  def apply(products)
    applicable_items = products.select { |p| p.code == target_code }

    return 0.0 if applicable_items.empty?

    # Every second item is half price
    half_price_count = applicable_items.count / 2
    discount = half_price_count * (applicable_items.first.price / 2.0)

    discount.round(2)
  end
end
