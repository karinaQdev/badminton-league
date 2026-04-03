class Tournament < ApplicationRecord
  has_many :matches, dependent: :destroy

  validates :name, presence: true

  def winners
    return [] if leaderboard.empty?
    max_wins = leaderboard.first[1][:wins]
    leaderboard.select { |_, stats| stats[:wins] == max_wins }.map(&:first)
  end

  def leaderboard
    @leaderboard ||= begin
      stats = Hash.new { |h, k| h[k] = { wins: 0, losses: 0 } }

      matches.each do |match|
        stats[match.winner][:wins] += 1
        stats[match.loser][:losses] += 1
      end

      stats.sort_by { |_, v| -v[:wins] }
    end
  end
end
