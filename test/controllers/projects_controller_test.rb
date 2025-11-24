require "test_helper"

class ProjectsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project = projects(:one)
  end

  test "should get index" do
    get projects_url
    assert_response :success
  end

  test "should get new" do
    get new_project_url
    assert_response :success
  end

  test "should create project" do
    assert_difference("Project.count") do
      post projects_url, params: { project: { budget: @project.budget, category: @project.category, description: @project.description, due_date: @project.due_date, is_active: @project.is_active, name: @project.name, priority: @project.priority, scheduled_at: @project.scheduled_at, start_date: @project.start_date, status: @project.status, tags: @project.tags } }
    end

    assert_redirected_to project_url(Project.last)
  end

  test "should show project" do
    get project_url(@project)
    assert_response :success
  end

  test "should get edit" do
    get edit_project_url(@project)
    assert_response :success
  end

  test "should update project" do
    patch project_url(@project), params: { project: { budget: @project.budget, category: @project.category, description: @project.description, due_date: @project.due_date, is_active: @project.is_active, name: @project.name, priority: @project.priority, scheduled_at: @project.scheduled_at, start_date: @project.start_date, status: @project.status, tags: @project.tags } }
    assert_redirected_to project_url(@project)
  end

  test "should destroy project" do
    assert_difference("Project.count", -1) do
      delete project_url(@project)
    end

    assert_redirected_to projects_url
  end
end
