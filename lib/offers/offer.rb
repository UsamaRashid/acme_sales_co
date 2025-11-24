# frozen_string_literal: true

# Abstract base class for basket offers.
class Offer
  # Applies the offer to a basket or product list.
  # Should return the discount amount as a float.
  def apply(products)
    raise NotImplementedError, 'Subclasses must implement #apply'
  end
end
