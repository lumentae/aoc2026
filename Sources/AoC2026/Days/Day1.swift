class Day1: Day {
    init() {
        super.init(input: "")
    }

    override func getNumber() -> Int {
        return 1;
    }

    override func part1() -> String {
        var occurences: [Int: Int] = [:];
        let lines: [String] = self.input.components(separatedBy: "\n")
        for line: String in lines {
            let integer: Int = Int(line) ?? 0
            if (occurences[integer] == nil) {
                occurences[integer] = 0;
            }

            occurences[integer]! += 1;
        }
        let sorted: [Dictionary<Int, Int>.Element] = occurences.sorted { $0.1 > $1.1 }
        if (sorted.count < 3) {
            fatalError("Dictionary count is less than 3! Bailing out...")
        }
        let multiplied: Int = sorted[0].key * sorted[1].key * sorted[2].key
        return String(multiplied)
    }

    override func part2() -> String {
        var occurences: [Int: Int] = [:];
        let lines: [String] = self.input.components(separatedBy: "\n")
        for line: String in lines {
            let integer: Int = Int(line) ?? 0
            if (occurences[integer] == nil) {
                occurences[integer] = 0;
            }

            occurences[integer]! += 1;
        }
        let sorted: [Dictionary<Int, Int>.Element] = occurences.sorted { $0.1 < $1.1 }
        if (sorted.count < 3) {
            fatalError("Dictionary count is less than 3! Bailing out...")
        }
        let multiplied: Int = sorted[0].key * sorted[1].key * sorted[2].key
        return String(multiplied)
    }
}