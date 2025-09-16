unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    chbAnimEnabled: TCheckBox;
    ToggleButton: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Panel1: TPanel;
    Timer1: TTimer;
    procedure FormCreate(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure ToggleButtonClick(Sender: TObject);
  private
    FPanelExpanded: Boolean;
    FOriginalHeight: Integer;
    FTargetHeight: Integer;
    FAnimationStep: Integer;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.Timer1Timer(Sender: TObject);
begin
  if Panel1.Height < FTargetHeight then
    Panel1.Height := Panel1.Height + FAnimationStep
  else if Panel1.Height > FTargetHeight then
    Panel1.Height := Panel1.Height - FAnimationStep;

  if Abs(Panel1.Height - FTargetHeight) <= FAnimationStep then
  begin
    Panel1.Height := FTargetHeight;
    Timer1.Enabled := False;
  end;
end;

procedure TForm1.ToggleButtonClick(Sender: TObject);
var
  aHeight: Integer = 0;
begin
  if FPanelExpanded then
  begin
    aHeight:= ToggleButton.Height + 20; // Collapsed height
    ToggleButton.Caption := 'Expand';
  end
  else
  begin
    aHeight:= FOriginalHeight; // Expanded height
    ToggleButton.Caption := 'Collaps';
  end;

  if (chbAnimEnabled.State = cbChecked)
  then
    begin
      FTargetHeight := aHeight;
      Timer1.Enabled := True;
    end
  else Panel1.Height := aHeight;

  FPanelExpanded := not FPanelExpanded;

end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FPanelExpanded := True;
  FOriginalHeight := Panel1.Height;
  FTargetHeight := FOriginalHeight;
  FAnimationStep := 20;

  ToggleButton.Caption := 'Collaps';
  Timer1.Interval:= 10;
  Timer1.Enabled := False;
  chbAnimEnabled.Caption:= 'Enable animation';
end;

end.

