
report 50100 "Sales Summary"
{
    Caption = 'Sales Summary';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    DefaultLayout = RDLC;
    RDLCLayout = 'layouts/SalesSummary.rdlc';

    dataset
    {
        dataitem(SalesInvoiceHeader; "Sales Invoice Header")
        {
            RequestFilterFields = "Posting Date";
            column(InvoiceNo; "No.")
            {
            }

            column(CustomerName; "Sell-to Customer Name")
            {
            }

            column(PostingDate; "Posting Date")
            {
            }
            dataitem(SalesInvoiceLine; "Sales Invoice Line")
            {
                DataItemLinkReference = SalesInvoiceHeader;
                DataItemLink = "Document No." = field("No.");

                DataItemTableView =
                    sorting("Document No.", "Line No.");

                column(ItemNo; "No.")
                {
                }

                column(ItemDescription; Description)
                {
                }

                column(Quantity; Quantity)
                {
                }

                column(LineAmount; "Line Amount")
                {
                }

                trigger OnPreDataItem()
                begin
                    SetRange(Type, Type::Item);
                end;
            }
        }
    }
}
