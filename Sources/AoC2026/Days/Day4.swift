class Day4: Day {
    init() {
        super.init(input: "")
    }

    override func getNumber() -> Int {
        return 4;
    }

    func lengthWorks(barcode: String, k: Int) -> Bool {
        var groupColor = [Character?](repeating: nil, count: k)
        let chars = Array(barcode)

        for i in 0 ..< barcode.count {
            let c = chars[i]
            if c == "?" {
                continue
            }

            let g = i % k
            if groupColor[g] == nil {
                groupColor[g] = c
            } else if groupColor[g] != c {
                return false
            }
        }

        return true
    }

    func fewestInstructions(barcode: String) -> Int {
        let n = barcode.count
        for k in 1...n {
            if lengthWorks(barcode: barcode, k: k) {
                return k
            }
        }
        return 1
    }

    override func part1() -> String {
        let lines = input.split(separator: "\n")
        var total = 0
        for line in lines {
            let insts = fewestInstructions(barcode: String(line))
            print(insts)
            total += insts
        }
        return String(total)
    }

    override func part2() -> String {
        input.replace("\n", with: "")
        return part1()
    }
}