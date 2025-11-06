# main.rb
require_relative "./second_price_auction"

reserve_price = 100

bidders = {
  "A" => [110, 130],
  "B" => [],
  "C" => [125],
  "D" => [105, 115, 90],
  "E" => [132, 135, 140]
}

res = SecondPriceAuction.new(reserve_price: reserve_price, bidders: bidders).simulate
puts "Winner: #{res[:winner]} won the bid at the winning price of #{res[:price]}"