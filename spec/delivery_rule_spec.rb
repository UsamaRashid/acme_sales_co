# frozen_string_literal: true

require 'spec_helper'
require_relative '../lib/delivery_rule'

RSpec.describe DeliveryRule do
  let(:delivery_rule) { DeliveryRule.new }

  it 'charges 4.95 for subtotal under 50' do
    expect(delivery_rule.calculate(40)).to eq(4.95)
  end

  it 'charges 2.95 for subtotal under 90' do
    expect(delivery_rule.calculate(70)).to eq(2.95)
  end

  it 'charges 0.0 for subtotal 90 or above' do
    expect(delivery_rule.calculate(120)).to eq(0.0)
  end
end
