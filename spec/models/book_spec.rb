require 'rails_helper'

RSpec.describe Book, type: :model do
  let(:user) { User.create!(email: 'u@test.com', password: 'password123', confirmed_at: Time.now) }

  it 'is invalid without title' do
    book = user.books.build(status: 'pending')
    expect(book).not_to be_valid
  end

  it 'is invalid with unknown status' do
    book = user.books.build(title: 'My Book', status: 'unknown')
    expect(book).not_to be_valid
  end

  it 'is valid with title and status' do
    book = user.books.build(title: 'My Book', status: 'pending')
    expect(book).to be_valid
  end

  it 'transitions status correctly' do
    book = user.books.create!(title: 'My Book', status: 'pending')
    book.update!(status: 'ready')
    expect(book.reload.status).to eq('ready')
  end
end
