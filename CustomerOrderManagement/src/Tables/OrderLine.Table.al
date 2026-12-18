
table 60301 OrderLine
{
    Caption = 'Order Line';

    fields
    {
        field(1; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }


        field(2; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }


        field(3; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item."No.";

            trigger OnValidate()
            var
                ItemRec: Record Item;
            begin
                if "Item No." = '' then
                    "Item Description" := ''
                else begin
                    ItemRec.Get("Item No.");
                    "Item Description" := ItemRec.Description;
                end;
            end;
        }



        field(4; "Item Description"; Text[100])
        {
            Caption = 'Item Description';
        }



        field(5; Quantity; Decimal)
        {
            Caption = 'Quantity';

            trigger OnValidate()
            begin
                Validate(Amount, Quantity * "Unit Price");
            end;
        }



        field(6; "Unit Price"; Decimal)
        {
            Caption = 'Unit Price';

            trigger OnValidate()
            begin
                Validate(Amount, Quantity * "Unit Price");
            end;
        }



        field(7; Amount; Decimal)
        {
            Caption = 'Amount';
        }
    }



    keys
    {
        key(PrimaryKey; "Document No.", "Line No.")
        {
            Clustered = true;
        }
    }





    trigger OnInsert()
    var
        LastOrderLine: Record OrderLine;
    begin
        if "Line No." = 0 then begin
            LastOrderLine.SetRange("Document No.", "Document No.");

            if LastOrderLine.FindLast() then
                "Line No." := LastOrderLine."Line No." + 10000
            else
                "Line No." := 10000;
        end;
    end;
}
