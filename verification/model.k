import std;
import verify_tlc from "..";
import os;

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 16 { let text = str(if (i & 1) != 0 { "Model checking completed. No error has been found.\n" } else { "" }, if (i & 2) != 0 { 3 } else { 0 }, " states generated, 2 distinct states found, 0 states left on queue.\n", if (i & 4) != 0 { "Invariant Safe is violated." } else { "" });
        let r = verify_tlc::classify(if i < 8 { 0 } else { 124 }, text); law(i, i == 3, r == 1, (r == -1) == ((i & 4) != 0)); }
}
