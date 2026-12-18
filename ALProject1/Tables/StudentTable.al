
table 50100 "Student"
{
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Student ID"; Integer)
        {
            DataClassification = CustomerContent;
        }

        field(2; "Student Name"; Text[100])
        {
            DataClassification = CustomerContent;
        }

        field(3; Course; Text[50])
        {
            DataClassification = CustomerContent;
        }

        field(4; Email; Text[100])
        {
            DataClassification = CustomerContent;
        }

        field(5; Age; Integer)
        {
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "Student ID")
        {
            Clustered = true;
        }
    }
}
