module EventsHelper
  def status_badge(event)
    css_class = case event.status
                when "planned"
                  "badge bg-primary"
                when "ongoing"
                  "badge bg-warning"
                when "completed"
                  "badge bg-success"
                when "cancelled"
                  "badge bg-danger"
                end

    content_tag(:span, event.status, class: css_class)
  end
end