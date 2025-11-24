# frozen_string_literal: true

# Calculates delivery cost for the basket.
class DeliveryRule
  def calculate(subtotal)
    return 4.95 if subtotal < 50
    return 2.95 if subtotal < 90

    0.0
  end
end
