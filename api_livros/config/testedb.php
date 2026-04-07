<?php
    require_once 'db.php';
    try{
        $database = new Database();
        $db = $database->getConnection();
        if($db){
            echo "(❁´◡`❁)Sucesso: A ponte com o Banco de Dados funcionou!<br>";
        }
    }catch(Exception $e){
        echo "(┬┬﹏┬┬)Erro: Algo deu errado com a conexão ao Banco de Dados.<br>";
    };
    $stmt = $db->query("SELECT * FROM Livros");
    while($row = $stmt->fetch(PDO::FETCH_ASSOC)){
        echo "Id: ".$row['id_livro'].",<br>\n";
        echo "Título: ".$row['titulo'].",<br>\n";
        echo "Autor: ".$row['autor'].",<br>\n";
        echo "Descrição: ".$row['descricao'].",<br>\n";
        echo "<hr>";
    }
?>