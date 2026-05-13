require 'rails_helper'

RSpec.describe Message, type: :model do
  let(:user) { User.create!(email: 'u@test.com', password: 'password123', confirmed_at: Time.now) }
  let(:book) { user.books.create!(title: 'Test Book', status: 'ready') }
  let(:conv) { Conversation.create!(user: user, book: book) }

  it 'is invalid without role' do
    msg = conv.messages.build(content: 'Hello')
    expect(msg).not_to be_valid
  end

  it 'is invalid with unknown role' do
    msg = conv.messages.build(role: 'robot', content: 'Hello')
    expect(msg).not_to be_valid
  end

  it 'is valid with user role and content' do
    msg = conv.messages.build(role: 'user', content: 'Hello')
    expect(msg).to be_valid
  end
end
