extension Collection {
    subscript(safe index: Index) -> Element? {
        return indices.contains(index) ? self[index] : nil
    }
}

class Day3: Day {
    init() {
        super.init(input: "")
    }

    override func getNumber() -> Int {
        return 3;
    }

    override func part1() -> String {
        let grid: [[Character]] = input
            .split(separator: "\n")
            .map { Array($0) }
        let maxWidth = grid[0].count
        let maxHeight = grid.count
        var count = 0

        for y in 0..<maxHeight {
            for x in 0..<maxWidth {
                for size in 1...maxWidth {
                    if (grid[safe: y]?[safe: x] == "#" &&
                        grid[safe: y + size]?[safe: x] == "#" &&
                        grid[safe: y]?[safe: x + size] == "#" &&
                        grid[safe: y + size]?[safe: x + size] == "#") {
                        //print("square at x=\(x), y=\(y), s=\(size)")
                        count += 1
                    }
                }
            }
        }
        
        return String(count)
    }

    override func part2() -> String {
        return "part 2"
    }
}