FactoryBot.define do
  factory :quest do
    title { "MyString" }
    description { "MyText" }
    status { 1 }
    user { nil }
  end
end
