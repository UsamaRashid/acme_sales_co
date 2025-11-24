# frozen_string_literal: true

require 'spec_helper'
require_relative '../lib/product'
require_relative '../lib/catalogue'
require_relative '../lib/delivery_rule'
require_relative '../lib/offers/bogo_half_price'
require_relative '../lib/basket'

RSpec.describe Basket do
  let(:red)   { Product.new(code: 'R01', name: 'Red Widget', price: 32.95) }
  let(:green) { Product.new(code: 'G01', name: 'Green Widget', price: 24.95) }
  let(:blue)  { Product.new(code: 'B01', name: 'Blue Widget', price: 7.95) }

  let(:catalogue) { Catalogue.new([red, green, blue]) }
  let(:delivery_rule) { DeliveryRule.new }
  let(:offer) { BogoHalfPrice.new('R01') }

  let(:basket) { Basket.new(catalogue: catalogue, delivery_rule: delivery_rule, offers: [offer]) }

  context 'adding products' do
    it 'adds products by code' do
      basket.add('R01')
      basket.add('G01')
      expect(basket.items.map(&:code)).to eq(%w[R01 G01])
    end

    it 'raises error for unknown product code' do
      expect { basket.add('X99') }.to raise_error(ArgumentError)
    end
  end

  context 'totals and discounts' do
    it 'B01, G01 → 37.85' do
      basket.add('B01')
      basket.add('G01')
      expect(basket.total).to eq(37.85)
    end

    it 'R01, R01 → 54.37' do
      basket.add('R01')
      basket.add('R01')
      expect(basket.total).to eq(54.37)
    end

    it 'R01, G01 → 60.85' do
      basket.add('R01')
      basket.add('G01')
      expect(basket.total).to eq(60.85)
    end

    it 'B01, B01, R01, R01, R01 → 98.27' do
      basket.add('B01')
      basket.add('B01')
      basket.add('R01')
      basket.add('R01')
      basket.add('R01')
      expect(basket.total).to eq(98.27)
    end
  end

  context 'basket without delivery' do
    let(:basket_no_delivery) { Basket.new(catalogue: catalogue, delivery_rule: nil, offers: [offer]) }

    it 'calculates total without delivery cost' do
      basket_no_delivery.add('B01')
      basket_no_delivery.add('G01')
      expect(basket_no_delivery.total).to eq(7.95 + 24.95)
    end
  end

  context 'breakdown and summary' do
    before do
      basket.add('B01')
      basket.add('R01')
      basket.add('R01')
    end

    it 'returns correct breakdown' do
      breakdown = basket.breakdown
      expect(breakdown[:subtotal]).to eq((7.95 + 32.95 * 2).round(2))
      expect(breakdown[:discount]).to eq((32.95 / 2).round(2))
      expect(breakdown[:delivery]).to eq(2.95)
      expect(breakdown[:total]).to eq(basket.total)
    end

    it 'returns correct items summary' do
      expect(basket.items_summary).to eq({ 'B01' => 1, 'R01' => 2 })
    end

    it 'clears basket' do
      basket.clear
      expect(basket.items).to be_empty
    end
  end
end
