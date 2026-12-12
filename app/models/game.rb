class Game < ApplicationRecord
  has_many :reviews
  has_many :users, through: :reviews

  has_one_attached :boxart

  def rating
    ratings = reviews.where.not(rating: nil).pluck(:rating)
    return 0.0 if ratings.empty?

    (ratings.sum / ratings.size.to_f).round(1)
  end
end
