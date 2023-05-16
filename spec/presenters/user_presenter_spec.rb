require 'rails_helper'

RSpec.describe UserPresenter, type: :presenter do
  subject(:user_presenter) { described_class.new(user) }

  describe '#full_name' do
    let(:user) do
      instance_double(User, first_name: first, last_name: last, email: 'email@example.com')
    end

    context 'with both names' do
      let(:first) { 'Han' }
      let(:last) { 'Solo' }

      it 'returns both names' do
        expect(described_class.new(user).full_name).to eq('Han Solo')
      end
    end

    context 'with a first name only' do
      let(:first) { 'Chewbacca' }
      let(:last) { '' }

      it "returns the first 2 letters of the user's email" do
        expect(described_class.new(user).full_name).to eq('em')
      end
    end

    context 'with a last name only' do
      let(:first) { '' }
      let(:last) { 'R2D2' }

      it "returns the first 2 letters of the user's email" do
        expect(described_class.new(user).full_name).to eq('em')
      end
    end
  end

  describe '#created_at' do
    let(:user) { instance_double(User, created_at: Time.new(2023, 1, 23, 12, 30, 0)) }

    it 'returns a formatted date' do
      expect(described_class.new(user).created_at).to eq('01/23/2023')
    end
  end
end
