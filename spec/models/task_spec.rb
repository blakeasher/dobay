require 'rails_helper'

RSpec.describe Task, type: :model do
  it { should belong_to(:author) }
  it { should belong_to(:assignee) }
  it { should validate_presence_of(:title) }
  it { should validate_presence_of(:author_id) }
  it { should validate_presence_of(:assignee_id) }
end
