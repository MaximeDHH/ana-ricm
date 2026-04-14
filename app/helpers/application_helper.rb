module ApplicationHelper
  def nav_link_class(path)
    current_page?(path) ? "nav-link nav-link--active" : "nav-link"
  end
end
