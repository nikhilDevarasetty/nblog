class Story < ApplicationRecord
  has_rich_text :content

  belongs_to :user
  has_many :story_tags
  has_many :tags, through: :story_tags

  validates :content, presence: true, if: -> { status == "published" }

  enum :status, { draft: 0, published: 1, archived: 2 }, default: :draft
end
