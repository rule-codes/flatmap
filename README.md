# flatmap

Use this package when the next step of a computation has to be chosen from a value that an earlier step produced: wrap that choice in a `FlatMap<Source, Continuation>`, which consumes the produced value and returns the continuation to run next, and which may be noncopyable. `FlatMap` only names the choice and runs nothing itself; a consumer such as swift-parser runs the upstream and then the continuation. When the step only turns one value into another and nothing runs afterwards, use the sibling swift-map instead.
