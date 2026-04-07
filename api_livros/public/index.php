<?php
error_reporting(E_ALL);
ini_set('display_errors', 1);
header('Content-Type: application/json; charset=utf-8');
$origin = $_SERVER['HTTP_ORIGIN'] ?? '*';
header('Access-Control-Allow-Origin: ' . $origin);
header('Access-Control-Allow-Methods: GET, POST, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
if($_SERVER['REQUEST_METHOD']==='OPTIONS'){
    http_response_code(204);
    exit;
}

require_once '../config/db.php';
require_once '../app/controller/UsuarioController.php';

$database = new Database();
$db = $database->getConnection();

$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
$route = basename($path);
$method = $_SERVER['REQUEST_METHOD'];
try{
    switch ($route){
        case 'login':
            if($method === 'POST'){
                $controller = new UsuarioController($db);
                $controller->loginUsuario();
            }
            break;
        case 'health':
            echo json_encode(['status'=>'ok - Sistema Online!']);
            http_response_code(200);
    }
} catch (Throwable $e) {
            http_response_code(500);
            echo json_encode(['error'=>'Erro interno do servidor', 'detalhe'=>$e->getMessage()]);
}
?>