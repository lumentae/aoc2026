import ArgumentParser

@main
struct AoC2026: ParsableCommand {
    @Argument(help: "The day to run")
    var day: Int = 4

    var days: [Day] {
        [
            Day1(),
            Day2(),
            Day3(),
            Day4(),
        ]
    }

    mutating func run() throws {
        print("Running day \(day)")
        
        let day: Day = days[day - 1];
        day.loadInput(input: try String(contentsOfFile: "Inputs/Day\(day.getNumber()).input", encoding: String.Encoding.ascii))

        print("part1: \(day.part1())");
        print("part2: \(day.part2())");
    }
}
