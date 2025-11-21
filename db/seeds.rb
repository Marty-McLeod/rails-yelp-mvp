# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "faker"

CATEGORIES = ["chinese", "italian", "japanese", "french", "belgian"]

# Generate fake restaurant models in DB & validate to user
puts "==" * 20
puts "Cleaning database..."
Restaurant.destroy_all
Review.destroy_all
puts "DB records found: #{Restaurant.count} (Restaurant)"
puts "DB records found: #{Review.count} (Review)"
puts "--" * 20

10.times.with_index do |new, index|
  category = CATEGORIES[rand(0...CATEGORIES.length)]
  puts "Creating record ##{index + 1}..."

  Restaurant.create!(
    name: Faker::Restaurant.name,
    address: Faker::Address.street_address,
    phone_number: Faker::PhoneNumber.phone_number_with_country_code,
    category: category)
end

# Create dummy reviews for test purposes
restaurants = Restaurant.all

restaurants.each do |r|
    3.times do |review|
      Review.create!(
        restaurant_id: r.id,
        content: Faker::Lorem.paragraph,
        rating: rand(0..5)
      )
    end
end

records = Restaurant.all
records.each do |r|
  puts ">> #{r.id}: #{r.name}, #{r.address}, #{r.phone_number}"

  puts "Reviews:"
  reviews = r.reviews.all
  reviews.each do |review|
    puts "#{review.content}"
    puts "Rating: #{review.rating}"
  end
  puts "-" * 10
end

puts "#{Restaurant.count} records created!"
puts "--" * 20
