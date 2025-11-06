require_relative "../bid_auction"

RSpec.describe SecondPriceAuction do
  describe "#simulate" do
  context "When the bids are valid" do
    it "returns the winner and the price price of the winning bid" do
      bidders = {
        "A" => [110, 130],
        "B" => [],
        "C" => [125],
        "D" => [105, 115, 90],
        "E" => [132, 135, 140]
      }
      result = SecondPriceAuction.new(reserve_price: 100, bidders: bidders).simulate
      expect(result[:winner]).to eq("E")
      expect(result[:price]).to eq(130)
      end
    end

    context "When the bids are invalid because no bids are above the reserve price" do
      it "returns no winner and price nil" do
        bidders = {
          "A" => [110, 130],
          "B" => [],
          "C" => [125],
          "D" => [105, 115, 90],
          "E" => [132, 135, 140]
        }
        result = SecondPriceAuction.new(reserve_price: 150, bidders: bidders).simulate
        expect(result[:winner]).to be_nil
        expect(result[:price]).to be_nil
      end
    end

    context "When the bids are invalid because there is a tie at the top" do
      it "returns no winner and price nil" do
        bidders = {
          "A" => [110, 140],
          "B" => [],
          "C" => [125],
          "D" => [105, 115, 90],
          "E" => [132, 135, 140]
        }
        result = SecondPriceAuction.new(reserve_price: 100, bidders: bidders).simulate
        expect(result[:winner]).to be_nil
        expect(result[:price]).to be_nil
      end
    end
  end

  context ".validate_inputs!" do
    it "raises an error if reserve_price is not an integer" do
      bidders = { "A" => [110, 130] }
      expect { SecondPriceAuction.new(reserve_price: "100", bidders: bidders) }.to raise_error(ArgumentError)
    end

    it "raises an error if bidders is not a hash" do
      expect { SecondPriceAuction.new(reserve_price: 100, bidders: "A") }.to raise_error(ArgumentError)
    end

    it "raises an error if bidder names are not strings" do
      expect { SecondPriceAuction.new(reserve_price: 100, bidders: { 1 => [110, 130] }) }.to raise_error(ArgumentError)
    end
  end
end