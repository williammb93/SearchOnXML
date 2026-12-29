unit SerchOnXML;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Xml.XMLDoc, Xml.XMLIntf;

type
  TForm1 = class(TForm)
    ButtonProcessar: TButton;
    procedure ButtonProcessarClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.ButtonProcessarClick(Sender: TObject);
var
  XMLDocument: IXMLDocument;
  RootNode, IntermediaryNode, RegistryNode: IXMLNode;
  CSVFile: TStringList;
  BrokerID, Nome, Custodia, Saldo, Extrato, Notas, Proventos: string;
  i, j: Integer;
  XMLFilePath, CSVFilePath: string;
begin
  // Caminhos para o arquivo XML e o CSV
  XMLFilePath := 'C:\Users\wboff\Desktop\Controller\controllerSnapshot\BackOffice\20250108_143138BackOffice.xml'; // Substitua pelo caminho correto do XML
  CSVFilePath := 'C:\Users\wboff\Desktop\Controller\controllerSnapshot\BackOffice\BackOffice.csv';                // Substitua pelo caminho de saída desejado

  // Carregar o documento XML
  XMLDocument := LoadXMLDocument(XMLFilePath);
  RootNode    := XMLDocument.DocumentElement;

  // Criar o arquivo CSV
  CSVFile := TStringList.Create;
  try
    // Adicionar cabeçalho do CSV
    CSVFile.Add('BrokerID,Nome,Custodia,Saldo,Extrato,Notas,Proventos');

// Iterar pelos nós intermediários (como <_hadesbackoffice_...>)
    for i := 0 to RootNode.ChildNodes.Count - 1 do
    begin
      IntermediaryNode := RootNode.ChildNodes[i];

      // Verificar se o nó intermediário contém registros
      for j := 0 to IntermediaryNode.ChildNodes.Count - 1 do
      begin
        RegistryNode := IntermediaryNode.ChildNodes[j];
        if RegistryNode.NodeName = 'Registry' then
        begin
          // Inicializar valores como vazio
          BrokerID := '';
          Nome := '';
          Custodia := '';
          Saldo := '';
          Extrato := '';
          Notas := '';
          Proventos := '';

          // Extrair valores dos atributos nos nós filhos de <Registry>
          if Assigned(RegistryNode.ChildNodes.FindNode('__corretoraid')) then
            BrokerID := StringReplace(RegistryNode.ChildNodes.FindNode('__corretoraid').Attributes['__corretoraid'], '_', '', [rfReplaceAll]);
          if Assigned(RegistryNode.ChildNodes.FindNode('__agentname')) then
            Nome := StringReplace(RegistryNode.ChildNodes.FindNode('__agentname').Attributes['__agentname'], '_', '', [rfReplaceAll]);
          if Assigned(RegistryNode.ChildNodes.FindNode('__accountmanager_hasposition')) then
            Custodia := StringReplace(RegistryNode.ChildNodes.FindNode('__accountmanager_hasposition').Attributes['__accountmanager_hasposition'], '_', '', [rfReplaceAll]);
          if Assigned(RegistryNode.ChildNodes.FindNode('__accountmanager_hasbalance')) then
            Saldo := StringReplace(RegistryNode.ChildNodes.FindNode('__accountmanager_hasbalance').Attributes['__accountmanager_hasbalance'], '_', '', [rfReplaceAll]);
          if Assigned(RegistryNode.ChildNodes.FindNode('__accountmanager_hasextratocc')) then
            Extrato := StringReplace(RegistryNode.ChildNodes.FindNode('__accountmanager_hasextratocc').Attributes['__accountmanager_hasextratocc'], '_', '', [rfReplaceAll]);
          if Assigned(RegistryNode.ChildNodes.FindNode('__accountmanager_hasnotas')) then
            Notas := StringReplace(RegistryNode.ChildNodes.FindNode('__accountmanager_hasnotas').Attributes['__accountmanager_hasnotas'], '_', '', [rfReplaceAll]);
          if Assigned(RegistryNode.ChildNodes.FindNode('__accountmanager_hasproventos')) then
            Proventos := StringReplace(RegistryNode.ChildNodes.FindNode('__accountmanager_hasproventos').Attributes['__accountmanager_hasproventos'], '_', '', [rfReplaceAll]);

          // Adicionar ao CSV
          CSVFile.Add(Format('%s,%s,%s,%s,%s,%s,%s', [
            BrokerID, Nome, Custodia, Saldo, Extrato, Notas, Proventos
          ]));
        end;
      end;
    end;

    // Salvar o CSV no disco
    CSVFile.SaveToFile(CSVFilePath);

    // Mensagem de sucesso
    ShowMessage('Arquivo CSV gerado com sucesso em: ' + CSVFilePath);
  finally
    CSVFile.Free;
  end;
end;

end.
