class PythonAiService
  BASE_URL = ENV.fetch('PYTHON_SERVICE_URL', 'http://localhost:5000')

  def self.ingest(book_id:, user_id:, file_path:, filename:)
    response = connection(timeout: 600).post('/ingest', { book_id: book_id, user_id: user_id, file_path: file_path, filename: filename }.to_json)
    JSON.parse(response.body)
  end

  def self.query(question:, user_id:, book_id:, history:)
    response = connection(timeout: 60).post('/query', { question: question, user_id: user_id, book_id: book_id, history: history }.to_json)
    JSON.parse(response.body)
  end

  def self.delete_book(user_id:, book_id:)
    connection.delete("/books/#{book_id}") { |req| req.body = { user_id: user_id }.to_json }
  end

  def self.connection(timeout: 30)
    Faraday.new(url: BASE_URL) do |f|
      f.headers['Content-Type'] = 'application/json'
      f.options.timeout = timeout
      f.options.open_timeout = 10
      f.adapter Faraday.default_adapter
    end
  end
  private_class_method :connection
end
