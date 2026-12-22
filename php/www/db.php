    <?php
    class Database
    {
        private static PDO $connection;

        private function __construct() {}

        public static function getConnection()
        {
            if (!isset(self::$connection)) {
                $ini = parse_ini_file(__DIR__ . '/connessione.ini');
                self::$connection = new PDO("mysql:host=" . $ini["servername"] . ";dbname=" . $ini["dbname"] . ";port=" . $ini["port"], $ini["username"], $ini["password"]);
                self::$connection->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            }
            return self::$connection;
        }
    }
    ?>