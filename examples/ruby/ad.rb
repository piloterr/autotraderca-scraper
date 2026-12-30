# AutoTrader.ca Ad API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby ad.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/autotraderca/ad")
uri.query = URI.encode_www_form('query' => 'https://www.autotrader.ca/offers/toyota-rav4-xle-awd-fully-certified-with-warranty-gasoline-blue-cat_ma70gr201439va3714tr11876-6be7d3d5-d41f-499b-9249-ee12bc95915c')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
