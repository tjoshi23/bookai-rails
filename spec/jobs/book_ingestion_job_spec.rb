require 'rails_helper'
require 'webmock/rspec'

RSpec.describe BookIngestionJob, type: :job do
  let(:user) { User.create!(email: 'u@test.com', password: 'password123', confirmed_at: Time.now) }
  let(:book) { user.books.create!(title: 'My Book', status: 'processing') }

  it 'updates book status to ready on success' do
    allow(ActiveStorage::Blob.service).to receive(:path_for).and_return('/tmp/test.txt')
    allow(PythonAiService).to receive(:ingest).and_return({ 'status' => 'ready' })

    BookIngestionJob.perform_now(book.id)
    expect(book.reload.status).to eq('ready')
  end

  it 'updates book status to failed when python returns failed' do
    allow(ActiveStorage::Blob.service).to receive(:path_for).and_return('/tmp/test.txt')
    allow(PythonAiService).to receive(:ingest).and_return({ 'status' => 'failed' })

    BookIngestionJob.perform_now(book.id)
    expect(book.reload.status).to eq('failed')
  end
end
