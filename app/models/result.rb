class Result < ApplicationRecord
  # Associations
  belongs_to :match
  belongs_to :team
end
