# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# GAMES
["Super Mario Galaxy", "Minion Rush", "Ocarina of Time", "Cow", "Grand Theft Auto 4", "Just Dance 1935"].each do |game|
  Game.create!(
    name: game,
    description: "#{game} description..."
  )
end

# USERS
hashed_password = Devise::Encryptor.digest(User, "Pass1234")
now = Time.current

user = (1..200).map do |u|
  {
    name: "Test User No. #{u}",
    email: "test#{u}@test.local",
    encrypted_password: hashed_password,
    created_at: now,
    updated_at: now
  }
end

User.insert_all!(user)

# REVIEWS
feeling = ["LOVE", "HATE", "AM OKAY WITH", "AM ANGRY TOWARD", "AM JOYFILLED FOR", "WANT TO EXPLODE BECAUSE OF"]
300.times do
  Review.create!(
    user_id: User.all.sample.id,
    game_id: Game.all.sample.id,
    text: "I #{feeling.sample} this game!",
    rating: [nil, rand(1..10)].sample,
    liked: [true, false].sample
  )
end
