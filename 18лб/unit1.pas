unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type
  { TForm1 }
  TForm1 = class(TForm)
    ButtonCalculate: TButton;
    EditA: TEdit;
    EditB: TEdit;
    EditH: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    MemoResults: TMemo;
    procedure ButtonCalculateClick(Sender: TObject);
  private
  public
  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.ButtonCalculateClick(Sender: TObject);
var
  a, b, h, x, y: Double;
begin
  // Проверяем, что все поля заполнены
  if (EditA.Text = '') or (EditB.Text = '') or (EditH.Text = '') then
  begin
    ShowMessage('Заполните все поля!');
    Exit;
  end;

  try
    // Преобразуем текст в числа
    a := StrToFloat(EditA.Text);
    b := StrToFloat(EditB.Text);
    h := StrToFloat(EditH.Text);

    // Проверяем корректность данных
    if a > b then
    begin
      ShowMessage('A должно быть меньше или равно B!');
      Exit;
    end;

    if h <= 0 then
    begin
      ShowMessage('Шаг H должен быть больше 0!');
      Exit;
    end;

    // Очищаем Memo и добавляем заголовок
    MemoResults.Clear;
    MemoResults.Lines.Add('x' + #9 + 'y = x²');
    MemoResults.Lines.Add('----------------');

    // Вычисляем значения функции
    x := a;
    while x <= b do
    begin
      y := x * x;  // Вычисляем y = x²
      MemoResults.Lines.Add(FormatFloat('0.00', x) + #9 + FormatFloat('0.00', y));
      x := x + h;  // Увеличиваем x на шаг h
    end;

  except
    on E: Exception do
      ShowMessage('Ошибка ввода! Введите числа корректно.');
  end;
end;

end.
