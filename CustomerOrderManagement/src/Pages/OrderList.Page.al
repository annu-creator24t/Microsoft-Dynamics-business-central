
page 60302 OrderList
{
    PageType = List;

    SourceTable = OrderHeader;

    ApplicationArea = All;

    UsageCategory = Lists;

    Caption = 'Order List';

    CardPageId = OrderCard;

    layout
    {
        area(Content)
        {
            repeater(General)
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
        }
    }
}
