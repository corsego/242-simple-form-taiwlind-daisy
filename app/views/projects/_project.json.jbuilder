json.extract! project, :id, :name, :description, :status, :priority, :start_date, :due_date, :budget, :scheduled_at, :is_active, :category, :tags, :document, :attachments, :created_at, :updated_at
json.url project_url(project, format: :json)
