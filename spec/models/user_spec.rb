require 'rails_helper'

RSpec.describe User, type: :model do
  it "validates email presence" do
    user = build(:user, email: nil)
    expect(user).not_to be_valid
  end

  it "validates email uniqueness" do
    create(:user, email: "test@example.com")
    user = build(:user, email: "test@example.com")
    expect(user).not_to be_valid
  end

  it { should have_many(:events).dependent(:destroy) }
end
