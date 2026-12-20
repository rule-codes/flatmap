import FlatMap
import FlatMap_Test_Support
import Testing

enum `FlatMap Tests` {}

extension `FlatMap Tests` {
    @Suite(.timeLimit(.minutes(1)))
    struct `FlatMap selects continuations independently of parsing` {

        @Test
        func `a factory can return a noncopyable continuation`() {
            let flatMap = FlatMap::FlatMap<Int, Continuation> { Continuation(value: $0) }
            let continuation = flatMap(42)
            #expect(continuation.value == 42)
        }

        @Test
        func `calling a flatMap gives what its transform gives`() {
            let law = FlatMap<Int, Continuation>.Laws.application({ Continuation(value: $0 * 2) }, source: { 21 })
            #expect(law)
        }

        @Test
        func `the stored transform is the given transform`() {
            let law = FlatMap<Token, Continuation>.Laws.storage({ Continuation(value: $0.value + 1) }, source: { Token(value: 7) })
            #expect(law)
        }

        @Test
        func `each call runs the transform once and creating runs nothing`() {
            let law = FlatMap<Token, Continuation>.Laws.once({ Continuation(value: $0.value) }, source: { Token(value: 3) })
            #expect(law)
        }

        private struct Token: ~Copyable {
            let value: Int
        }

        private struct Continuation: ~Copyable, Equatable {
            let value: Int

            static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
                lhs.value == rhs.value
            }
        }
    }
}
