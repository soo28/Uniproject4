class Match < ApplicationRecord
	# Associations
	belongs_to :team_a, class_name: "Team", foreign_key: :team_a
	belongs_to :team_b, class_name: "Team", foreign_key: :team_b
	has_many :results, dependent: :destroy

	# Validations
	validates :scheduled_on, presence: true
end
