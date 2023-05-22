# frozen_string_literal: true

require 'rails_helper'

RSpec.describe User, type: :model do
  let(:code) { 'supersecretpassword123' }

  describe '#full_name' do
    let(:user) do
      User.create(first_name: first, last_name: last, email: 'email@example.com')
    end

    context 'with both names' do
      let(:first) { 'Han' }
      let(:last) { 'Solo' }

      it 'returns both names' do
        expect(user.full_name).to eq('Han Solo')
      end
    end

    context 'with a first name only' do
      let(:first) { 'Chewbacca' }
      let(:last) { '' }

      it "returns the first 2 letters of the user's email" do
        expect(user.full_name).to eq('em')
      end
    end

    context 'with a last name only' do
      let(:first) { '' }
      let(:last) { 'R2D2' }

      it "returns the first 2 letters of the user's email" do
        expect(user.full_name).to eq('em')
      end
    end
  end

  context 'validation' do
    it { should define_enum_for(:role).with_values(%i[user member admin]) }
    it { should have_many(:tasks) }
    it { should validate_uniqueness_of(:email).case_insensitive }
    it { should validate_presence_of(:email) }
    it { should_not validate_presence_of(:first_name) }
    it { should_not validate_presence_of(:last_name) }

    it 'denies short passwords' do
      user = User.create(email: 'test@example.com', password: 'word', password_confirmation: 'word')

      expect(user.errors[:password][0]).to include('is too short')
    end

    it 'accepts a valid email' do
      user = User.create(email: 'test@example.com', password: code, password_confirmation: code)

      expect(user.valid?).to be(true)
    end

    it 'denies previously used email with different casing' do
      user1 = User.create(email: 'test@example.com', password: code, password_confirmation: code)
      user2 = User.create(email: 'teST@example.com', password: code, password_confirmation: code)

      expect(user1.valid?).to be(true)
      expect(user2.valid?).to be(false)
    end

    it 'denies an invalid email' do
      user = User.create(email: 'not-an-email', password: code, password_confirmation: code)

      expect(user.errors[:email]).to include('is invalid')
    end

    it 'denies an invalid email domain' do
      user = User.create(email: 'sus@defnotadomain.com', password: code, password_confirmation: code)
      expect(user.errors[:email]).to include('is invalid')
    end

    it 'denies subaddressing an email' do
      user = User.create(email: 'hello+world@example.com', password: code, password_confirmation: code)
      expect(user.errors[:email]).to include('is invalid')
    end

    %w[gmail hotmail yahoo].each do |domain|
      it "denies #{domain} email domains" do
        user = User.create(email: "denylist@#{domain}.com", password: code, password_confirmation: code)

        expect(user.errors[:email]).to include('has an invalid domain')
      end
    end
  end
end
