# frozen_string_literal: true

#  Copyright (c) 2021-2026, Stiftung für junge Auslandschweizer. This file is part of
#  hitobito_sjas and licensed under the Affero General Public License version 3
#  or later. See the COPYING file at the top-level directory or at
#  https://github.com/hitobito/hitobito_sjas.

module Sjas::Event::ParticipationMailer
  CONTENT_CAMP_CONFIRMATION = "event_application_camp_confirmation"
  CONTENT_WAITING_LIST = "event_application_waiting_list"

  def waiting_list(participation)
    @participation = participation

    compose(person, CONTENT_WAITING_LIST)
  end

  private

  def confirmation_content_key
    if event.is_a?(Event::Camp)
      CONTENT_CAMP_CONFIRMATION
    else
      ::Event::ParticipationMailer::CONTENT_CONFIRMATION
    end
  end

  def placeholder_camp_name
    event.name
  end

  def placeholder_participant_first_name
    person.first_name
  end

  def placeholder_participant_last_name
    person.last_name
  end

  def placeholder_participant_birthday
    return "" unless person.birthday
    localize(person.birthday)
  end

  def placeholder_participant_gender
    person.gender_label
  end

  def placeholder_participant_street
    person.address
  end

  def placeholder_participant_zipcode
    person.zip_code
  end

  def placeholder_participant_town
    person.town
  end
end
