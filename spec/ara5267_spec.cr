require "spec"
require "../src/ara5267"

describe Ara5267 do
  it "identifies itself in three languages" do
    Ara5267.summary("en").should contain("ARA 5267")
    Ara5267.summary("pt").should contain("ARA 5267")
    Ara5267.summary("es").should contain("ARA 5267")
  end

  it "has ideas in EN, PT and ES" do
    Ara5267::IDEAS.size.should eq(4)
    Ara5267::IDEAS.each do |idea|
      idea["en"].empty?.should be_false
      idea["pt"].empty?.should be_false
      idea["es"].empty?.should be_false
    end
  end

  it "computes budget, tasks and RSVPs" do
    Ara5267.budget_total([10.0, 2.5]).should eq(12.5)
    tasks = [Ara5267::Task.new("a", true), Ara5267::Task.new("b")]
    Ara5267.tasks_done(tasks).should eq(1)
    guests = [Ara5267::Guest.new("Ana", 1, true), Ara5267::Guest.new("Bob", 2)]
    Ara5267.confirmed_count(guests).should eq(1)
    Ara5267.guests_at_table(guests, 2).size.should eq(1)
  end

  it "counts down and sorts moments" do
    today = Time.utc(2026, 12, 24)
    Ara5267.countdown_days(today, today + 7.days).should eq(7)
    moments = [Ara5267::Moment.new("20:00", "toast"), Ara5267::Moment.new("19:00", "arrival")]
    Ara5267.sorted_moments(moments).first.note.should eq("arrival")
  end

  it "searches ideas and states privacy in three languages" do
    Ara5267.search_ideas("", "en").size.should eq(4)
    Ara5267.privacy_note("en").should contain("device")
    Ara5267.privacy_note("pt").should contain("aparelho")
    Ara5267.privacy_note("es").should contain("dispositivo")
  end
end
