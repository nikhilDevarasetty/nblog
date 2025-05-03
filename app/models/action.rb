class Action < ApplicationRecord
  has_rich_text :review_text

  # review has_many likes
  has_many :likes, -> { where(action_type: :like) }, class_name: "Action", foreign_key: "sub_id"

  # review has_many reviews
  has_many :reviews, -> { where(action_type: :review) }, class_name: "Action", foreign_key: "sub_id"

  # reivew/like belongs to a review
  belongs_to :review, class_name: "Action", foreign_key: "sub_id"

  # review/like belongs to a user
  belongs_to :user, foreign_key: "obj_id"

  # review/like belongs to story
  belongs_to :story, foreign_key: "sub_id"

  enum :action_type, { like: 0, review: 1 }

  validates :action_type, presence: true
  validates :review_text, presence: true, if: -> { action_type == "review" }
end
