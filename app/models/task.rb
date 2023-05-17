class Task < ApplicationRecord
  belongs_to :author, class_name: 'User', foreign_key: :author_id
  belongs_to :assignee, class_name: 'User', foreign_key: :assignee_id

  validates :title, presence: true
  validates :author_id, presence: true
  validates :assignee_id, presence: true
end
