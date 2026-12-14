class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable  

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  has_many :reviews
  has_many :games, through: :reviews
  
  validates :name, presence: true, uniqueness: { case_sensitive: false }

  has_one_attached :icon
end
