FactoryBot.define do
  factory :result do
    match { nil }
    team { nil }
    won { false }
    lose { false }
    draw { false }
  end
end
