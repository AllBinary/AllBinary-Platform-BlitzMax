' Generated Code Do Not Modify
' package org.allbinary.time
' juses StupidTimer

Type RendererInitializedStupidTimerFactory Extends JObject

    Method jinit_RendererInitializedStupidTimerFactory:RendererInitializedStupidTimerFactory()
        Return Self
    End Method
End Type

Type RendererInitializedStupidTimerFactory_S
    Global jinst:RendererInitializedStupidTimerFactory_S
    Field instance:StupidTimer

    Function jc:RendererInitializedStupidTimerFactory_S()
        If jinst = Null Then
            jinst = New RendererInitializedStupidTimerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New StupidTimer.jinit_StupidTimer()
    End Method
    

    Function getInstance:StupidTimer()
        Return RendererInitializedStupidTimerFactory_S.jc().instance
    End Function
End Type

