<?php
class Session
{
    static function start(): void
    {
        if (session_status() === PHP_SESSION_NONE) {
            session_set_cookie_params([
                'lifetime' => 0,
                'path'     => '/',
                'domain'   => '',
                'secure'   => true,
                'httponly' => true,
                'samesite' => 'Lax',
            ]);
            session_name('SESSION_ID');
            session_start();
        }
    }

    static function login(string $username): void
    {
        self::start();
        session_regenerate_id(true);
        $_SESSION['username'] = $username;
    }

    static function getUsername(): ?string
    {
        self::start();
        return $_SESSION['username'] ?? null;
    }

    static function logout(): void
    {
        self::start();
        session_unset();
        session_destroy();
    }
}
