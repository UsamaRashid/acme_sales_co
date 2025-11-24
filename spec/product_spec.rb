# frozen_string_literal: true

# spec/product_spec.rb
require 'spec_helper'
require_relative '../lib/product'
require_relative '../lib/validators/product_validator'

RSpec.describe Product do
  let(:valid_attributes) do
    { code: 'R01', name: 'Red Widget', price: 32.95 }
  end

  describe '#initialize' do
    it 'initializes with valid attributes' do
      product = Product.new(**valid_attributes)

      expect(product.code).to eq('R01')
      expect(product.name).to eq('Red Widget')
      expect(product.price).to eq(32.95)
    end

    it 'raises error when code is missing' do
      attrs = valid_attributes.merge(code: '')

      expect { Product.new(**attrs) }
        .to raise_error(ArgumentError, /code must be provided/)
    end

    it 'raises error when name is missing' do
      attrs = valid_attributes.merge(name: '')

      expect { Product.new(**attrs) }
        .to raise_error(ArgumentError, /name must be provided/)
    end

    it 'raises error when price is missing' do
      attrs = valid_attributes.merge(price: nil)

      expect { Product.new(**attrs) }
        .to raise_error(ArgumentError, /price must be provided/)
    end

    it 'raises error when price is not numeric' do
      attrs = valid_attributes.merge(price: 'free')

      expect { Product.new(**attrs) }
        .to raise_error(ArgumentError, /numeric/)
    end

    it 'raises error when price is not greater than zero' do
      attrs = valid_attributes.merge(price: 0)

      expect { Product.new(**attrs) }
        .to raise_error(ArgumentError, /greater than 0/)
    end
  end
end
