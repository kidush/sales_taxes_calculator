# frozen_string_literal: true

class Item
  ROUNDED_UP_LIMIT = 0.05
  EXEMPTS_KEYWORDS = %w(book chocolate headache pill).freeze

  attr_reader :description, :quantity, :unit_price

  def initialize(description:, quantity:, unit_price:)
    @description = description
    @quantity = quantity.to_i
    @unit_price = unit_price.to_f
  end

  def total_price
    ((unit_price + tax) * quantity).round(2)
  end


  def tax_amount
    tax * quantity
  end

  private

  def tax
    value  = 0
    value += basic_tax unless exempt?
    value += imported_tax if imported?

    value
  end

  def raw_tax(tax)
    unit_price * tax
  end

  def basic_tax
    (raw_tax(0.10) / ROUNDED_UP_LIMIT).ceil * ROUNDED_UP_LIMIT
  end

  def imported_tax
    (raw_tax(0.05) / ROUNDED_UP_LIMIT).ceil * ROUNDED_UP_LIMIT
  end

  def exempt?
    EXEMPTS_KEYWORDS.any? { description.match?(it) }
  end

  def imported?
    description.split.include?("imported")
  end
end



