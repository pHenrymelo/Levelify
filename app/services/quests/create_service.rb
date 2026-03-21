module Quests
  class CreateService < ApplicationService
    delegate :user, :quest_params, to: :context

    def call
      quest = user.quests.build(quest_params)

      if quest.save
        context.quest = quest
      else
        context.fail!(errors: quest.errors.full_messages)
      end
    end
  end
end
