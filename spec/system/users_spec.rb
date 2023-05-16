require 'system_helper'

RSpec.describe 'Users', type: :system do
  let(:admin) { User.create(email: 'admin@example.com', role: :admin) }
  let(:member) { User.create(email: 'member@example.com', role: :member) }
  let(:user) { User.create(email: 'user@example.com', role: :user) }

  context 'index' do
    context 'as an admin' do
      it 'displays users' do
        User.create(email: 'anotheruser@example.com')

        sign_in admin
        visit users_path

        expect(page).to have_selector('body')

        within('#new_user') do
          expect(page).to have_text('+ Create new user')
        end
        within('tbody') do
          User.limit(2).pluck(:email).each do |email|
            expect(page).to have_content(email)
          end
        end
      end
    end

    context 'as a non-admin' do
      it 'redirects' do
        visit new_user_path

        expect(page).to have_current_path(root_path)

        sign_in user
        visit users_path

        expect(page).to have_current_path(root_path)

        sign_in member
        visit users_path

        expect(page).to have_current_path(root_path)
      end
    end
  end
end
