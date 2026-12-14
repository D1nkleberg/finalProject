module UsersHelper
  def show_icon(user, size, should_center=true)
    if user.icon.attached?
      if should_center
        image_tag user.icon.variant(resize_to_limit: [200, 200]), class: "#{size}-icon mx-auto d-block rounded-circle"
      else
        image_tag user.icon.variant(resize_to_limit: [200, 200]), class: "#{size}-icon rounded-circle"
      end
    else
      if should_center
        "<i class=\"bi bi-person-circle #{size}-icon mx-auto d-flex justify-content-center\"></i>".html_safe
      else
        "<i class=\"bi bi-person-circle #{size}-icon\"></i>".html_safe
      end
    end
  end
end
