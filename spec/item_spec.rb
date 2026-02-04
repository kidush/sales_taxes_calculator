# frozen_string_literal: true

require 'spec_helper'

RSpec.describe Item do
  describe "#" do
    let(:params) { { description: "book", quantity: 2, unit_price: 12.49 } }
    let(:item) { described_class.new(**params) }

    it { expect(item.description).to eq("book") }
    it { expect(item.quantity).to eq(2) }
    it { expect(item.unit_price).to eq(12.49) }
  end

  describe "#total_price" do
    let(:item) { described_class.new(**params) }

    context "when the item is exempt of taxes and it's not imported" do
      let(:params) { { description: "book", quantity: 2, unit_price: 12.49 } }

      it "returns the total price of the item without the basic tax" do
        expect(item.total_price).to eq(24.98)
      end
    end

    context "when the item is exempt and imported" do
      let(:params) { { description: "imported box of chocolates", quantity: 1, unit_price: 10.00 } }

      it "returns the total price with an additional tax of 5%" do
        expect(item.total_price).to eq(10.50)
      end
    end

    context "when the item is not exempt and not imported" do
      let(:params) { { description: "music CD", quantity: 1, unit_price: 14.99 } }

      it "returns the total price with the basic tax of 10%" do
        expect(item.total_price).to eq(16.49)
      end
    end

    context "when the item is not exempt and imported" do
      let(:params) { { description: "imported bottle of perfume", quantity: 1, unit_price: 47.50 } }

      it "returns the total price with both basic tax and import duty" do
        expect(item.total_price).to eq(54.65)
      end
    end

    context "when the item has quantity greater than 1 with import tax" do
      let(:params) { { description: "imported box of chocolates", quantity: 3, unit_price: 11.25 } }

      it "returns the total price for all items" do
        expect(item.total_price).to eq(35.55)
      end
    end

    context "when the item is medical product" do
      let(:params) { { description: "packet of headache pills", quantity: 1, unit_price: 9.75 } }

      it "returns the total price without basic tax" do
        expect(item.total_price).to eq(9.75)
      end
    end

    context "when the item is food and not imported" do
      let(:params) { { description: "chocolate bar", quantity: 1, unit_price: 0.85 } }

      it "returns the total price without any tax" do
        expect(item.total_price).to eq(0.85)
      end
    end

    context "when the item is not exempt and not imported" do
      let(:params) { { description: "bottle of perfume", quantity: 1, unit_price: 18.99 } }

      it "returns the total price with basic tax" do
        expect(item.total_price).to eq(20.89)
      end
    end

    context "when the item is not exempt and imported with different price" do
      let(:params) { { description: "imported bottle of perfume", quantity: 1, unit_price: 27.99 } }

      it "returns the total price with both taxes" do
        expect(item.total_price).to eq(32.19)
      end
    end
  end
end
