<?php

mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);

class Database
{
    public $connection;

    public function __construct()
    {
        $config = require __DIR__ . '/db.local.php';

        $this->connection = new mysqli(
            $config['host'],
            $config['username'],
            $config['password'],
            $config['dbname']
        );

        $this->connection->set_charset("utf8mb4");
    }
}