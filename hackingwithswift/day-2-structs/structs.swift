actor AuthTokenProvider {
    private var token: Token?
    private var refreshTask: Task<Token, Error>?
    private let api: AuthAPI

    init(api: AuthAPI) { self.api = api }

    func validToken() async throws -> Token {
        if let token, !token.isExpired { return token }

        // Sudah ada refresh yang berjalan? Ikut tunggu, jangan bikin baru
        if let refreshTask { return try await refreshTask.value }

        let task = Task { try await api.refresh() }
        refreshTask = task
        defer { refreshTask = nil }

        let newToken = try await task.value
        token = newToken
        return newToken
    }
}