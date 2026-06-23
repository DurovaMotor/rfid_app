package org.apache.log4j.chainsaw;

import java.awt.event.ActionEvent;
import javax.swing.AbstractAction;
import org.apache.log4j.Logger;

/* JADX INFO: loaded from: classes.dex */
class ExitAction extends AbstractAction {
    public static final ExitAction INSTANCE;
    private static final Logger LOG;
    static /* synthetic */ Class class$org$apache$log4j$chainsaw$ExitAction;

    static /* synthetic */ Class class$(String str) {
        try {
            return Class.forName(str);
        } catch (ClassNotFoundException e) {
            throw new NoClassDefFoundError(e.getMessage());
        }
    }

    static {
        Class clsClass$ = class$org$apache$log4j$chainsaw$ExitAction;
        if (clsClass$ == null) {
            clsClass$ = class$("org.apache.log4j.chainsaw.ExitAction");
            class$org$apache$log4j$chainsaw$ExitAction = clsClass$;
        }
        LOG = Logger.getLogger(clsClass$);
        INSTANCE = new ExitAction();
    }

    private ExitAction() {
    }

    public void actionPerformed(ActionEvent actionEvent) {
        LOG.info("shutting down");
        System.exit(0);
    }
}
