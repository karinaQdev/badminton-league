module Player::Stats
  extend ActiveSupport::Concern

  included do
    # These methods use .size instead of .count to avoid N+1 queries
    # when the associations are preloaded with .includes()
    def win_count
      wins.size
    end

    def loss_count
      losses.size
    end

    def total_matches
      win_count + loss_count
    end

    def win_rate
      return 0 if total_matches.zero?
      (win_count.to_f / total_matches * 100).round(1)
    end
  end
end
