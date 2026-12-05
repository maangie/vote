# 投票の対象となる質問。受付期間 (start から end まで) を持つ。
class Question < ApplicationRecord
  has_many :vote_records

  # 受付期間中の質問のうち、その投票者がまだ投票していないものを返す。
  #
  # voter_id:: 投票者の ID
  # now:: 受付期間かどうかを判定する時刻
  # 戻り値:: Question の ActiveRecord::Relation
  def self.open_questions_for(voter_id, now: Time.current)
    where(start: ..now, end: now..)
      .where.not(id: VoteRecord.where(voter_id: voter_id).select(:question_id))
  end
end
