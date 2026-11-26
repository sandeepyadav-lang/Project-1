codeunit 69001 "ZATCA QR Generator"
{
    [TryFunction]
    procedure GenerateQRCodeImage(SourceText: Text; var TempBlob: Codeunit "Temp Blob")
    var
        OutStream: OutStream;
        Base64: Codeunit "Base64 Convert";
    begin
        SourceText := SourceText.Replace('data:image/gif;base64,', '');
        TempBlob.CreateOutStream(OutStream);
        Base64.FromBase64(SourceText, OutStream);
    end;
}
