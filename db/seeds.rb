require 'csv'
require 'faker'

Review.destroy_all
Restaurant.destroy_all
City.destroy_all

puts "Creating cities..."
cities = ["Winnipeg", "Toronto", "Vancouver", "Calgary"].map do |city_name|
  City.create!(name: city_name)
end

puts "Importing restaurants from CSV..."
CSV.foreach(Rails.root.join('lib/data/restaurants.csv'), headers: true) do |row|
  city = City.find_or_create_by!(name: row["city"])
  
  Restaurant.create!(
    name: row["name"],
    address: row["address"],
    rating: row["rating"],
    city: city
  )
end

puts "Creating fake restaurants..."
20.times do
  Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.full_address,
    rating: rand(3.0..5.0).round(1),
    city: City.all.sample
  )
end

puts "Creating reviews..."
Restaurant.all.each do |restaurant|
  rand(3..8).times do
    Review.create!(
      content: Faker::Restaurant.review,
      rating: rand(1..5),
      restaurant: restaurant
    )
  end
end

puts "Done seeding!"
