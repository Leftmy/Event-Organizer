require 'rails_helper'

RSpec.describe Event, type: :model do
  let(:user) { create(:user) }
  let(:category) { create(:category) }

  describe "validations" do
    it "is valid with valid attributes" do
      event = build(:event, user: user, category: category)
      expect(event).to be_valid
    end

    it "requires title" do
      event = build(:event, title: nil)
      expect(event).not_to be_valid
    end

    it "validates title length" do
      event = build(:event, title: "a")
      expect(event).not_to be_valid
    end

    it "validates price >= 0" do
      event = build(:event, price: -10)
      expect(event).not_to be_valid
    end

    it "validates end_date after start_date" do
      event = build(:event,
                    start_date: Date.today,
                    end_date: Date.yesterday)
      expect(event).not_to be_valid
    end
  end

  describe "associations" do
    it { should belong_to(:user) }
    it { should belong_to(:category) }
    it { should have_many(:participants).dependent(:destroy) }
  end

  describe "scopes" do
    it ".planned_events returns planned events" do
      event = create(:event, status: :planned)
      expect(Event.planned_events).to include(event)
    end

    it ".completed_events returns completed events" do
      event = create(:event, status: :completed)
      expect(Event.completed_events).to include(event)
    end

    it ".free returns only free events" do
      free_event = create(:event, price: 0)
      paid_event = create(:event, price: 50)

      expect(Event.free).to include(free_event)
      expect(Event.free).not_to include(paid_event)
    end

    it ".this_week returns events in current week" do
      event = create(:event, start_date: Date.today)
      expect(Event.this_week).to include(event)
    end
  end
end
