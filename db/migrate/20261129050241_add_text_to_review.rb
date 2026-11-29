class AddTextToReview < ActiveRecord::Migration[8.1]
  def change
    add_column :reviews, :text, :text
  end
end
