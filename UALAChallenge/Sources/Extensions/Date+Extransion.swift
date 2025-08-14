//
//  Date+Extransion.swift
//  UALAChallenge
//
//  Created by Selena García Lobo on 13/08/2025.
//
import Foundation

extension Date {
    static func isDaytime(in timezones: String?) -> Bool  {
        guard let timezones else {
            return true
        }

        do {

            let regex = try NSRegularExpression(pattern: "UTC([+-])(\\d{2}):(\\d{2})")
            guard let match = regex.firstMatch(in: timezones, range: NSRange(timezones.startIndex..., in: timezones)) else {
                return false
            }

            // Extract sign, hours, and minutes
            let signRange = Range(match.range(at: 1), in: timezones)!
            let hoursRange = Range(match.range(at: 2), in: timezones)!
            let minutesRange = Range(match.range(at: 3), in: timezones)!

            let sign = timezones[signRange] == "+" ? 1 : -1
            let hours = Int(timezones[hoursRange]) ?? 0
            let minutes = Int(timezones[minutesRange]) ?? 0

            // Current UTC time
            let nowUTC = Date()
            var calendar = Calendar.current
            calendar.timeZone = TimeZone(secondsFromGMT: 0)!

            // Add offset
            let offsetSeconds = sign * ((hours * 3600) + (minutes * 60))
            let localTime = nowUTC.addingTimeInterval(TimeInterval(offsetSeconds))

            let localHour = calendar.component(.hour, from: localTime)

            // Define day as 6 AM–6 PM
            return localHour >= 6 && localHour < 18
        } catch {
            print("Error parsing timezone: \(error)")
            return true
        }
    }
}
