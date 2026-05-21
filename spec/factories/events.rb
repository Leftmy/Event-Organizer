FactoryBot.define do
  factory :event do
    title { "Test Event" }
    start_date { Date.today + 1.day }
    end_date { Date.today + 2.days }
    price { 100 }
    status { :planned }

    association :user
    association :category
  end
end
