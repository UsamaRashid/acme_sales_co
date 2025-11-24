# frozen_string_literal: true

require 'spec_helper'
require_relative '../lib/product'
require_relative '../lib/catalogue'

RSpec.describe Catalogue do
  let(:red)   { Product.new(code: 'R01', name: 'Red Widget', price: 32.95) }
  let(:green) { Product.new(code: 'G01', name: 'Green Widget', price: 24.95) }
  let(:blue)  { Product.new(code: 'B01', name: 'Blue Widget', price: 7.95) }

  let(:catalogue) { Catalogue.new([red, green, blue]) }

  describe '#initialize' do
    it 'stores products as a hash keyed by code' do
      expect(catalogue.products['R01']).to eq(red)
      expect(catalogue.products['G01']).to eq(green)
      expect(catalogue.products['B01']).to eq(blue)
    end
  end

  describe '#find_by_code' do
    it 'returns the product for a valid code' do
      expect(catalogue.find_by_code('R01')).to eq(red)
    end

    it 'returns nil for an unknown product code' do
      expect(catalogue.find_by_code('X99')).to be_nil
    end
  end
end
