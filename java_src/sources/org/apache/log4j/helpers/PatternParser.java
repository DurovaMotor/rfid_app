package org.apache.log4j.helpers;

import com.uhf.uhfdemo.R;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.Date;
import org.apache.log4j.Layout;
import org.apache.log4j.spi.LocationInfo;
import org.apache.log4j.spi.LoggingEvent;

/* JADX INFO: loaded from: classes.dex */
public class PatternParser {
    static final int CLASS_LOCATION_CONVERTER = 1002;
    private static final int CONVERTER_STATE = 1;
    private static final int DOT_STATE = 3;
    private static final char ESCAPE_CHAR = '%';
    static final int FILE_LOCATION_CONVERTER = 1004;
    static final int FULL_LOCATION_CONVERTER = 1000;
    static final int LEVEL_CONVERTER = 2002;
    static final int LINE_LOCATION_CONVERTER = 1003;
    private static final int LITERAL_STATE = 0;
    private static final int MAX_STATE = 5;
    static final int MESSAGE_CONVERTER = 2004;
    static final int METHOD_LOCATION_CONVERTER = 1001;
    private static final int MINUS_STATE = 2;
    private static final int MIN_STATE = 4;
    static final int NDC_CONVERTER = 2003;
    static final int RELATIVE_TIME_CONVERTER = 2000;
    static final int THREAD_CONVERTER = 2001;
    static /* synthetic */ Class class$java$text$DateFormat;
    PatternConverter head;
    protected int i;
    protected String pattern;
    protected int patternLength;
    PatternConverter tail;
    protected StringBuffer currentLiteral = new StringBuffer(32);
    protected FormattingInfo formattingInfo = new FormattingInfo();
    int state = 0;

    public PatternParser(String str) {
        this.pattern = str;
        this.patternLength = str.length();
    }

    private void addToList(PatternConverter patternConverter) {
        if (this.head == null) {
            this.tail = patternConverter;
            this.head = patternConverter;
        } else {
            this.tail.next = patternConverter;
            this.tail = patternConverter;
        }
    }

    protected String extractOption() {
        int iIndexOf;
        int i;
        int i2 = this.i;
        if (i2 >= this.patternLength || this.pattern.charAt(i2) != '{' || (iIndexOf = this.pattern.indexOf(R.styleable.AppCompatTheme_windowMinWidthMinor, this.i)) <= (i = this.i)) {
            return null;
        }
        String strSubstring = this.pattern.substring(i + 1, iIndexOf);
        this.i = iIndexOf + 1;
        return strSubstring;
    }

    protected int extractPrecisionOption() {
        int i;
        NumberFormatException e;
        String strExtractOption = extractOption();
        if (strExtractOption == null) {
            return 0;
        }
        try {
            i = Integer.parseInt(strExtractOption);
            if (i <= 0) {
                try {
                    StringBuffer stringBuffer = new StringBuffer();
                    stringBuffer.append("Precision option (");
                    stringBuffer.append(strExtractOption);
                    stringBuffer.append(") isn't a positive integer.");
                    LogLog.error(stringBuffer.toString());
                    return 0;
                } catch (NumberFormatException e2) {
                    e = e2;
                    StringBuffer stringBuffer2 = new StringBuffer();
                    stringBuffer2.append("Category option \"");
                    stringBuffer2.append(strExtractOption);
                    stringBuffer2.append("\" not a decimal integer.");
                    LogLog.error(stringBuffer2.toString(), e);
                    return i;
                }
            }
        } catch (NumberFormatException e3) {
            i = 0;
            e = e3;
        }
        return i;
    }

    public PatternConverter parse() {
        this.i = 0;
        while (true) {
            int i = this.i;
            if (i >= this.patternLength) {
                break;
            }
            String str = this.pattern;
            this.i = i + 1;
            char cCharAt = str.charAt(i);
            int i2 = this.state;
            if (i2 == 0) {
                int i3 = this.i;
                if (i3 == this.patternLength) {
                    this.currentLiteral.append(cCharAt);
                } else if (cCharAt == '%') {
                    char cCharAt2 = this.pattern.charAt(i3);
                    if (cCharAt2 == '%') {
                        this.currentLiteral.append(cCharAt);
                        this.i++;
                    } else if (cCharAt2 == 'n') {
                        this.currentLiteral.append(Layout.LINE_SEP);
                        this.i++;
                    } else {
                        if (this.currentLiteral.length() != 0) {
                            addToList(new LiteralPatternConverter(this.currentLiteral.toString()));
                        }
                        this.currentLiteral.setLength(0);
                        this.currentLiteral.append(cCharAt);
                        this.state = 1;
                        this.formattingInfo.reset();
                    }
                } else {
                    this.currentLiteral.append(cCharAt);
                }
            } else if (i2 == 1) {
                this.currentLiteral.append(cCharAt);
                if (cCharAt == '-') {
                    this.formattingInfo.leftAlign = true;
                } else if (cCharAt == '.') {
                    this.state = 3;
                } else if (cCharAt >= '0' && cCharAt <= '9') {
                    this.formattingInfo.min = cCharAt - '0';
                    this.state = 4;
                } else {
                    finalizeConverter(cCharAt);
                }
            } else if (i2 == 3) {
                this.currentLiteral.append(cCharAt);
                if (cCharAt >= '0' && cCharAt <= '9') {
                    this.formattingInfo.max = cCharAt - '0';
                    this.state = 5;
                } else {
                    StringBuffer stringBuffer = new StringBuffer();
                    stringBuffer.append("Error occured in position ");
                    stringBuffer.append(this.i);
                    stringBuffer.append(".\n Was expecting digit, instead got char \"");
                    stringBuffer.append(cCharAt);
                    stringBuffer.append("\".");
                    LogLog.error(stringBuffer.toString());
                    this.state = 0;
                }
            } else if (i2 == 4) {
                this.currentLiteral.append(cCharAt);
                if (cCharAt >= '0' && cCharAt <= '9') {
                    FormattingInfo formattingInfo = this.formattingInfo;
                    formattingInfo.min = (formattingInfo.min * 10) + (cCharAt - '0');
                } else if (cCharAt == '.') {
                    this.state = 3;
                } else {
                    finalizeConverter(cCharAt);
                }
            } else if (i2 == 5) {
                this.currentLiteral.append(cCharAt);
                if (cCharAt >= '0' && cCharAt <= '9') {
                    FormattingInfo formattingInfo2 = this.formattingInfo;
                    formattingInfo2.max = (formattingInfo2.max * 10) + (cCharAt - '0');
                } else {
                    finalizeConverter(cCharAt);
                    this.state = 0;
                }
            }
        }
        if (this.currentLiteral.length() != 0) {
            addToList(new LiteralPatternConverter(this.currentLiteral.toString()));
        }
        return this.head;
    }

    static /* synthetic */ Class class$(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError(e.getMessage());
        }
    }

    protected void finalizeConverter(char c) {
        PatternConverter classNamePatternConverter;
        PatternConverter mDCPatternConverter;
        DateFormat simpleDateFormat;
        if (c == 'C') {
            classNamePatternConverter = new ClassNamePatternConverter(this, this.formattingInfo, extractPrecisionOption());
            this.currentLiteral.setLength(0);
        } else if (c != 'F') {
            if (c == 'X') {
                mDCPatternConverter = new MDCPatternConverter(this.formattingInfo, extractOption());
                this.currentLiteral.setLength(0);
            } else if (c == 'p') {
                classNamePatternConverter = new BasicPatternConverter(this.formattingInfo, LEVEL_CONVERTER);
                this.currentLiteral.setLength(0);
            } else if (c == 'r') {
                classNamePatternConverter = new BasicPatternConverter(this.formattingInfo, RELATIVE_TIME_CONVERTER);
                this.currentLiteral.setLength(0);
            } else if (c == 't') {
                classNamePatternConverter = new BasicPatternConverter(this.formattingInfo, THREAD_CONVERTER);
                this.currentLiteral.setLength(0);
            } else if (c == 'x') {
                classNamePatternConverter = new BasicPatternConverter(this.formattingInfo, NDC_CONVERTER);
                this.currentLiteral.setLength(0);
            } else if (c == 'L') {
                classNamePatternConverter = new LocationPatternConverter(this, this.formattingInfo, 1003);
                this.currentLiteral.setLength(0);
            } else if (c == 'M') {
                classNamePatternConverter = new LocationPatternConverter(this, this.formattingInfo, 1001);
                this.currentLiteral.setLength(0);
            } else if (c == 'c') {
                classNamePatternConverter = new CategoryPatternConverter(this, this.formattingInfo, extractPrecisionOption());
                this.currentLiteral.setLength(0);
            } else if (c == 'd') {
                String strExtractOption = extractOption();
                if (strExtractOption == null) {
                    strExtractOption = AbsoluteTimeDateFormat.ISO8601_DATE_FORMAT;
                }
                if (strExtractOption.equalsIgnoreCase(AbsoluteTimeDateFormat.ISO8601_DATE_FORMAT)) {
                    simpleDateFormat = new ISO8601DateFormat();
                } else if (strExtractOption.equalsIgnoreCase(AbsoluteTimeDateFormat.ABS_TIME_DATE_FORMAT)) {
                    simpleDateFormat = new AbsoluteTimeDateFormat();
                } else if (strExtractOption.equalsIgnoreCase(AbsoluteTimeDateFormat.DATE_AND_TIME_DATE_FORMAT)) {
                    simpleDateFormat = new DateTimeDateFormat();
                } else {
                    try {
                        simpleDateFormat = new SimpleDateFormat(strExtractOption);
                    } catch (IllegalArgumentException e) {
                        StringBuffer stringBuffer = new StringBuffer();
                        stringBuffer.append("Could not instantiate SimpleDateFormat with ");
                        stringBuffer.append(strExtractOption);
                        LogLog.error(stringBuffer.toString(), e);
                        Class clsClass$ = class$java$text$DateFormat;
                        if (clsClass$ == null) {
                            clsClass$ = class$("java.text.DateFormat");
                            class$java$text$DateFormat = clsClass$;
                        }
                        simpleDateFormat = (DateFormat) OptionConverter.instantiateByClassName("org.apache.log4j.helpers.ISO8601DateFormat", clsClass$, null);
                    }
                }
                mDCPatternConverter = new DatePatternConverter(this.formattingInfo, simpleDateFormat);
                this.currentLiteral.setLength(0);
            } else if (c == 'l') {
                classNamePatternConverter = new LocationPatternConverter(this, this.formattingInfo, 1000);
                this.currentLiteral.setLength(0);
            } else if (c == 'm') {
                classNamePatternConverter = new BasicPatternConverter(this.formattingInfo, MESSAGE_CONVERTER);
                this.currentLiteral.setLength(0);
            } else {
                StringBuffer stringBuffer2 = new StringBuffer();
                stringBuffer2.append("Unexpected char [");
                stringBuffer2.append(c);
                stringBuffer2.append("] at position ");
                stringBuffer2.append(this.i);
                stringBuffer2.append(" in conversion patterrn.");
                LogLog.error(stringBuffer2.toString());
                classNamePatternConverter = new LiteralPatternConverter(this.currentLiteral.toString());
                this.currentLiteral.setLength(0);
            }
            classNamePatternConverter = mDCPatternConverter;
        } else {
            classNamePatternConverter = new LocationPatternConverter(this, this.formattingInfo, 1004);
            this.currentLiteral.setLength(0);
        }
        addConverter(classNamePatternConverter);
    }

    protected void addConverter(PatternConverter patternConverter) {
        this.currentLiteral.setLength(0);
        addToList(patternConverter);
        this.state = 0;
        this.formattingInfo.reset();
    }

    private static class BasicPatternConverter extends PatternConverter {
        int type;

        BasicPatternConverter(FormattingInfo formattingInfo, int i) {
            super(formattingInfo);
            this.type = i;
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public String convert(LoggingEvent loggingEvent) {
            switch (this.type) {
                case PatternParser.RELATIVE_TIME_CONVERTER /* 2000 */:
                    return Long.toString(loggingEvent.timeStamp - LoggingEvent.getStartTime());
                case PatternParser.THREAD_CONVERTER /* 2001 */:
                    return loggingEvent.getThreadName();
                case PatternParser.LEVEL_CONVERTER /* 2002 */:
                    return loggingEvent.getLevel().toString();
                case PatternParser.NDC_CONVERTER /* 2003 */:
                    return loggingEvent.getNDC();
                case PatternParser.MESSAGE_CONVERTER /* 2004 */:
                    return loggingEvent.getRenderedMessage();
                default:
                    return null;
            }
        }
    }

    private static class LiteralPatternConverter extends PatternConverter {
        private String literal;

        LiteralPatternConverter(String str) {
            this.literal = str;
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public final void format(StringBuffer stringBuffer, LoggingEvent loggingEvent) {
            stringBuffer.append(this.literal);
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public String convert(LoggingEvent loggingEvent) {
            return this.literal;
        }
    }

    private static class DatePatternConverter extends PatternConverter {
        private Date date;
        private DateFormat df;

        DatePatternConverter(FormattingInfo formattingInfo, DateFormat dateFormat) {
            super(formattingInfo);
            this.date = new Date();
            this.df = dateFormat;
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public String convert(LoggingEvent loggingEvent) {
            this.date.setTime(loggingEvent.timeStamp);
            try {
                return this.df.format(this.date);
            } catch (Exception e) {
                LogLog.error("Error occured while converting date.", e);
                return null;
            }
        }
    }

    private static class MDCPatternConverter extends PatternConverter {
        private String key;

        MDCPatternConverter(FormattingInfo formattingInfo, String str) {
            super(formattingInfo);
            this.key = str;
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public String convert(LoggingEvent loggingEvent) {
            Object mdc = loggingEvent.getMDC(this.key);
            if (mdc == null) {
                return null;
            }
            return mdc.toString();
        }
    }

    private class LocationPatternConverter extends PatternConverter {
        private final /* synthetic */ PatternParser this$0;
        int type;

        LocationPatternConverter(PatternParser patternParser, FormattingInfo formattingInfo, int i) {
            super(formattingInfo);
            this.this$0 = patternParser;
            this.type = i;
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public String convert(LoggingEvent loggingEvent) {
            LocationInfo locationInformation = loggingEvent.getLocationInformation();
            switch (this.type) {
                case 1000:
                    return locationInformation.fullInfo;
                case 1001:
                    return locationInformation.getMethodName();
                case 1002:
                default:
                    return null;
                case 1003:
                    return locationInformation.getLineNumber();
                case 1004:
                    return locationInformation.getFileName();
            }
        }
    }

    private static abstract class NamedPatternConverter extends PatternConverter {
        int precision;

        abstract String getFullyQualifiedName(LoggingEvent loggingEvent);

        NamedPatternConverter(FormattingInfo formattingInfo, int i) {
            super(formattingInfo);
            this.precision = i;
        }

        @Override // org.apache.log4j.helpers.PatternConverter
        public String convert(LoggingEvent loggingEvent) {
            String fullyQualifiedName = getFullyQualifiedName(loggingEvent);
            if (this.precision <= 0) {
                return fullyQualifiedName;
            }
            int length = fullyQualifiedName.length();
            int iLastIndexOf = length - 1;
            for (int i = this.precision; i > 0; i--) {
                iLastIndexOf = fullyQualifiedName.lastIndexOf(46, iLastIndexOf - 1);
                if (iLastIndexOf == -1) {
                    return fullyQualifiedName;
                }
            }
            return fullyQualifiedName.substring(iLastIndexOf + 1, length);
        }
    }

    private class ClassNamePatternConverter extends NamedPatternConverter {
        private final /* synthetic */ PatternParser this$0;

        ClassNamePatternConverter(PatternParser patternParser, FormattingInfo formattingInfo, int i) {
            super(formattingInfo, i);
            this.this$0 = patternParser;
        }

        @Override // org.apache.log4j.helpers.PatternParser.NamedPatternConverter
        String getFullyQualifiedName(LoggingEvent loggingEvent) {
            return loggingEvent.getLocationInformation().getClassName();
        }
    }

    private class CategoryPatternConverter extends NamedPatternConverter {
        private final /* synthetic */ PatternParser this$0;

        CategoryPatternConverter(PatternParser patternParser, FormattingInfo formattingInfo, int i) {
            super(formattingInfo, i);
            this.this$0 = patternParser;
        }

        @Override // org.apache.log4j.helpers.PatternParser.NamedPatternConverter
        String getFullyQualifiedName(LoggingEvent loggingEvent) {
            return loggingEvent.getLoggerName();
        }
    }
}
