json.extract! question, :id, :body, :start, :end, :created_at, :updated_at
json.url question_url(question, format: :json)
