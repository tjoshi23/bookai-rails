require 'rails_helper'
require 'webmock/rspec'

RSpec.describe PythonAiService do
  let(:base_url) { 'http://localhost:5000' }

  describe '.ingest' do
    it 'posts to /ingest and returns parsed response' do
      stub_request(:post, "#{base_url}/ingest")
        .with(body: { book_id: 1, user_id: 2, file_path: '/tmp/book.pdf' }.to_json)
        .to_return(status: 200, body: '{"status":"ready","book_id":1}', headers: { 'Content-Type' => 'application/json' })

      result = PythonAiService.ingest(book_id: 1, user_id: 2, file_path: '/tmp/book.pdf')
      expect(result['status']).to eq('ready')
    end
  end

  describe '.query' do
    it 'posts to /query and returns answer' do
      stub_request(:post, "#{base_url}/query")
        .to_return(status: 200, body: '{"answer":"The theme is growth."}', headers: { 'Content-Type' => 'application/json' })

      result = PythonAiService.query(question: 'theme?', user_id: 1, book_id: 1, history: [])
      expect(result['answer']).to eq('The theme is growth.')
    end
  end

  describe '.delete_book' do
    it 'sends DELETE to /books/:id' do
      stub_request(:delete, "#{base_url}/books/42")
        .to_return(status: 200, body: '{"status":"deleted"}')

      expect { PythonAiService.delete_book(user_id: 1, book_id: 42) }.not_to raise_error
    end
  end
end
