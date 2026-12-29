N = ARGV[0].to_i

require "json"

def run(n)
  items = Array.new(n) do |i|
    {"id" => i, "name" => "item" + i.to_s, "tags" => ["a", "b", (i % 7).to_s],
     "score" => i * 37 % 101, "ok" => i % 3 == 0}
  end
  total = 0
  5.times do
    JSON.parse(JSON.generate(items)).each do |it|
      total += it["id"] + it["score"] + it["tags"].length + (it["ok"] ? 1 : 0) + it["name"].length
    end
  end
  total
end

puts run(N)
