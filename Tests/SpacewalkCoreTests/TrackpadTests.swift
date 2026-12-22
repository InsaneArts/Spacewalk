import Testing
import QuartzCore
@testable import SpacewalkCore

@Test @MainActor func trackpadFollowsFinger() {
    let stage = TransitionStage(size: CGSize(width: 1280, height: 720))
    var settings = SpacewalkSettings()
    for effect in [Effect.slide, .depth] {
        settings.effect = effect
        stage.beginScrub(settings: settings, direction: .forward)
        let origin = stage.root.timeOffset
        #expect(stage.root.speed == 0)
        stage.scrub(0.65)
        let now = CACurrentMediaTime()
        let held = stage.root.convertTime(now, from: nil)
        #expect(abs(stage.root.convertTime(now + 2, from: nil) - held) < 0.0001)
        stage.scrub(0.2)
        #expect(abs(held - stage.root.convertTime(now + 2, from: nil) - 0.45) < 0.0001)
        stage.scrub(0)
        #expect(stage.root.timeOffset == origin)
        stage.showResting()
        #expect(stage.root.speed == 1)
        #expect(stage.root.timeOffset == 0)
    }
}
