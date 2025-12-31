FactoryBot.define do
  factory :match do
    team_a { nil }
    team_b { nil }
    scheduled_on { Time.now.utc }
  end
end
