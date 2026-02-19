@IsTest
public with sharing class OccasionTests {

    @IsTest static void testSimpleOffset(){
        Assert.areEqual(Datetime.newInstanceGmt(2026, 2, 17, 15, 0, 0),
            Occasion.fromString('2026-02-17 09:00', 'America/Chicago'));
    }

    @IsTest static void testBeforeDstShift(){
        Assert.areEqual(Datetime.newInstanceGmt(2026, 3, 8, 7, 59, 0),
            Occasion.fromString('2026-03-8 01:59', 'America/Chicago'));
    }

    @IsTest static void testAfterDstShift(){
        // problem is that GMT crosses DST weirdly
        Assert.areEqual(Datetime.newInstanceGmt(2026, 3, 8, 8, 01, 0),
            Occasion.fromString('2026-03-8 3:01', 'America/Chicago'));
    }

    @IsTest static void testBeforeDstUnshift(){
        Assert.areEqual(Datetime.newInstanceGmt(2026, 11, 1, 6, 59, 0),
            Occasion.fromString('2026-11-1 01:59', 'America/Chicago'));
    }

    @IsTest static void testAfterDstUnshift(){
        // problem is that GMT crosses DST weirdly
        Assert.areEqual(Datetime.newInstanceGmt(2026, 11, 1, 8, 01, 0),
            Occasion.fromString('2026-11-01 2:01', 'America/Chicago'));
    }

    @IsTest static void testDayAfter(){
        Assert.areEqual(Datetime.newInstanceGmt(2026, 3, 9, 9, 30, 0),
            Occasion.fromString('2026-03-9 04:30', 'America/Chicago'));
    }
}