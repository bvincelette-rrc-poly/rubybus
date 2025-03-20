require 'csv'

# 清空所有表
BusStop.destroy_all
Passenger.destroy_all
Route.destroy_all
BusStopsRoute.destroy_all

# 数据源 1：从 CSV 文件导入公交车站
CSV.foreach(Rails.root.join('db', 'bus_stops.csv'), headers: true) do |row|
  BusStop.create!(
    name: row['name'],
    address: row['address'],
    latitude: row['latitude'].to_f,
    longitude: row['longitude'].to_f
  )
end

# 数据源 2：生成额外的 20 条公交车站数据
20.times do |i|
  BusStop.create!(
    name: "Stop #{i + 1}",
    address: "#{i + 1} Street, Winnipeg",
    latitude: 49.89 + (i * 0.01),
    longitude: -97.13 - (i * 0.01)
  )
end

# 数据源 3：从 routes.csv 导入路线 + 手动创建的路线
routes = [
  Route.create!(name: "Route 1 - Downtown Loop"),
  Route.create!(name: "Route 2 - North Express"),
  Route.create!(name: "Route 3 - South Line")
]
CSV.foreach(Rails.root.join('db', 'routes.csv'), headers: true) do |row|
  routes << Route.create!(name: row['name'])
end

# 关联公交车站和路线
bus_stops = BusStop.all
bus_stops.each do |bus_stop|
  selected_routes = routes.sample(rand(1..2)) # 随机选 1 或 2 条路线
  selected_routes.each do |route|
    BusStopsRoute.create!(bus_stop: bus_stop, route: route)
  end
end

# 数据源 2（Faker）：生成 200 条乘客数据
200.times do
  bus_stop = bus_stops.sample
  Passenger.create!(
    bus_stop: bus_stop,
    daily_count: Faker::Number.between(from: 50, to: 1000)
  )
end

puts "Seeded #{BusStop.count} bus stops, #{Route.count} routes, #{BusStopsRoute.count} associations, and #{Passenger.count} passengers."