json.extract! vote_record, :id, :voter_id, :question_id, :is_yes, :created_at, :updated_at
json.url vote_record_url(vote_record, format: :json)
