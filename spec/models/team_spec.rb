require 'rails_helper'

RSpec.describe Team, type: :model do
  describe 'team columns' do
    it { should have_db_column(:name).of_type(:string) }
    it { should have_db_column(:mp).of_type(:integer) }
    it { should have_db_column(:won).of_type(:integer) }
    it { should have_db_column(:draw).of_type(:integer) }
    it { should have_db_column(:lose).of_type(:integer) }
    it { should have_db_column(:gf).of_type(:integer) }
    it { should have_db_column(:ga).of_type(:integer) }
    it { should have_db_column(:gd).of_type(:integer) }
    it { should have_db_column(:points).of_type(:integer) }
    it { should have_db_column(:created_at).of_type(:datetime).with_options(precision: 6, null: false) }
    it { should have_db_column(:updated_at).of_type(:datetime).with_options(precision: 6, null: false) }
  end

  describe 'team indexes' do
    it { should have_db_index(:name).unique }
  end

  describe 'team associations' do
    it { should have_many(:matches_a).class_name("Match").with_foreign_key(:team_a).dependent(:destroy) }
    it { should have_many(:matches_b).class_name("Match").with_foreign_key(:team_b).dependent(:destroy) }
    it { should have_many(:results).dependent(:destroy) }
  end

  describe 'team validations' do
    it { should validate_presence_of(:name) }
    it { should validate_uniqueness_of(:name).case_insensitive }
  end
end
