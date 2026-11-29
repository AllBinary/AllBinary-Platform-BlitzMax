' Generated Code Do Not Modify
' package org.allbinary.graphics.displayable.screen
' juses J2MEUtil Processor ScreenRepaintProcessor Displayable

Type ScreenRepaintProcessorFactory Extends JObject
    

    Method jinit_ScreenRepaintProcessorFactory:ScreenRepaintProcessorFactory()
        Return Self
    End Method
    

    Method create:Processor(displayable_l:Displayable)
        If (Not J2MEUtil_S.isJ2ME()) Then
            Return New ScreenRepaintProcessor.jinit_ScreenRepaintProcessor(displayable_l)
        Else
            Return Processor_S.getInstance()
        End If
        Return Null
    End Method
End Type

Type ScreenRepaintProcessorFactory_S
    Global jinst:ScreenRepaintProcessorFactory_S
    Field instance:ScreenRepaintProcessorFactory

    Function jc:ScreenRepaintProcessorFactory_S()
        If jinst = Null Then
            jinst = New ScreenRepaintProcessorFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ScreenRepaintProcessorFactory.jinit_ScreenRepaintProcessorFactory()
    End Method
    

    Function getInstance:ScreenRepaintProcessorFactory()
        Return ScreenRepaintProcessorFactory_S.jc().instance
    End Function
End Type

