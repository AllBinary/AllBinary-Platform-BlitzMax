' Generated Code Do Not Modify
' package org.allbinary.midlet
' juses AppletUtil J2MEUtil MidletExitProcessor Processor MIDlet

Type MidletExitProcessorFactory Extends JObject

    Method jinit_MidletExitProcessorFactory:MidletExitProcessorFactory()
        Return Self
    End Method
    

    Method getExitInstance:Processor(midlet_l:MIDlet)
        If AppletUtil_S.isAppletLoader(midlet_l) Or J2MEUtil_S.isJ2ME() Then
            Return Processor_S.getInstance()
        Else
            Return New MidletExitProcessor.jinit_MidletExitProcessor(midlet_l)
        End If
        Return Null
    End Method
End Type

Type MidletExitProcessorFactory_S
    Global jinst:MidletExitProcessorFactory_S
    Field instance:MidletExitProcessorFactory

    Function jc:MidletExitProcessorFactory_S()
        If jinst = Null Then
            jinst = New MidletExitProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MidletExitProcessorFactory.jinit_MidletExitProcessorFactory()
    End Method
    

    Function getInstance:MidletExitProcessorFactory()
        Return MidletExitProcessorFactory_S.jc().instance
    End Function
End Type

