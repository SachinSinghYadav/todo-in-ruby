module Todo
  module Api
    module V1
      module Tasks
        class Base < Grape::API
          resource "tasks" do
            desc "All" do
              detail "Returns all task"
            end
            get do
              Task.all
            end

            desc "Create the Task"
            params do
              requires :title, type: String, desc: "Title of Task"
              requires :description, type: String, desc: "Description of Taks"
              optional :is_completed, type: Boolean, default: false, desc: "Whether is task is completed or not"
            end
            post do
              safe_params = declared(params, include_missing: true)
              task = Task.new(safe_params)

              if task.save
                present task
              else
                error!({ errors: task.errors.full_messages }, 422)
              end
            end

            desc "Update the Task"
            params do
              requires :title, type: String, desc: "Title of Task"
              requires :description, type: String, desc: "Description of Taks"
              optional :is_completed, type: Boolean, default: false, desc: "Whether is task is completed or not"
            end
            put ":id" do
              task = Task.find(params[:id])
              safe_params = declared(params, include_missing: true)
              task.update(safe_params)
            end

            desc "Delete the Task"
            delete ":id" do
              task = Task.find(params[:id])
              task.destroy

              status 204
              body false
            end
          end
        end
      end
    end
  end
end
