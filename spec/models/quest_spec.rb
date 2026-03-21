require 'rails_helper'

RSpec.describe Quest, type: :model do
  describe "association" do
    it { should belong_to(:user) }
  end

  describe "validations" do
    it { should validate_presence_of(:title) }
    it { should validate_presence_of(:description) }
    it { should validate_presence_of(:status) }
  end

  describe "enums" do
    it { should define_enum_for(:status).with_values(pending: 0, complete: 1, failed: 2).with_prefix(false) }
  end
end
