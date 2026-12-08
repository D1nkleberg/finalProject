module UsersHelper
  def show_icon(user, size)
    if user.icon.attached?
      image_tag user.icon.variant(resize_to_limit: [200, 200]), class: "#{size}-icon mx-auto d-block rounded-circle"
    else
      "<i class=\"bi bi-person-circle #{size}-icon mx-auto d-flex justify-content-center\"></i>".html_safe
    end
  end
end
