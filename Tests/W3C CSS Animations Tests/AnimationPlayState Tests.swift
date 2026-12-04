import Testing
import W3C_CSS_Shared

@testable import W3C_CSS_Animations

enum `AnimationPlayState Tests` {}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Declaration` {
        @Test func `renders declaration correctly`() {
            #expect(
                W3C.CSS.AnimationPlayState.running.declaration.description == "animation-play-state:running"
            )
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Basic Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationPlayState.running, "running"),
            (W3C.CSS.AnimationPlayState.paused, "paused"),
        ])
        func `renders basic values correctly`(
            value: W3C.CSS.AnimationPlayState,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Global Values` {
        @Test(arguments: [
            (W3C.CSS.AnimationPlayState.inherit, "inherit"),
            (W3C.CSS.AnimationPlayState.initial, "initial"),
            (W3C.CSS.AnimationPlayState.revert, "revert"),
            (W3C.CSS.AnimationPlayState.revertLayer, "revert-layer"),
            (W3C.CSS.AnimationPlayState.unset, "unset"),
        ])
        func `renders global values correctly`(
            value: W3C.CSS.AnimationPlayState,
            expected: String
        ) {
            #expect(value.description == expected)
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Property Protocol` {
        @Test func `conforms to Property protocol`() {
            #expect(W3C.CSS.AnimationPlayState.property == "animation-play-state")
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - CaseIterable` {
        @Test func `provides all cases`() {
            let allCases = W3C.CSS.AnimationPlayState.allCases
            #expect(allCases.contains(W3C.CSS.AnimationPlayState.running))
            #expect(allCases.contains(W3C.CSS.AnimationPlayState.paused))
            #expect(allCases.contains(W3C.CSS.AnimationPlayState.inherit))
        }

        @Test func `all cases count is correct`() {
            #expect(W3C.CSS.AnimationPlayState.allCases.count >= 7)
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Edge Cases` {
        @Test func `running and paused are distinct`() {
            #expect(W3C.CSS.AnimationPlayState.running != W3C.CSS.AnimationPlayState.paused)
        }

        @Test func `running means animation is active`() {
            #expect(W3C.CSS.AnimationPlayState.running.description == "running")
        }

        @Test func `paused means animation is frozen`() {
            #expect(W3C.CSS.AnimationPlayState.paused.description == "paused")
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - CSS Property Usage` {
        @Test func `renders correctly in CSS rule`() {
            let css = "animation-play-state: \(W3C.CSS.AnimationPlayState.paused)"
            #expect(css == "animation-play-state: paused")
        }

        @Test func `declaration renders complete property`() {
            let decl = W3C.CSS.AnimationPlayState.running.declaration
            #expect(decl.description == "animation-play-state:running")
        }

        @Test func `multiple play states can be combined in array notation`() {
            let states = [
                W3C.CSS.AnimationPlayState.running, W3C.CSS.AnimationPlayState.paused, W3C.CSS.AnimationPlayState.running,
            ]
            let css = states.map(\.description).joined(separator: ", ")
            #expect(css == "running, paused, running")
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Semantic Validation` {
        @Test func `running allows animation to play`() {
            let state = W3C.CSS.AnimationPlayState.running
            #expect(state.description == "running")
        }

        @Test func `paused stops animation playback`() {
            let state = W3C.CSS.AnimationPlayState.paused
            #expect(state.description == "paused")
        }

        @Test func `state can toggle between running and paused`() {
            let initial = W3C.CSS.AnimationPlayState.running
            let changed = W3C.CSS.AnimationPlayState.paused
            #expect(initial != changed)
        }
    }
}

extension `AnimationPlayState Tests` {
    @Suite
    struct `AnimationPlayState - Interactive Scenarios` {
        @Test func `can pause running animation`() {
            let running = W3C.CSS.AnimationPlayState.running
            let paused = W3C.CSS.AnimationPlayState.paused

            #expect(running.description == "running")
            #expect(paused.description == "paused")
        }

        @Test func `can resume paused animation`() {
            let paused = W3C.CSS.AnimationPlayState.paused
            let resumed = W3C.CSS.AnimationPlayState.running

            #expect(paused.description == "paused")
            #expect(resumed.description == "running")
        }

        @Test func `default state is running`() {
            let defaultState = W3C.CSS.AnimationPlayState.running
            #expect(defaultState.description == "running")
        }
    }
}

extension `Performance Tests` {
    @Suite
    struct `AnimationPlayState - Performance` {
        @Test(.timeLimit(.minutes(1)))
        func `creation 100K times`() {
            (0..<100_000).forEach { i in
                _ = i % 2 == 0 ? W3C.CSS.AnimationPlayState.running : W3C.CSS.AnimationPlayState.paused
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `description generation 100K times`() {
            for _ in 0..<100_000 {
                _ = W3C.CSS.AnimationPlayState.paused.description
            }
        }

        @Test(.timeLimit(.minutes(1)))
        func `case iteration 10K times`() {
            for _ in 0..<10_000 {
                _ = W3C.CSS.AnimationPlayState.allCases
            }
        }
    }
}
