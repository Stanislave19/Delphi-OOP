unit Unit1;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, TPassEdit;

type
  TForm1 = class(TForm)
    PasswordEdit1: TPasswordEdit;
    Label1: TLabel;
    Button1: TButton;
    procedure PasswordEdit1WeakPassword(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form1: TForm1;

implementation

{$R *.dfm}

procedure TForm1.Button1Click(Sender: TObject);
begin
  PasswordEdit1.CheckPassword;
  if Length(PasswordEdit1.Text) >= PasswordEdit1.MinLength then
  begin
    Label1.Caption := 'Пароль надійний!';
    Label1.Font.Color := clGreen;
  end;
end;

procedure TForm1.PasswordEdit1WeakPassword(Sender: TObject);
begin
 Label1.Caption := 'Пароль занадто короткий!';
 Label1.Font.Color := clRed;
end;

end.
