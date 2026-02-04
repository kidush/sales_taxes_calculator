# frozen_string_literal: true

require 'spec_helper'


RSpec.describe Receipt do
  describe "#total_taxes" do
    context "input 1" do
      it "returns the total sales taxes" do
        items = [
          Item.new(description: "book", quantity: 2, unit_price: 12.49),
          Item.new(description: "music CD", quantity: 1, unit_price: 14.99),
          Item.new(description: "chocolate bar", quantity: 1, unit_price: 0.85)
        ]
        receipt = described_class.new(items)

        expect(receipt.total_taxes).to eq(1.50)
      end
    end

    context "input 2" do
      it "returns the total sales taxes" do
        items = [
          Item.new(description: "imported box of chocolates", quantity: 1, unit_price: 10.00),
          Item.new(description: "imported bottle of perfume", quantity: 1, unit_price: 47.50)
        ]
        receipt = described_class.new(items)

        expect(receipt.total_taxes).to eq(7.65)
      end
    end

    context "input 3" do
      it "returns the total sales taxes" do
        items = [
          Item.new(description: "imported bottle of perfume", quantity: 1, unit_price: 27.99),
          Item.new(description: "bottle of perfume", quantity: 1, unit_price: 18.99),
          Item.new(description: "packet of headache pills", quantity: 1, unit_price: 9.75),
          Item.new(description: "imported box of chocolates", quantity: 3, unit_price: 11.25)
        ]
        receipt = described_class.new(items)

        expect(receipt.total_taxes).to eq(7.90)
      end
    end
  end

  describe "#total" do
    context "input 1" do
      it "returns the total price" do
        items = [
          Item.new(description: "book", quantity: 2, unit_price: 12.49),
          Item.new(description: "music CD", quantity: 1, unit_price: 14.99),
          Item.new(description: "chocolate bar", quantity: 1, unit_price: 0.85)
        ]
        receipt = described_class.new(items)

        expect(receipt.total).to eq(42.32)
      end
    end

    context "input 2" do
      it "returns the total price" do
        items = [
          Item.new(description: "imported box of chocolates", quantity: 1, unit_price: 10.00),
          Item.new(description: "imported bottle of perfume", quantity: 1, unit_price: 47.50)
        ]
        receipt = described_class.new(items)

        expect(receipt.total).to eq(65.15)
      end
    end

    context "input 3" do
      it "returns the total price" do
        items = [
          Item.new(description: "imported bottle of perfume", quantity: 1, unit_price: 27.99),
          Item.new(description: "bottle of perfume", quantity: 1, unit_price: 18.99),
          Item.new(description: "packet of headache pills", quantity: 1, unit_price: 9.75),
          Item.new(description: "imported box of chocolates", quantity: 3, unit_price: 11.25)
        ]
        receipt = described_class.new(items)

        expect(receipt.total).to eq(98.38)
      end
    end
  end

  describe "#to_s" do
    it "returns the formatted receipt" do
      items = [
        Item.new(description: "book", quantity: 2, unit_price: 12.49),
        Item.new(description: "music CD", quantity: 1, unit_price: 14.99),
        Item.new(description: "chocolate bar", quantity: 1, unit_price: 0.85)
      ]
      receipt = described_class.new(items)

      expected = <<~RECEIPT.chomp
        2 book: 24.98
        1 music CD: 16.49
        1 chocolate bar: 0.85
        Sales Taxes: 1.50
        Total: 42.32
      RECEIPT

      expect(receipt.to_s).to eq(expected)
    end
  end
end
