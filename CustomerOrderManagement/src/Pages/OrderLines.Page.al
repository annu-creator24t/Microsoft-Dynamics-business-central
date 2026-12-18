
page 60303 OrderCard
{
    PageType = Card;
    SourceTable = OrderHeader;
    ApplicationArea = All;
    Caption = 'Order Card';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Customer No."; Rec."Customer No.")
                {
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                }
            }

            part(OrderLines; OrderLines)
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    trigger OnOpenPage()
    begin
        Message('Welcome to Card page!!!!!!');
    end;

    trigger OnClosePage()
    begin
        Message('Order page closed .......');
    end;

    trigger OnAfterGetRecord()
    begin
        if Rec."Customer No." = '10000' then
            Message('welcome Premium Customer!');
    end;
}
