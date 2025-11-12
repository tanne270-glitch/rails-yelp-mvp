# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb
puts "Cleaning database..."
Restaurant.destroy_all

puts "Creating restaurants..."
data = [
  { name: "Epicure",    address: "75008 Paris",      phone_number: "+33 1 42 65 05 61", category: "french" },
  { name: "Sushi Dai",  address: "Tsukiji, Tokyo",   phone_number: "+81 3-3547-6797",   category: "japanese" },
  { name: "Bella Roma", address: "Trastevere, Rome", phone_number: "+39 06 580 6408",   category: "italian" },
  { name: "Waffle Me",  address: "Brussels",         phone_number: "+32 2 548 0015",    category: "belgian" },
  { name: "Din Tai",    address: "Xinyi, Taipei",    phone_number: "+886 2 8101 7799",  category: "chinese" }
]
data.each { |attrs| Restaurant.create!(attrs) }
puts "Created #{Restaurant.count} restaurants."
