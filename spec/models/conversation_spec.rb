require 'rails_helper'

RSpec.describe Conversation, type: :model do
  let(:user) { User.create!(email: 'u@test.com', password: 'password123', confirmed_at: Time.now) }
  let(:book) { user.books.create!(title: 'Test Book', status: 'ready') }

  it 'belongs to user and book' do
    conv = Conversation.create!(user: user, book: book)
    expect(conv.user).to eq(user)
    expect(conv.book).to eq(book)
  end
end
