package org.apache.log4j.helpers;

import com.idata.gg.reader.api.protocol.gx.EnumG;
import java.lang.reflect.InvocationTargetException;
import java.net.URL;
import java.util.Properties;
import org.apache.log4j.Level;
import org.apache.log4j.PropertyConfigurator;
import org.apache.log4j.spi.Configurator;
import org.apache.log4j.spi.LoggerRepository;

/* JADX INFO: loaded from: classes.dex */
public class OptionConverter {
    static String DELIM_START = "${";
    static int DELIM_START_LEN = 2;
    static char DELIM_STOP = '}';
    static int DELIM_STOP_LEN = 1;
    static /* synthetic */ Class class$java$lang$String;
    static /* synthetic */ Class class$org$apache$log4j$Level;
    static /* synthetic */ Class class$org$apache$log4j$spi$Configurator;

    static /* synthetic */ Class class$(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError(e.getMessage());
        }
    }

    private OptionConverter() {
    }

    public static String[] concatanateArrays(String[] strArr, String[] strArr2) {
        String[] strArr3 = new String[strArr.length + strArr2.length];
        System.arraycopy(strArr, 0, strArr3, 0, strArr.length);
        System.arraycopy(strArr2, 0, strArr3, strArr.length, strArr2.length);
        return strArr3;
    }

    public static String convertSpecialChars(String str) {
        int length = str.length();
        StringBuffer stringBuffer = new StringBuffer(length);
        int i = 0;
        while (i < length) {
            int i2 = i + 1;
            char cCharAt = str.charAt(i);
            if (cCharAt == '\\') {
                int i3 = i2 + 1;
                char cCharAt2 = str.charAt(i2);
                if (cCharAt2 == 'n') {
                    cCharAt2 = '\n';
                } else if (cCharAt2 == 'r') {
                    cCharAt2 = '\r';
                } else if (cCharAt2 == 't') {
                    cCharAt2 = '\t';
                } else if (cCharAt2 == 'f') {
                    cCharAt2 = '\f';
                } else if (cCharAt2 == '\b') {
                    i2 = i3;
                    cCharAt = '\b';
                } else if (cCharAt2 == '\"') {
                    i2 = i3;
                    cCharAt = '\"';
                } else if (cCharAt2 == '\'') {
                    i2 = i3;
                    cCharAt = '\'';
                } else if (cCharAt2 == '\\') {
                    i2 = i3;
                    cCharAt = '\\';
                }
                char c = cCharAt2;
                i2 = i3;
                cCharAt = c;
            }
            stringBuffer.append(cCharAt);
            i = i2;
        }
        return stringBuffer.toString();
    }

    public static String getSystemProperty(String str, String str2) {
        try {
            return System.getProperty(str, str2);
        } catch (Throwable unused) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("Was not allowed to read system property \"");
            stringBuffer.append(str);
            stringBuffer.append("\".");
            LogLog.debug(stringBuffer.toString());
            return str2;
        }
    }

    public static Object instantiateByKey(Properties properties, String str, Class cls, Object obj) {
        String strFindAndSubst = findAndSubst(str, properties);
        if (strFindAndSubst == null) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("Could not find value for key ");
            stringBuffer.append(str);
            LogLog.error(stringBuffer.toString());
            return obj;
        }
        return instantiateByClassName(strFindAndSubst.trim(), cls, obj);
    }

    public static boolean toBoolean(String str, boolean z) {
        if (str == null) {
            return z;
        }
        String strTrim = str.trim();
        if ("true".equalsIgnoreCase(strTrim)) {
            return true;
        }
        if ("false".equalsIgnoreCase(strTrim)) {
            return false;
        }
        return z;
    }

    public static int toInt(String str, int i) {
        if (str != null) {
            String strTrim = str.trim();
            try {
                return Integer.valueOf(strTrim).intValue();
            } catch (NumberFormatException e) {
                StringBuffer stringBuffer = new StringBuffer();
                stringBuffer.append("[");
                stringBuffer.append(strTrim);
                stringBuffer.append("] is not in proper int form.");
                LogLog.error(stringBuffer.toString());
                e.printStackTrace();
            }
        }
        return i;
    }

    public static Level toLevel(String str, Level level) {
        Class<?> clsClass$;
        Class<?> clsClass$2;
        if (str == null) {
            return level;
        }
        String strTrim = str.trim();
        int iIndexOf = strTrim.indexOf(35);
        if (iIndexOf == -1) {
            if (DateLayout.NULL_DATE_FORMAT.equalsIgnoreCase(strTrim)) {
                return null;
            }
            return Level.toLevel(strTrim, level);
        }
        String strSubstring = strTrim.substring(iIndexOf + 1);
        String strSubstring2 = strTrim.substring(0, iIndexOf);
        if (DateLayout.NULL_DATE_FORMAT.equalsIgnoreCase(strSubstring2)) {
            return null;
        }
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append("toLevel:class=[");
        stringBuffer.append(strSubstring);
        stringBuffer.append("]");
        stringBuffer.append(":pri=[");
        stringBuffer.append(strSubstring2);
        stringBuffer.append("]");
        LogLog.debug(stringBuffer.toString());
        try {
            Class clsLoadClass = Loader.loadClass(strSubstring);
            Class<?>[] clsArr = new Class[2];
            if (class$java$lang$String == null) {
                clsClass$ = class$("java.lang.String");
                class$java$lang$String = clsClass$;
            } else {
                clsClass$ = class$java$lang$String;
            }
            clsArr[0] = clsClass$;
            if (class$org$apache$log4j$Level == null) {
                clsClass$2 = class$("org.apache.log4j.Level");
                class$org$apache$log4j$Level = clsClass$2;
            } else {
                clsClass$2 = class$org$apache$log4j$Level;
            }
            clsArr[1] = clsClass$2;
            return (Level) clsLoadClass.getMethod("toLevel", clsArr).invoke(null, strSubstring2, level);
        } catch (ClassCastException e) {
            StringBuffer stringBuffer2 = new StringBuffer();
            stringBuffer2.append("class [");
            stringBuffer2.append(strSubstring);
            stringBuffer2.append("] is not a subclass of org.apache.log4j.Level");
            LogLog.warn(stringBuffer2.toString(), e);
            return level;
        } catch (ClassNotFoundException unused) {
            StringBuffer stringBuffer3 = new StringBuffer();
            stringBuffer3.append("custom level class [");
            stringBuffer3.append(strSubstring);
            stringBuffer3.append("] not found.");
            LogLog.warn(stringBuffer3.toString());
            return level;
        } catch (IllegalAccessException e2) {
            StringBuffer stringBuffer4 = new StringBuffer();
            stringBuffer4.append("class [");
            stringBuffer4.append(strSubstring);
            stringBuffer4.append("] cannot be instantiated due to access restrictions");
            LogLog.warn(stringBuffer4.toString(), e2);
            return level;
        } catch (NoSuchMethodException e3) {
            StringBuffer stringBuffer5 = new StringBuffer();
            stringBuffer5.append("custom level class [");
            stringBuffer5.append(strSubstring);
            stringBuffer5.append("]");
            stringBuffer5.append(" does not have a constructor which takes one string parameter");
            LogLog.warn(stringBuffer5.toString(), e3);
            return level;
        } catch (InvocationTargetException e4) {
            StringBuffer stringBuffer6 = new StringBuffer();
            stringBuffer6.append("custom level class [");
            stringBuffer6.append(strSubstring);
            stringBuffer6.append("]");
            stringBuffer6.append(" could not be instantiated");
            LogLog.warn(stringBuffer6.toString(), e4);
            return level;
        } catch (Exception e5) {
            StringBuffer stringBuffer7 = new StringBuffer();
            stringBuffer7.append("class [");
            stringBuffer7.append(strSubstring);
            stringBuffer7.append("], level [");
            stringBuffer7.append(strSubstring2);
            stringBuffer7.append("] conversion failed.");
            LogLog.warn(stringBuffer7.toString(), e5);
            return level;
        }
    }

    public static long toFileSize(String str, long j) {
        if (str == null) {
            return j;
        }
        String upperCase = str.trim().toUpperCase();
        long j2 = 1;
        int iIndexOf = upperCase.indexOf("KB");
        if (iIndexOf != -1) {
            j2 = EnumG.AntennaNo_11;
            upperCase = upperCase.substring(0, iIndexOf);
        } else {
            int iIndexOf2 = upperCase.indexOf("MB");
            if (iIndexOf2 != -1) {
                j2 = EnumG.AntennaNo_21;
                upperCase = upperCase.substring(0, iIndexOf2);
            } else {
                int iIndexOf3 = upperCase.indexOf("GB");
                if (iIndexOf3 != -1) {
                    j2 = EnumG.AntennaNo_31;
                    upperCase = upperCase.substring(0, iIndexOf3);
                }
            }
        }
        if (upperCase != null) {
            try {
                return Long.valueOf(upperCase).longValue() * j2;
            } catch (NumberFormatException e) {
                StringBuffer stringBuffer = new StringBuffer();
                stringBuffer.append("[");
                stringBuffer.append(upperCase);
                stringBuffer.append("] is not in proper int form.");
                LogLog.error(stringBuffer.toString());
                StringBuffer stringBuffer2 = new StringBuffer();
                stringBuffer2.append("[");
                stringBuffer2.append(str);
                stringBuffer2.append("] not in expected format.");
                LogLog.error(stringBuffer2.toString(), e);
            }
        }
        return j;
    }

    public static String findAndSubst(String str, Properties properties) {
        String property = properties.getProperty(str);
        if (property == null) {
            return null;
        }
        try {
            return substVars(property, properties);
        } catch (IllegalArgumentException e) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("Bad option value [");
            stringBuffer.append(property);
            stringBuffer.append("].");
            LogLog.error(stringBuffer.toString(), e);
            return property;
        }
    }

    public static Object instantiateByClassName(String str, Class cls, Object obj) {
        if (str != null) {
            try {
                Class<?> clsLoadClass = Loader.loadClass(str);
                if (!cls.isAssignableFrom(clsLoadClass)) {
                    StringBuffer stringBuffer = new StringBuffer();
                    stringBuffer.append("A \"");
                    stringBuffer.append(str);
                    stringBuffer.append("\" object is not assignable to a \"");
                    stringBuffer.append(cls.getName());
                    stringBuffer.append("\" variable.");
                    LogLog.error(stringBuffer.toString());
                    StringBuffer stringBuffer2 = new StringBuffer();
                    stringBuffer2.append("The class \"");
                    stringBuffer2.append(cls.getName());
                    stringBuffer2.append("\" was loaded by ");
                    LogLog.error(stringBuffer2.toString());
                    StringBuffer stringBuffer3 = new StringBuffer();
                    stringBuffer3.append("[");
                    stringBuffer3.append(cls.getClassLoader());
                    stringBuffer3.append("] whereas object of type ");
                    LogLog.error(stringBuffer3.toString());
                    StringBuffer stringBuffer4 = new StringBuffer();
                    stringBuffer4.append("\"");
                    stringBuffer4.append(clsLoadClass.getName());
                    stringBuffer4.append("\" was loaded by [");
                    stringBuffer4.append(clsLoadClass.getClassLoader());
                    stringBuffer4.append("].");
                    LogLog.error(stringBuffer4.toString());
                    return obj;
                }
                return clsLoadClass.newInstance();
            } catch (Exception e) {
                StringBuffer stringBuffer5 = new StringBuffer();
                stringBuffer5.append("Could not instantiate class [");
                stringBuffer5.append(str);
                stringBuffer5.append("].");
                LogLog.error(stringBuffer5.toString(), e);
            }
        }
        return obj;
    }

    public static String substVars(String str, Properties properties) throws IllegalArgumentException {
        StringBuffer stringBuffer = new StringBuffer();
        int i = 0;
        while (true) {
            int iIndexOf = str.indexOf(DELIM_START, i);
            if (iIndexOf == -1) {
                if (i == 0) {
                    return str;
                }
                stringBuffer.append(str.substring(i, str.length()));
                return stringBuffer.toString();
            }
            stringBuffer.append(str.substring(i, iIndexOf));
            int iIndexOf2 = str.indexOf(DELIM_STOP, iIndexOf);
            if (iIndexOf2 == -1) {
                StringBuffer stringBuffer2 = new StringBuffer();
                stringBuffer2.append('\"');
                stringBuffer2.append(str);
                stringBuffer2.append("\" has no closing brace. Opening brace at position ");
                stringBuffer2.append(iIndexOf);
                stringBuffer2.append('.');
                throw new IllegalArgumentException(stringBuffer2.toString());
            }
            String strSubstring = str.substring(iIndexOf + DELIM_START_LEN, iIndexOf2);
            String systemProperty = getSystemProperty(strSubstring, null);
            if (systemProperty == null && properties != null) {
                systemProperty = properties.getProperty(strSubstring);
            }
            if (systemProperty != null) {
                stringBuffer.append(substVars(systemProperty, properties));
            }
            i = iIndexOf2 + DELIM_STOP_LEN;
        }
    }

    public static void selectAndConfigure(URL url, String str, LoggerRepository loggerRepository) {
        Configurator propertyConfigurator;
        String file = url.getFile();
        if (str == null && file != null && file.endsWith(".xml")) {
            str = "org.apache.log4j.xml.DOMConfigurator";
        }
        if (str != null) {
            StringBuffer stringBuffer = new StringBuffer();
            stringBuffer.append("Preferred configurator class: ");
            stringBuffer.append(str);
            LogLog.debug(stringBuffer.toString());
            Class clsClass$ = class$org$apache$log4j$spi$Configurator;
            if (clsClass$ == null) {
                clsClass$ = class$("org.apache.log4j.spi.Configurator");
                class$org$apache$log4j$spi$Configurator = clsClass$;
            }
            propertyConfigurator = (Configurator) instantiateByClassName(str, clsClass$, null);
            if (propertyConfigurator == null) {
                StringBuffer stringBuffer2 = new StringBuffer();
                stringBuffer2.append("Could not instantiate configurator [");
                stringBuffer2.append(str);
                stringBuffer2.append("].");
                LogLog.error(stringBuffer2.toString());
                return;
            }
        } else {
            propertyConfigurator = new PropertyConfigurator();
        }
        propertyConfigurator.doConfigure(url, loggerRepository);
    }
}
