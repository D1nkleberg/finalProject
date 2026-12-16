module GamesHelper
  def show_boxart(game, size, should_center=true, card=false)
    if game.boxart.attached?
      if should_center
        image_tag game.boxart.variant(resize_to_limit: [300, 300]), class: "#{size}-boxart mx-auto d-block"
      elsif card
        image_tag game.boxart.variant(resize_to_limit: [300, 300]), class: "card-img-top object-fit-cover w-100 h-100 #{size}-boxart"
      else
        image_tag game.boxart.variant(resize_to_limit: [300, 300]), class: "#{size}-boxart"
      end
    else
      if should_center
        "<i class=\"bi bi-image mx-auto d-flex justify-content-center #{size}-boxart\"></i>".html_safe
      else
        "<i class=\"bi bi-image #{size}-boxart\"></i>".html_safe
      end
    end
  end
end
