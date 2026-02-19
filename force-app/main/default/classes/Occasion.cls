public with sharing class Occasion {

    /**
     * Take a datetime string input and a timezone name and convert them into a Datetime instance
     *
     * @param timeString datetime formatted as '2020-01-22 06:30' or '2020-01-22 06:30:00'
     * @param tzName name of a timezone such as "America/Chicago"
     */
    public static Datetime fromString(String timeString, String tzName){

        TimeZone tz = Timezone.getTimeZone(tzName);

        // Customize or enhance the parser to match your date string format
        List<String> dateTimeParts = timeString.split(' ');
        List<String> dateParts = dateTimeParts[0].split('-');
        List<String> timeParts = dateTimeParts[1].split(':');
        // make sure we pad out the time to seconds if needed
        while(timeParts.size() < 3){
            timeParts.add('0');
        }
        // initialize the moment as GMT
        Datetime startTime = Datetime.newInstanceGmt(
            Integer.valueOf(dateParts[0]),
            Integer.valueOf(dateParts[1]),
            Integer.valueOf(dateParts[2]),
            Integer.valueOf(timeParts[0]),
            Integer.valueOf(timeParts[1]),
            Integer.valueOf(timeParts[2]));

        Datetime startDstCheck = startTime.addDays(-1);
        Datetime endDstCheck = startTime.addDays(1);

        Integer earlyOffset = tz.getOffset(startDstCheck) * -1;
        Integer lateOffset = tz.getOffset(endDstCheck) * -1;

        Datetime shiftedTime = startTime.addSeconds(earlyOffset / 1000);

        if(earlyOffset == lateOffset){
            // no DST shift detected around input
            return shiftedTime;
        }
        // DST shift close to target time, further eval needed

        // compare the hours output, if they are the same number then we should have the correct moment
        String hours = shiftedTime.format('h', tzName);
        if(Integer.valueOf(hours) == Integer.valueOf(timeParts[0])){
            return shiftedTime;
        }
        // Hours didn't match, use the later offset
        return startTime.addSeconds(lateOffset / 1000);
    }
}