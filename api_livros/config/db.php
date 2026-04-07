<?php
    class Database {
        private $host = "localhost";
        private $db_name = "Livro_bd";
        private $username = "root";
        private $password = "12345678";
        private $pdo;

        public function __construct() {
            try {
                $this->pdo = new PDO("mysql:host=" . $this->host . ";dbname=" . $this->db_name, $this->username, $this->password,
                [
                    PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION, //erros como excecao
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC, //arrays associativos
                    PDO::ATTR_EMULATE_PREPARES => false //prepared nativos
                ]);
            } catch (PDOException $error) {
                //codigo
                http_response_code(500);
                echo json_encode([
                    "error"=>"Falha na conexao com o Banco de Dados",
                    "details"=>$error->getMessage()
                ]);
                exit;
            }
        }
        public function getConnection() {
            return $this->pdo;
        }
    }
?>