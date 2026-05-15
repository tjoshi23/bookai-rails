class BookIngestionJob < ApplicationJob
  queue_as :default

  def perform(book_id)
    book = Book.find(book_id)
    file_path = ActiveStorage::Blob.service.path_for(book.document.key)
    filename  = book.document.filename.to_s
    result = PythonAiService.ingest(book_id: book.id, user_id: book.user_id, file_path: file_path, filename: filename)
    book.update!(status: result['status'] == 'ready' ? 'ready' : 'failed')
  rescue => e
    Book.find_by(id: book_id)&.update(status: 'failed')
    raise
  end
end
