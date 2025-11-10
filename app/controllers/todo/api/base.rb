module Todo
  module Api
    class Base < Grape::API
      version_type="v1"

      version version_type, using: :path
      prefix :api
      format :json
      mount Todo::Api::V1::Base
    end
  end
end
