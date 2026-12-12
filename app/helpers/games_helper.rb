module GamesHelper
  def show_boxart(game)
    if game.boxart.attached?
      image_tag game.boxart.variant(resize_to_limit: [200, 200]), class: "mx-auto d-block"
    else
      "<i class=\"bi bi-image mx-auto d-flex justify-content-center\"></i>".html_safe
    end
  end
end
