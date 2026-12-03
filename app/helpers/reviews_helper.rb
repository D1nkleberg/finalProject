module ReviewsHelper
  def rating_stars
    stars = []
    @review.rating.times do |i|
      i += 1
      if i % 2 == 0
        stars.append '<i class="bi bi-star-fill"></i>'
      elsif i + 1 > @review.rating.size
        stars.append '<i class="bi bi-star-half"></i>'
      end
    end
    stars.join("").html_safe
  end

  def rating_heart
    @review.liked ? '<i class="bi bi-heart-fill"></i>'.html_safe : ""
  end
end
