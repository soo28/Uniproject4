class Team < ApplicationRecord
	# Associations
	has_many :matches_a, class_name: "Match", foreign_key: :team_a, dependent: :destroy
	has_many :matches_b, class_name: "Match", foreign_key: :team_b, dependent: :destroy
	has_many :results, dependent: :destroy

	# Validations
	validates :name, presence: true, uniqueness: { case_sensitive: false }

	# Instance Methods
	def matches
		matches_a | matches_b
	end
end
