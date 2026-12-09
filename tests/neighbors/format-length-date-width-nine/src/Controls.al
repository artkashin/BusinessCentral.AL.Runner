codeunit 69631 "FMT Date Width Controls"
{
    Subtype = Test;
    TestPermissions = Disabled;

    [Test]
    procedure DateWithNoWidth()
    var
        PriorLanguage: Integer;
        Formatted: Text;
    begin
        PriorLanguage := GlobalLanguage();
        GlobalLanguage(1033);
        Formatted := Format(20240115D, 0, 0);
        GlobalLanguage(PriorLanguage);
        if Formatted <> '01/15/24' then
            Error('The date without a width was [%1].', Formatted);
    end;

    [Test]
    procedure UndefinedDateWithLengthEight()
    begin
        if Format(0D, 8, 0) <> '        ' then
            Error('Expected eight spaces at width eight.');
    end;

    [Test]
    procedure EmptyFormatStringAtWidthNine()
    begin
        if Format(0D, 9, '') <> '         ' then
            Error('Expected nine spaces from the empty format string.');
    end;
}
