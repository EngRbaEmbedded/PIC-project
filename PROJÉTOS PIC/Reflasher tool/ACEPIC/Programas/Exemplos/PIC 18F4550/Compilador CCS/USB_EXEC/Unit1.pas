unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, SerialNG, ExtCtrls, ComCtrls, jpeg, Buttons, VrThermoMeter, VrAngularMeter, VrLcd,
  VrControls, VrLeds, Menus;

type
  TForm1 = class(TForm)
    USB: TSerialPortNG;
    Timer1: TTimer;
    Image1: TImage;
    Label1: TLabel;
    VrLed1: TVrLed;
    Conversao: TVrAngularMeter;
    Temperatura: TvrThermoMeter;
    ComboBox1: TComboBox;
    Button1: TButton;
    procedure Button1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure USBRxClusterEvent(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Timer1Timer(Sender: TObject);
    procedure ComboBox1Change(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;
  Rec: string;
  Errsrl: integer;
  select: Boolean;
  botao: boolean;

implementation

{$R *.dfm}

function RemoveChar(Const Texto:String):String;
//
// Remove caracteres de uma string deixando apenas numeros
//
var
I: integer;
S: string;
begin
  S := '';
  for I := 1 To Length(Texto) Do
  begin
    if Texto[I] = '-' then
      S:= S + Copy(Texto, I, 1);
    if (Texto[I] in ['0'..'9']) then
    begin
      S := S + Copy(Texto, I, 1);
    end;
  end;
  result := S;
end;


procedure TForm1.Button1Click(Sender: TObject);

begin
//USB.SendString('VO' + #$0D);
//sleep(100);
USB.Active := True;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
//USB.Active := True;
Select := True;
botao := false;
end;

procedure TForm1.USBRxClusterEvent(Sender: TObject);
var temp:double;
begin
    Rec := '';
    Rec := USB.ReadNextClusterAsString;

    ErrSrl := 0;

    //Rec := '';

    while (Rec = '') and (ErrSrl <= 100) do
       begin
       Application.ProcessMessages;
       sleep(10);
       ErrSrl := ErrSrl + 1;
       end;

    if ErrSrl >= 100 then ShowMessage('Erro na Tensão Recebida');

      if not Select then
        Begin
        //Gauge1.Value := StrToInt(RemoveChar(Rec));
        Conversao.Position :=  StrToInt(RemoveChar(Rec));
        end;
      if Select then
        Begin
        //Gauge2.Value := StrToInt(RemoveChar(Rec))/10;
        Temperatura.Value.Value := StrToInt(RemoveChar(Rec))/10;
        end;


end;

procedure TForm1.ComboBox1Change(Sender: TObject);
begin
    USB.CommPort :=ComboBox1.Text; 
end;

procedure TForm1.FormClose(Sender: TObject; var Action: TCloseAction);
begin
USB.Active := False;
end;

procedure TForm1.Timer1Timer(Sender: TObject);
begin

  if not Select then
    begin
    USB.SendString('TE' + #$0D);
    Select := True;
    Exit;
    end;
  if Select then
    begin
    USB.SendString('VO' + #$0D);
    Select := False;
    end;
end;

end.

