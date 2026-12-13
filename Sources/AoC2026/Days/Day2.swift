class Day2: Day {
    init() {
        super.init(input: "")
    }

    override func getNumber() -> Int {
        return 2;
    }

    private let pattern: [String] = ["r", "o", "y", "g", "b", "v"]

    func getDistance(from: String, to: String) -> Int {
        guard let fromIndex = pattern.firstIndex(of: from),
            let toIndex = pattern.firstIndex(of: to) else {
            fatalError("Unknown color: '\(from)' or '\(to)'")
        }

        let count = pattern.count
        let distance = ((toIndex - fromIndex) % count + count) % count

        return distance == 0 ? 6 : distance
    }

    override func part1() -> String {
        var totalDistance: Int = 0;

        for instruction in self.input {
            let currentLetter: String = pattern[totalDistance % 6]
            totalDistance += getDistance(from: currentLetter, to: String(instruction))
        }
        return String(totalDistance)
    }

    override func part2() -> String {
        return "part 2"
    }
}