require 'rails_helper'

RSpec.describe 'Books', type: :request do
  let(:user) { User.create!(email: 'u@test.com', password: 'password123', confirmed_at: Time.now) }

  before { sign_in user }

  describe 'GET /books' do
    it 'returns 200' do
      get books_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe 'POST /books' do
    it 'creates a book and enqueues ingestion job' do
      file = fixture_file_upload(Rails.root.join('spec/fixtures/test.txt'), 'text/plain')
      expect {
        post books_path, params: { book: { title: 'Test Book', document: file } }
      }.to have_enqueued_job(BookIngestionJob)
      expect(response).to redirect_to(books_path)
    end
  end
end
