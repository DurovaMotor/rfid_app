package jxl.biff.formula;

import java.util.HashMap;
import java.util.Locale;
import java.util.ResourceBundle;
import jxl.common.Logger;

/* JADX INFO: loaded from: classes.dex */
public class FunctionNames {
    private static Logger logger = Logger.getLogger(FunctionNames.class);
    private HashMap functions;
    private HashMap names;

    public FunctionNames(Locale locale) {
        ResourceBundle bundle = ResourceBundle.getBundle("functions", locale);
        Function[] functions = Function.getFunctions();
        this.names = new HashMap(functions.length);
        this.functions = new HashMap(functions.length);
        for (Function function : functions) {
            String propertyName = function.getPropertyName();
            String string = propertyName.length() != 0 ? bundle.getString(propertyName) : null;
            if (string != null) {
                this.names.put(function, string);
                this.functions.put(string, function);
            }
        }
    }

    Function getFunction(String str) {
        return (Function) this.functions.get(str);
    }

    String getName(Function function) {
        return (String) this.names.get(function);
    }
}
