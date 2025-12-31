require 'rails_helper'

RSpec.describe Match, type: :model do
  describe 'match columns' do
    it { should have_db_column(:team_a).of_type(:integer) }
    it { should have_db_column(:team_b).of_type(:integer) }
    it { should have_db_column(:scheduled_on).of_type(:datetime) }
    it { should have_db_column(:created_at).of_type(:datetime).with_options(precision: 6, null: false) }
    it { should have_db_column(:updated_at).of_type(:datetime).with_options(precision: 6, null: false) }
  end

  describe 'match indexes' do
    it { should have_db_index(:team_a) }
    it { should have_db_index(:team_b) }
  end

  describe 'match associations' do
    it { should belong_to(:team_a).class_name("Team").with_foreign_key(:team_a) }
    it { should belong_to(:team_b).class_name("Team").with_foreign_key(:team_b) }
    it { should have_many(:results).dependent(:destroy) }
  end

  describe 'match validations' do
    it { should validate_presence_of(:scheduled_on) }
  end
end
