public import FlatMap

extension FlatMap where Source: ~Copyable & ~Escapable, Continuation: ~Copyable {

    @frozen
    public enum Laws {}
}

extension FlatMap.Laws where Source: ~Copyable, Continuation: Equatable & ~Copyable {

    @inlinable
    public static func application(
        _ transform: @escaping (consuming Source) -> Continuation,
        source make: () -> Source
    ) -> Bool {
        let flatMap = FlatMap<Source, Continuation>(transform)
        return flatMap(make()) == transform(make())
    }

    @inlinable
    public static func storage(
        _ transform: @escaping (consuming Source) -> Continuation,
        source make: () -> Source
    ) -> Bool {
        let flatMap = FlatMap<Source, Continuation>(transform)
        return flatMap.transform(make()) == transform(make())
    }
}

extension FlatMap.Laws where Source: ~Copyable, Continuation: ~Copyable {

    @inlinable
    public static func once(
        _ transform: @escaping (consuming Source) -> Continuation,
        source make: () -> Source
    ) -> Bool {
        var calls = 0
        let flatMap = FlatMap<Source, Continuation> { source in
            calls += 1
            return transform(source)
        }
        let unrun = calls == 0
        _ = flatMap(make())
        let first = calls == 1
        _ = flatMap(make())
        return unrun && first && calls == 2
    }
}
