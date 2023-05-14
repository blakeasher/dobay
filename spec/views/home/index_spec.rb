# frozen_string_literal: true

require 'rails_helper'

RSpec.describe 'home/index', type: :view do
  it 'renders a home page' do
    render

    expect(rendered).to include('Home')
  end
end
