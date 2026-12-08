module UsersHelper
  def show_icon(user, size)
    if user.icon.attached?
      image_tag user.icon, class: "#{size}-icon"
    else
      "<i class=\"bi bi-person-circle #{size}-icon\"></i>".html_safe
    end
  end
end
