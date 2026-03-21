module Quests
  class CreateOrganizer
    include Interactor::Organizer

    organize Quests::CreateService
  end
end
