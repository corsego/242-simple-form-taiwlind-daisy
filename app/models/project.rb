class Project < ApplicationRecord
  has_one_attached :document
  has_many_attached :attachments
  validates :name, presence: true
end
