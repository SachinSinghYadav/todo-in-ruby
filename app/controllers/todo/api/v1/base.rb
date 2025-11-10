module Todo
  module Api
    module V1
      class Base < Grape::API
        mount Todo::Api::V1::Tasks::Base
      end
    end
  end
end
