# frozen_string_literal: true

class ProductValidator
  def self.validate!(code:, name:, price:)
    raise ArgumentError, 'code must be provided' if code.nil? || code.strip.empty?
    raise ArgumentError, 'name must be provided' if name.nil? || name.strip.empty?
    raise ArgumentError, 'price must be provided' if price.nil?
    raise ArgumentError, 'price must be numeric' unless price.is_a?(Numeric)
    raise ArgumentError, 'price must be greater than 0' unless price.positive?
  end
end
