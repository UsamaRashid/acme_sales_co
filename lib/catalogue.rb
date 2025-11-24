# frozen_string_literal: true

# Catalogue has all of the products and has method to look up product by code
class Catalogue
  attr_reader :products

  def initialize(products = [])
    @products = products.map { |p| [p.code, p] }.to_h
  end

  def find_by_code(product_code)
    products[product_code]
  end
end
