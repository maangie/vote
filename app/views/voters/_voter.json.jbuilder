json.extract! voter, :id, :username, :password, :created_at, :updated_at
json.url voter_url(voter, format: :json)
