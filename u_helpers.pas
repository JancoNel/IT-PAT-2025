unit u_helpers;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Mask, Vcl.ExtCtrls,
  System.NetEncoding;

type
  TBase64Encoding = class(TNetEncoding)
  end;

implementation

function EncodeB64(input: string): string;
begin
  Result := TNetEncoding.Base64.Encode(input);
end;

function DecodeB64(input: string): string;
begin
  Result := TNetEncoding.Base64.Decode(input);
end;

end.
