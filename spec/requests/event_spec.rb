require 'rails_helper'

RSpec.describe "Events", type: :request do
  let(:user) { create(:user) }
  let(:category) { create(:category) }
  let(:event) { create(:event, user: user, category: category) }

  describe "POST /events" do
    context "when not logged in" do
      it "redirects to login" do
        post events_path, params: { event: attributes_for(:event) }
        expect(response).to redirect_to(new_user_session_path)
      end
    end

    context "when logged in" do
      it "creates event" do
        sign_in user
        expect {
          post events_path, params: { event: attributes_for(:event, category_id: category.id) }
        }.to change(Event, :count).by(1)
      end
    end
  end

  describe "DELETE /events/:id" do
    it "prevents deleting чужого event" do
      other_user = create(:user)
      other_event = create(:event, user: other_user)

      sign_in user
      delete event_path(other_event)

      expect(response).to redirect_to(events_path)
    end
  end
end
