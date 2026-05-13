require 'rails_helper'
require 'webmock/rspec'

RSpec.describe 'Messages', type: :request do
  let(:user) { User.create!(email: 'u@test.com', password: 'password123', confirmed_at: Time.now) }
  let(:book) { user.books.create!(title: 'Test Book', status: 'ready') }
  let(:conversation) { Conversation.create!(user: user, book: book) }

  before { sign_in user }

  describe 'POST /books/:book_id/conversations/:conversation_id/messages' do
    it 'saves user and assistant messages and redirects' do
      stub_request(:post, 'http://localhost:5000/query')
        .to_return(status: 200, body: '{"answer":"Great question!"}', headers: { 'Content-Type' => 'application/json' })

      expect {
        post book_conversation_messages_path(book, conversation),
             params: { content: 'What is this book about?' }
      }.to change(Message, :count).by(2)

      expect(response).to redirect_to(book_conversation_path(book, conversation))
    end
  end
end
