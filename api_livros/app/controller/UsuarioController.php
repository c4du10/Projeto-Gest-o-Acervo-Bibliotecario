<?php
// Use __DIR__ para pegar a pasta onde o Controller está
require_once __DIR__ . '/../model/UsuarioModel.php';
require_once __DIR__ . '/../view/UsuarioView.php';
class UsuarioController{
    private $modelUsuario;
    private $viewUsuario;
    public function __construct(PDO $db){
        $this->modelUsuario = new UsuarioModel($db);

        $this->viewUsuario = new UsuarioView();
    }
    public function loginUsuario(){
        $data = json_decode(file_get_contents("php://input"), true);
        if (isset($data['email']) && isset($data['senha'])){
            $usuario=$this->modelUsuario->loginUser($data['email'], $data['senha']);
            $this->viewUsuario->sendResponse($usuario, 200);
        }else{
            $this->viewUsuario->sendResponse(['message'=>'Login Invalido'], 400);
        }
    }
}
?>