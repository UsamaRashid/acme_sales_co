# frozen_string_literal: true

require 'spec_helper'
require_relative '../../lib/product'
require_relative '../../lib/offers/bogo_half_price'

RSpec.describe BogoHalfPrice do
  let(:red)   { Product.new(code: 'R01', name: 'Red Widget', price: 32.95) }
  let(:green) { Product.new(code: 'G01', name: 'Green Widget', price: 24.95) }

  # Pass product code as constructor
  let(:offer) { BogoHalfPrice.new('R01') }

  it 'returns 0 when no target product is present' do
    expect(offer.apply([green])).to eq(0.0)
  end

  it 'applies half price for a single pair of target products' do
    expect(offer.apply([red, red])).to eq((32.95 / 2).round(2))
  end

  it 'applies discount correctly for odd number of target products' do
    expect(offer.apply([red, red, red])).to eq((32.95 / 2).round(2))
  end

  it 'applies multiple discounts for multiple pairs' do
    expect(offer.apply([red, red, red, red])).to eq((32.95 / 2 * 2).round(2))
  end
end
