# frozen_string_literal: true

#  Copyright (c) 2025-2026, Stiftung für junge Auslandschweizer. This file is part of
# #  hitobito_sjas and licensed under the Affero General Public License version 3
# #  or later. See the COPYING file at the top-level directory or at
# #  https://github.com/hitobito/hitobito_sjas.

require "spec_helper"

describe Event::ParticipationMailer do
  let(:person) { people(:leader) }
  let(:participation) { Fabricate(:event_participation, event: event, participant: person) }
  let(:mail) { Event::ParticipationMailer.confirmation(participation) }
  let(:pdf_text) { PDF::Inspector::Text.analyze(mail.parts.second.body.raw_source).strings.join(" ") }

  context "in camp" do
    let(:event) { events(:top_camp) }

    it "handles nil birthday" do
      person.update(birthday: nil)
      expect { mail.parts.first.body }.not_to raise_error
    end
  end

  context "confirmation" do
    let(:event) { Fabricate(:event) }

    it "does not render application answers and additional_information" do
      question = participation.event.questions.create!(question: "Are you showing up?")
      participation.answers.find_by!(question:).update!(answer: "No I'm not showing up")
      participation.update!(additional_information: "I'm not showing up")

      expect(mail.parts.first.body).not_to include(
        "I'm not showing up",
        "Are you showing up?",
        "No I'm not showing up"
      )
      expect(pdf_text).not_to include(
        "I'm not showing up",
        "Are you showing up?",
        "No I'm not showing up"
      )
    end
  end
end
