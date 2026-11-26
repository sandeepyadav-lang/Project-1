permissionset 69000 "ZATCA E-Invoice"
{
    Assignable = true;
    Permissions = tabledata "ZATCA E-Invoice Int. Logs" = RIMD,
        tabledata "ZATCA E-Invoice Int. Setup" = RIMD,
        table "ZATCA E-Invoice Int. Logs" = X,
        table "ZATCA E-Invoice Int. Setup" = X,
        codeunit "ZATCA QR Generator" = X,
        codeunit "Zatca Sales E-Invoice Mgt." = X,
        page "Purch. Cr. ZATCA QR Code" = X,
        page "Sales Cr. ZATCA QR Code" = X,
        page "Sales Inv. ZATCA QR Code" = X,
        page "ZATCA E-Invoice Int. Log" = X,
        page "ZATCA E-Invoice Int. Logs" = X,
        page "ZATCA E-Invoice Int. Setup" = X,
        tabledata "ZATCA ZERO TAX RATE RE" = RIMD,
        table "ZATCA ZERO TAX RATE RE" = X,
        codeunit "QR Image" = X,
        codeunit "SalCreditNote QR Image" = X,
        page "ZATCA ZERO TAX RATE RE" = X;
}