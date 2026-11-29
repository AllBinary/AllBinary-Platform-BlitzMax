' Generated Code Do Not Modify
' package org.allbinary.media.audio
' juses LogUtil SoundsFactoryInterface Exception

Type AllBinaryMediaManagerShutdown Extends JObject

    Method jinit_AllBinaryMediaManagerShutdown:AllBinaryMediaManagerShutdown()
        Return Self
    End Method
End Type

Type AllBinaryMediaManagerShutdown_S
    Global jinst:AllBinaryMediaManagerShutdown_S
    Field instance:AllBinaryMediaManagerShutdown

    Function jc:AllBinaryMediaManagerShutdown_S()
        If jinst = Null Then
            jinst = New AllBinaryMediaManagerShutdown_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New AllBinaryMediaManagerShutdown.jinit_AllBinaryMediaManagerShutdown()
    End Method
    

    Function shutdown(soundsFactoryInterface_l:SoundsFactoryInterface)
        Local logUtil_l:LogUtil = LogUtil_S.getInstance()
        logUtil_l.putF("No Media Shutdown for Android Process", AllBinaryMediaManagerShutdown_S.jc().instance, "shutdown")
    End Function
End Type

