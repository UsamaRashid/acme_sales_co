# frozen_string_literal: true

require_relative 'validators/product_validator'
# Represents a single product in the inventory
class Product
  attr_reader :code, :name, :price

  def initialize(code:, name:, price:)
    # we need to catch on these errors early instead of doing defensive programing.
    ProductValidator.validate!(code: code, name: name, price: price)

    @code  = code
    @name  = name
    @price = price
  end
end
