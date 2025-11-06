class SecondPriceAuction
  def initialize(reserve_price:, bidders:)
    @reserve_price = reserve_price
    @bidders = bidders
    validate_inputs!
  end

  def simulate
    highest = highest_bid_by_bidder
    top_bid = highest.values.compact.max

    return { winner: nil, price: nil } if invalid_top_bid?(top_bid) || tie_at_top?(highest, top_bid)

    winner = winner_name(highest, top_bid)
    price = winning_price_from_non_winners(winner)
    { winner: winner, price: price }
  end

  private
  
  def highest_bid_by_bidder
    bidders = @bidders.transform_values { |bids| bids.max }
  end
  
  def invalid_top_bid?(top_bid)
    top_bid.nil? || top_bid < @reserve_price
  end
  
  def tie_at_top?(highest, top_bid)
    highest.values.count(top_bid) > 1
  end
  
  def winner_name(highest, top_bid)
    highest.key(top_bid)
  end
  
  def winning_price_from_non_winners(winner)
    all_eligible_prices = bidders_except_winner(winner).select { |b| b >= @reserve_price }
    return @reserve_price if all_eligible_prices.empty?
    return all_eligible_prices.max
  end

  def bidders_except_winner(winner)
    @bidders.reject { |name, _| name == winner }.values.flatten
  end

  def validate_inputs!
    raise ArgumentError, "reserve_price must be Integer >= 0" unless @reserve_price.is_a?(Integer) && @reserve_price >= 0
    raise ArgumentError, "bidders must be a Hash<String, Array<Integer>>" unless @bidders.is_a?(Hash)
    raise ArgumentError, "bidders name must be unique" if  @bidders.count != @bidders.keys.uniq.count
    @bidders.each do |name, bids|
      raise ArgumentError, "bidder names must be String" unless name.is_a?(String)
      raise ArgumentError, "bids for #{name} must be an Array" unless bids.is_a?(Array)
      raise ArgumentError, "all bids for #{name} must be Integers >= 0" unless bids.all? { |b| b.is_a?(Integer) && b >= 0 }
    end
  end
end