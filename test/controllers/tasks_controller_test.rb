require 'test_helper'

class TasksControllerTest < ActionDispatch::IntegrationTest
  test 'the list links each stored task to its detail page' do
    get tasks_url
    assert_response :success
    tasks(:one, :two).each do |task|
      assert_select 'a[href=?]', task_path(task), text: task.title
    end
  end
end
