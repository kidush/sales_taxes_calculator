# frozen_string_literal: true

require_relative 'item'

class Receipt
  attr_reader :items

  def initialize(items)
    @items = items
  end

  def total_taxes
    items.sum(&:tax_amount).round(2)
  end

  def total
    items.sum(&:total_price).round(2)
  end

  def to_s
    text = ""
    items.each do |item|
      text += "#{item.quantity} #{item.description}: #{"%.2f" % item.total_price}\n"
    end
    text += "Sales Taxes: #{ "%.2f" % total_taxes}\n"
    text += "Total: #{"%.2f" % total}"

    text
  end
end
