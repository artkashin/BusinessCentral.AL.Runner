codeunit 69630 "FMT Date Width Nine"
{
    Subtype = Test;
    TestPermissions = Disabled;

    [Test]
    procedure UndefinedDateWithLengthNine()
    var
        Seen: Text;
    begin
        Seen := Format(0D, 9, 0);
        if (StrLen(Seen) <> 9) or (DelChr(Seen, '=', ' ') <> '') then
            Error('Expected nine spaces from the undefined date.');
    end;

    [Test]
    procedure DateWithWidthNine()
    var
        PriorLanguage: Integer;
        FirstDate: Date;
        SecondDate: Date;
        One: Text;
        Two: Text;
    begin
        PriorLanguage := GlobalLanguage();
        GlobalLanguage(1033);
        FirstDate := 20240115D;
        SecondDate := 20271103D;
        One := Format(FirstDate, 9);
        Two := Format(SecondDate, 9, 0);
        GlobalLanguage(PriorLanguage);
        if (One <> ' 01/15/24') or (Two <> ' 11/03/27') then
            Error('Neutral Date rendering was [%1] and [%2].', One, Two);
    end;


}
