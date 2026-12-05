# 投票者。ユーザ名とパスワードでログインする。
class Voter < ApplicationRecord
  has_many :vote_records

  # ユーザ名とパスワードが合う投票者を探す。
  #
  # username:: ユーザ名
  # password:: パスワード
  # 戻り値:: 合えば Voter、合わなければ nil
  def self.authenticate(username, password)
    voter = find_by(username: username.to_s)
    return unless voter && voter.password.present?

    voter if ActiveSupport::SecurityUtils.secure_compare(voter.password, password.to_s)
  end
end
