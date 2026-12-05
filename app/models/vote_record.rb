# 投票者が 1 つの質問に投じた票。is_yes は賛成なら true、反対なら false、棄権なら nil。
class VoteRecord < ApplicationRecord
  belongs_to :voter
  belongs_to :question

  # 投票の選択肢と is_yes の値の対応。
  VALUES = { "yes" => true, "no" => false, "abstain" => nil }.freeze

  # 1 つの質問への票を記録する。すでに投票済みなら何もしない。
  #
  # question:: 質問
  # voter:: 投票者
  # vote_value:: "yes"・"no"・"abstain" のいずれか
  # 戻り値:: 記録した VoteRecord。投票済みか選択肢が不正なら nil
  def self.record_one_vote(question, voter, vote_value)
    return unless VALUES.key?(vote_value)
    return if exists?(question: question, voter: voter)

    logger.debug "Voter #{voter.id} answering #{vote_value} to question #{question.id}"
    create!(question: question, voter: voter, is_yes: VALUES[vote_value])
  end

  # 複数の質問への票をまとめて記録する。「Your vote?」のままの質問は記録しない。
  #
  # votes:: 質問 ID をキー、選択肢を値とする Hash (または ActionController::Parameters)
  # voter:: 投票者
  # 戻り値:: なし
  def self.record_votes(votes, voter)
    return if votes.nil?

    votes.each_pair do |question_id, vote_value|
      next if vote_value == "no_vote"

      question = Question.find_by(id: question_id)
      record_one_vote(question, voter, vote_value) if question
    end
  end
end
