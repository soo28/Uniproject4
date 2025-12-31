require 'rails_helper'

RSpec.describe Result, type: :model do
  describe 'result columns' do
    it { should have_db_column(:match_id).of_type(:integer).with_options(null: false) }
    it { should have_db_column(:team_id).of_type(:integer).with_options(null: false) }
    it { should have_db_column(:won).of_type(:boolean).with_options(default: false) }
    it { should have_db_column(:lose).of_type(:boolean).with_options(default: false) }
    it { should have_db_column(:draw).of_type(:boolean).with_options(default: false) }
    it { should have_db_column(:created_at).of_type(:datetime).with_options(precision: 6, null: false) }
    it { should have_db_column(:updated_at).of_type(:datetime).with_options(precision: 6, null: false) }
  end

  describe 'result indexes' do
    it { should have_db_index(:match_id) }
    it { should have_db_index(:team_id) }
    it { should have_db_index(:won) }
    it { should have_db_index(:lose) }
    it { should have_db_index(:draw) }
  end

  describe 'result associations' do
    it { should belong_to(:match) }
    it { should belong_to(:team) }
  end
end
