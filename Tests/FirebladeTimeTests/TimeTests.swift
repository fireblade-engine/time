import FirebladeTime

import class Foundation.ProcessInfo
import class Foundation.Timer
import func XCTest.XCTAssertEqual
import class XCTest.XCTestCase

final class TimeTests: XCTestCase {
    typealias FTimer = Foundation.Timer

    /// Independent clock to compare with: a timer can fire late on a busy machine, so its interval is no reference.
    private var uptime: Double { ProcessInfo.processInfo.systemUptime }

    func testNanoseconds() {
        let exp = expectation(description: "\(#function)")
        let refStart = uptime
        let nS = Time.now
        _ = FTimer.scheduledTimer(withTimeInterval: 1, repeats: false) { _ in
            let nE = Time.now
            let expected = self.uptime - refStart
            XCTAssertEqual(Double(Time.elapsed(start: nS, end: nE)), expected * 1e9, accuracy: 6e6)
            exp.fulfill()
        }
        waitForExpectations(timeout: 2)
    }

    func testMicroseconds() {
        let exp = expectation(description: "\(#function)")
        let refStart = uptime
        let nS = Time.now
        _ = FTimer.scheduledTimer(withTimeInterval: 1, repeats: false) { _ in
            let nE = Time.now
            let expected = self.uptime - refStart
            XCTAssertEqual(Time.elapsed(start: nS, end: nE).microseconds, expected * 1e6, accuracy: 6e3)
            exp.fulfill()
        }
        waitForExpectations(timeout: 2)
    }

    func testMilliseconds() {
        let exp = expectation(description: "\(#function)")
        let refStart = uptime
        let nS = Time.now
        _ = FTimer.scheduledTimer(withTimeInterval: 1, repeats: false) { _ in
            let nE = Time.now
            let expected = self.uptime - refStart
            XCTAssertEqual(Time.elapsed(start: nS, end: nE).milliseconds, expected * 1e3, accuracy: 6e1)
            exp.fulfill()
        }
        waitForExpectations(timeout: 2)
    }

    func testSeconds() {
        let exp = expectation(description: "\(#function)")
        let refStart = uptime
        let nS = Time.now
        _ = FTimer.scheduledTimer(withTimeInterval: 1, repeats: false) { _ in
            let nE = Time.now
            let expected = self.uptime - refStart
            XCTAssertEqual(Time.elapsed(start: nS, end: nE).seconds, expected, accuracy: 6e-2)
            exp.fulfill()
        }
        waitForExpectations(timeout: 2)
    }
}
