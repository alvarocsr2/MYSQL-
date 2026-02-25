* **Linha 1- Utilizei o comando DATABASE "nome da base de dados";** 



-- Assim eu consigo criar um novo banco de dados, para armazenar, alterar e modifcar novos valores. 

(sendo a primeira linha de comando a ser executada) 





* **linha 5 até a linha 12** 
  CREATE TABLE "nome da mesa de dados"('nome de variaveis,tipos') Fiz a criação de propriedades variaveis,cada uma com seu tipo, sendo obrigatório o uso da primeira propriedade/variável como ID para que seja um identificador único, que é incrementado conforme adição de novos dados forem adicionados, portanto o valor de ID deve ser atribuído automaticamente, conforme cada dado que for criado.


  
* **LINHA 14 -**

 **INSERT INTO** "nome da mesa criada" e logo após padrão de ordens criadas EX(nome, idade, local, cargo)
  seguido na linha de baixo o preenchimento de valores de cada uma das propriedades

	**VALUES (** "Alvaro",23.RJ,SoftwareEngineer)

Lembrando que mais de uma linha de atribuição de valores pode ser criada e atribuída por vez no MYSQL.



* **Linha 23 -** SELECT \* FROM  "nome da mesa de produtos" 
  Assim conseguimos visualizar cada dado e o valor de cada propriedade que esse dado possuí. 

  \[Podendo também fazer diferente forma, para achar um determinado dado especifico, como se fosse uma filtragem.] 

  EX: SELECT \* FROM "nome da mesa criada" WHERE idade > 18 . assim conseguimos filtrar para buscar um valor ou dado mais específico, podendo fazer utilização dos operadores de atribuição. 

  
* **LINHA 33** 
  **SET SQL\_SAFE\_UPDATES =1;**
  -- comando que desativa parâmetros de segurança para os comandos de UPDATE
  
* **LINHA 35-**

&nbsp;  DELETE FROM - "nome da mesa" WHERE id = "id";



* **LINHA 37 ATÉ LINHA 43-** 
  Comandos de alteração da mesa de dados com variações de : MODIFY,ADD,CHANGE E DROP 
  MODIFY modifica os elementos de valor de uma variável
  ADD adiciona uma nova propriedade/variável a DB
  CHANGE muda uma variável existente, podendo mudar também o tipo
  DROP deleta uma propriedade/variável existente.

  --ANOTAÇÕES EXTRAS-- 
  	-- comando alter table faz alteração em valores fixos, usando o "modify" seguindo do nome da variável e a função,
  

&nbsp;	-- como por exemplo a decimal acima seguindo parâmetro de alteração para 


&nbsp;	-- ("quantidade de casa de números  ","números restantes após a virgula") função para decimal     

 





