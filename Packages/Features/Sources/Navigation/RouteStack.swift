//
//  RouteStack.swift
//  Features
//
//  Created by Michał Wolanin on 27/11/2026.
//

import Foundation

/// The screen stack of one navigation phase.
///
/// A value type that a flow holds as state and `NavigationStack` binds to through
/// `routes`. It enforces invariants shared by all phases: a request from a screen
/// that is not on top changes nothing.
public struct RouteStack<Route: Hashable & Sendable>: Hashable, Sendable {
    /// Screens above the stack's root; the root (for example the welcome screen) is not part of the stack.
    public var routes: [Route]

    public init(_ routes: [Route] = []) {
        self.routes = routes
    }

    /// The screen on top; `nil` when the root is visible.
    public var top: Route? { routes.last }

    public var isEmpty: Bool { routes.isEmpty }

    public func contains(_ route: Route) -> Bool {
        routes.contains(route)
    }

    /// Adds a screen if the request came from the screen on top.
    ///
    /// - Parameter current: the screen the request came from; `nil` means the root.
    /// - Returns: `false` when the request was stale and the stack did not change.
    @discardableResult
    public mutating func push(_ route: Route, from current: Route?) -> Bool {
        guard top == current else { return false }
        routes.append(route)
        return true
    }

    /// Replaces the screen on top with another one, for example a transient screen with the next one.
    /// The back gesture cannot return to the replaced screen.
    @discardableResult
    public mutating func replaceTop(_ current: Route, with route: Route) -> Bool {
        guard top == current else { return false }
        routes[routes.count - 1] = route
        return true
    }

    /// Removes all screens above `route`.
    /// - Returns: `false` when `route` is not on the stack; the stack then stays unchanged.
    @discardableResult
    public mutating func pop(to route: Route) -> Bool {
        guard let index = routes.lastIndex(of: route) else { return false }
        routes.removeSubrange(routes.index(after: index)...)
        return true
    }

    /// Sets the stack from scratch, for example when restoring a saved session.
    public mutating func reset(to routes: [Route] = []) {
        self.routes = routes
    }
}

extension RouteStack: Codable where Route: Codable {}
